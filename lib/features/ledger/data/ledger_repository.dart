import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/json_utils.dart';
import '../../../core/utils/money.dart';
import '../../master/data/master_repository.dart';
import '../../payments/domain/credit_policy.dart';
import '../../settlement/domain/settlement_math.dart';
import '../../sync/models/outbox_op.dart';
import '../../sync/models/sync_models.dart';
import '../models/documents.dart';

/// Local documents (sales, returns, collections, visits, settlements) and their relation to the outbox.
///
/// The rule behind everything here: a document with `status = 'pending'` has an effect on what the app shows (customer
/// balance, van stock, expected cash) until the server acknowledged it. Server answers never overwrite that effect.
class LedgerRepository {
  LedgerRepository(this._db, this._master);

  final AppDatabase _db;
  final MasterRepository _master;

  // ------------------------------------------------------------------ reads: documents

  Future<SaleBundle?> getSale(String uuid) async {
    final sale = await (_db.select(_db.sales)..where((t) => t.uuid.equals(uuid))).getSingleOrNull();
    if (sale == null) return null;
    final lines = await (_db.select(_db.saleLines)
          ..where((t) => t.saleUuid.equals(uuid))
          ..orderBy([(t) => OrderingTerm.asc(t.position)]))
        .get();
    final payments = await (_db.select(_db.salePayments)..where((t) => t.saleUuid.equals(uuid))).get();
    return SaleBundle(sale, lines, payments);
  }

  Stream<SaleBundle?> watchSale(String uuid) => _db
      .changes({_db.sales, _db.saleLines, _db.salePayments})
      .asyncMap((_) => getSale(uuid));

  Future<ReturnBundle?> getReturn(String uuid) async {
    final ret = await (_db.select(_db.returns)..where((t) => t.uuid.equals(uuid))).getSingleOrNull();
    if (ret == null) return null;
    final lines = await (_db.select(_db.returnLines)
          ..where((t) => t.returnUuid.equals(uuid))
          ..orderBy([(t) => OrderingTerm.asc(t.position)]))
        .get();
    return ReturnBundle(ret, lines);
  }

  Stream<ReturnBundle?> watchReturn(String uuid) =>
      _db.changes({_db.returns, _db.returnLines}).asyncMap((_) => getReturn(uuid));

  Future<CollectionRow?> getCollection(String uuid) =>
      (_db.select(_db.collections)..where((t) => t.uuid.equals(uuid))).getSingleOrNull();

  Stream<CollectionRow?> watchCollection(String uuid) =>
      (_db.select(_db.collections)..where((t) => t.uuid.equals(uuid))).watchSingleOrNull();

  /// Receipts history (sales, bookings, returns, collections), newest first; discarded documents are hidden.
  Stream<List<HistoryItem>> watchHistory({String query = '', int limit = 300}) {
    return _db.changes({_db.sales, _db.returns, _db.collections}).asyncMap((_) => history(query: query, limit: limit));
  }

  Stream<List<HistoryItem>> watchPartnerHistory(int partnerId, {int limit = 20}) => _db
      .changes({_db.sales, _db.returns, _db.collections})
      .asyncMap((_) => history(partnerId: partnerId, limit: limit));

  Future<List<HistoryItem>> history({String query = '', int limit = 300, int? partnerId}) async {
    final out = <HistoryItem>[];
    final sales = await (_db.select(_db.sales)
          ..where((t) => t.status.equals('discarded').not())
          ..orderBy([(t) => OrderingTerm.desc(t.localSeq)])
          ..limit(limit))
        .get();
    for (final s in sales) {
      if (partnerId != null && s.partnerId != partnerId) continue;
      out.add(HistoryItem(
        kind: s.kind == 'booking' ? DocKind.booking : DocKind.sale,
        uuid: s.uuid,
        opUuid: s.opUuid,
        receiptNo: s.receiptNo,
        partnerId: s.partnerId,
        customerName: s.customerName,
        total: s.total,
        createdAt: s.createdAt,
        status: s.status,
        invoiceName: s.invoiceName,
        lastError: s.lastError,
      ));
    }
    final rets = await (_db.select(_db.returns)
          ..where((t) => t.status.equals('discarded').not())
          ..orderBy([(t) => OrderingTerm.desc(t.localSeq)])
          ..limit(limit))
        .get();
    for (final r in rets) {
      if (partnerId != null && r.partnerId != partnerId) continue;
      out.add(HistoryItem(
        kind: DocKind.returnNote,
        uuid: r.uuid,
        opUuid: r.opUuid,
        receiptNo: r.receiptNo,
        partnerId: r.partnerId,
        customerName: r.customerName,
        total: r.total,
        createdAt: r.createdAt,
        status: r.status,
        invoiceName: r.creditNoteName,
        lastError: r.lastError,
      ));
    }
    final cols = await (_db.select(_db.collections)
          ..where((t) => t.status.equals('discarded').not())
          ..orderBy([(t) => OrderingTerm.desc(t.localSeq)])
          ..limit(limit))
        .get();
    for (final c in cols) {
      if (partnerId != null && c.partnerId != partnerId) continue;
      out.add(HistoryItem(
        kind: DocKind.collection,
        uuid: c.uuid,
        opUuid: c.opUuid,
        receiptNo: c.receiptNo,
        partnerId: c.partnerId,
        customerName: c.customerName,
        total: c.amount,
        createdAt: c.createdAt,
        status: c.status,
        lastError: c.lastError,
      ));
    }
    out.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final q = query.trim().toLowerCase();
    final filtered = q.isEmpty
        ? out
        : out.where((i) => '${i.receiptNo} ${i.customerName} ${i.invoiceName}'.toLowerCase().contains(q)).toList();
    return filtered.take(limit).toList();
  }

  /// Items sold to a customer, newest first, one entry per product (for "last sold", favourites and returns).
  Future<List<SoldItem>> soldTo(int partnerId, {int limit = 80}) async {
    final rows = await _db.customSelect(
      'SELECT sl.product_id AS pid, sl.name AS name, sl.uom_id AS uom_id, sl.uom_name AS uom_name, sl.factor AS factor, '
      'sl.unit_price AS price, sl.qty AS qty, s.created_at AS at, s.invoice_id AS invoice_id, s.uuid AS sale_uuid '
      'FROM sale_lines sl JOIN sales s ON s.uuid = sl.sale_uuid '
      "WHERE s.partner_id = ? AND s.kind = 'sale' AND s.status != 'discarded' ORDER BY s.local_seq DESC LIMIT 600",
      variables: [Variable<int>(partnerId)],
      readsFrom: {_db.sales, _db.saleLines},
    ).get();
    final seen = <String>{};
    final out = <SoldItem>[];
    for (final r in rows) {
      final key = '${r.read<int>('pid')}:${r.read<int>('uom_id')}';
      if (!seen.add(key)) continue;
      out.add(SoldItem(
        productId: r.read<int>('pid'),
        name: r.read<String>('name'),
        uomId: r.read<int>('uom_id'),
        uomName: r.read<String>('uom_name'),
        factor: r.read<double>('factor'),
        unitPrice: r.read<double>('price'),
        qty: r.read<double>('qty'),
        invoiceId: r.readNullable<int>('invoice_id'),
        at: DateTime.fromMillisecondsSinceEpoch(r.read<int>('at') * 1000),
      ));
      if (out.length >= limit) break;
    }
    return out;
  }

  /// [soldTo] as a stream (the catalog "last sold" filter and the preferred UoM).
  Stream<List<SoldItem>> watchSoldTo(int partnerId) =>
      _db.changes({_db.sales, _db.saleLines}).asyncMap((_) => soldTo(partnerId));

  // ------------------------------------------------------------------ reads: effects of pending documents

  /// The effect of the customer's not yet synced documents on the balance and the pending post-dated checks.
  Future<LedgerEffects> effectsFor(int partnerId) async {
    var balance = 0.0;
    var pdc = 0.0;
    final sales = await (_db.select(_db.sales)..where((t) => t.partnerId.equals(partnerId) & t.status.equals('pending') & t.kind.equals('sale'))).get();
    for (final s in sales) {
      balance += s.creditAmount + s.pdcAmount;
      pdc += s.pdcAmount;
    }
    final cols = await (_db.select(_db.collections)..where((t) => t.partnerId.equals(partnerId) & t.status.equals('pending'))).get();
    for (final c in cols) {
      if (c.modeType == 'pdc') {
        pdc += c.amount;
      } else {
        balance -= c.amount;
      }
    }
    final rets = await (_db.select(_db.returns)..where((t) => t.partnerId.equals(partnerId) & t.status.equals('pending'))).get();
    for (final r in rets) {
      if (r.settle == 'credit_note') balance -= r.total;
    }
    return LedgerEffects(balanceDelta: roundHalfUp2(balance), pdcDelta: roundHalfUp2(pdc));
  }

  Stream<LedgerEffects> watchEffectsFor(int partnerId) => _db
      .changes({_db.sales, _db.collections, _db.returns})
      .asyncMap((_) => effectsFor(partnerId));

  /// The pending effects of every customer that has not synced documents (customers without any are absent).
  Stream<Map<int, LedgerEffects>> watchAllEffects() =>
      _db.changes({_db.sales, _db.collections, _db.returns}).asyncMap((_) => allEffects());

  Future<Map<int, LedgerEffects>> allEffects() async {
    final bal = <int, double>{};
    final pdc = <int, double>{};
    for (final s in await (_db.select(_db.sales)..where((t) => t.status.equals('pending') & t.kind.equals('sale'))).get()) {
      bal[s.partnerId] = (bal[s.partnerId] ?? 0) + s.creditAmount + s.pdcAmount;
      pdc[s.partnerId] = (pdc[s.partnerId] ?? 0) + s.pdcAmount;
    }
    for (final c in await (_db.select(_db.collections)..where((t) => t.status.equals('pending'))).get()) {
      if (c.modeType == 'pdc') {
        pdc[c.partnerId] = (pdc[c.partnerId] ?? 0) + c.amount;
      } else {
        bal[c.partnerId] = (bal[c.partnerId] ?? 0) - c.amount;
      }
    }
    for (final r in await (_db.select(_db.returns)..where((t) => t.status.equals('pending') & t.settle.equals('credit_note'))).get()) {
      bal[r.partnerId] = (bal[r.partnerId] ?? 0) - r.total;
    }
    final ids = {...bal.keys, ...pdc.keys};
    return {for (final id in ids) id: LedgerEffects(balanceDelta: roundHalfUp2(bal[id] ?? 0), pdcDelta: roundHalfUp2(pdc[id] ?? 0))};
  }

  /// Amount already allocated to each open invoice by not yet synced local collections.
  Future<Map<int, double>> pendingAllocations(int partnerId) async {
    final cols = await (_db.select(_db.collections)..where((t) => t.partnerId.equals(partnerId) & t.status.equals('pending'))).get();
    final out = <int, double>{};
    for (final c in cols) {
      for (final a in asList(_decode(c.allocations)).whereType<Map>()) {
        final id = asInt(a['invoice_id']);
        out[id] = (out[id] ?? 0) + asDouble(a['amount']);
      }
    }
    return out;
  }

  /// Effective van stock per product in BASE units: server snapshot - pending sales + pending resellable returns +
  /// pending accepted loads. One SQL statement, observable.
  static const _stockSql = '''
WITH base AS (
  SELECT product_id AS pid, qty AS q FROM van_stock
  UNION ALL
  SELECT sl.product_id, -sl.qty_base FROM sale_lines sl JOIN sales s ON s.uuid = sl.sale_uuid
    WHERE s.kind = 'sale' AND s.status = 'pending'
  UNION ALL
  SELECT rl.product_id, rl.qty_base FROM return_lines rl JOIN returns r ON r.uuid = rl.return_uuid
    WHERE r.status = 'pending' AND rl.condition = 'resellable'
  UNION ALL
  SELECT CAST(json_extract(j.value, '\$.product_id') AS INTEGER), json_extract(j.value, '\$.qty_base')
    FROM loads l, json_each(l.received) j WHERE l.local_state IS NOT NULL AND l.state = 'pending'
)
SELECT pid, SUM(q) AS qty FROM base GROUP BY pid
''';

  Set<TableInfo> get _stockTables => {_db.vanStock, _db.saleLines, _db.sales, _db.returnLines, _db.returns, _db.loads};

  Stream<Map<int, double>> watchEffectiveStock() => _db.customSelect(_stockSql, readsFrom: _stockTables).watch().map(_stockMap);

  Future<Map<int, double>> effectiveStock() async => _stockMap(await _db.customSelect(_stockSql, readsFrom: _stockTables).get());

  Map<int, double> _stockMap(List<QueryRow> rows) => {for (final r in rows) r.read<int>('pid'): roundHalfUp2(r.read<double>('qty'), 6)};

  // ------------------------------------------------------------------ reads: the day

  /// Money movements of a day, for the settlement and the dashboard.
  Future<List<DayMoneyEntry>> moneyEntries(String date) async {
    final out = <DayMoneyEntry>[];
    final sales = await (_db.select(_db.sales)..where((t) => t.businessDate.equals(date) & t.status.equals('discarded').not() & t.kind.equals('sale'))).get();
    final ids = sales.map((s) => s.uuid).toList();
    if (ids.isNotEmpty) {
      final pays = await (_db.select(_db.salePayments)..where((t) => t.saleUuid.isIn(ids))).get();
      for (final p in pays) {
        out.add(DayMoneyEntry(_kind(p.modeType), p.amount));
      }
    }
    for (final s in sales) {
      if (s.creditAmount > 0) out.add(DayMoneyEntry(MoneyKind.credit, s.creditAmount));
    }
    final cols = await (_db.select(_db.collections)..where((t) => t.businessDate.equals(date) & t.status.equals('discarded').not())).get();
    for (final c in cols) {
      out.add(DayMoneyEntry(_kind(c.modeType), c.amount));
    }
    final rets = await (_db.select(_db.returns)
          ..where((t) => t.businessDate.equals(date) & t.status.equals('discarded').not() & t.settle.equals('cash_refund')))
        .get();
    for (final r in rets) {
      out.add(DayMoneyEntry(MoneyKind.cash, -r.total));
    }
    return out;
  }

  MoneyKind _kind(String type) => switch (type) {
        'cash' => MoneyKind.cash,
        'digital' => MoneyKind.digital,
        'pdc' => MoneyKind.pdc,
        _ => MoneyKind.credit,
      };

  Stream<DayFigures> watchDayFigures(String date) => _db
      .changes({_db.sales, _db.saleLines, _db.salePayments, _db.returns, _db.collections, _db.visits})
      .asyncMap((_) => dayFigures(date));

  Future<DayFigures> dayFigures(String date) async {
    final sales = await (_db.select(_db.sales)..where((t) => t.businessDate.equals(date) & t.status.equals('discarded').not())).get();
    final rets = await (_db.select(_db.returns)..where((t) => t.businessDate.equals(date) & t.status.equals('discarded').not())).get();
    final real = sales.where((s) => s.kind == 'sale').toList();
    final bookings = sales.where((s) => s.kind == 'booking').toList();
    final lineCount = real.isEmpty
        ? 0
        : (await (_db.select(_db.saleLines)..where((t) => t.saleUuid.isIn(real.map((s) => s.uuid).toList()))).get()).length;
    final summary = SettlementMath.summarize(await moneyEntries(date));
    final visits = await (_db.select(_db.visits)..where((t) => t.businessDate.equals(date))).get();
    return DayFigures(
      salesTotal: roundHalfUp2(real.fold(0.0, (a, s) => a + s.total)),
      salesCount: real.length,
      bookingsTotal: roundHalfUp2(bookings.fold(0.0, (a, s) => a + s.total)),
      bookingsCount: bookings.length,
      returnsTotal: roundHalfUp2(rets.fold(0.0, (a, r) => a + r.total)),
      returnsCount: rets.length,
      lines: lineCount,
      money: summary,
      collectionsCount: (await (_db.select(_db.collections)..where((t) => t.businessDate.equals(date) & t.status.equals('discarded').not())).get()).length,
      visitsStarted: visits.length,
      visitsEnded: visits.where((v) => v.endedAt != null).length,
      productiveVisits: visits.where((v) => v.outcome == 'sale').length,
      unsyncedDocuments: sales.where((s) => s.status == 'pending').length +
          rets.where((r) => r.status == 'pending').length,
    );
  }

  // ------------------------------------------------------------------ results of operations

  /// The server applied (or already knew) [op]: update the local document it carried.
  Future<void> onApplied(OutboxOp op, OpResult res) async {
    final d = res.data;
    final ref = op.refUuid;
    switch (op.type) {
      case OpType.vanSale:
        if (ref == null) break;
        await (_db.update(_db.sales)..where((t) => t.uuid.equals(ref))).write(SalesCompanion(
          status: const Value('synced'),
          invoiceName: Value(asString(d['invoice_name'])),
          invoiceId: Value(asIntOrNull(d['invoice_id'])),
          serverOrderId: Value(asIntOrNull(d['order_id'])),
          verifyUrl: Value(asString(d['verify_url'])),
          flags: Value(jsonEncode(res.flags)),
          lastError: const Value(null),
        ));
        final bal = asDoubleOrNull(d['balance']);
        if (bal != null && op.partnerId != null) await _master.applyServerBalance(op.partnerId!, bal);
      case OpType.orderBooking:
        if (ref == null) break;
        await (_db.update(_db.sales)..where((t) => t.uuid.equals(ref))).write(SalesCompanion(
          status: const Value('synced'),
          invoiceName: Value(asString(d['order_name'])),
          serverOrderId: Value(asIntOrNull(d['order_id'])),
          flags: Value(jsonEncode(res.flags)),
          lastError: const Value(null),
        ));
      case OpType.returnGoods:
        if (ref == null) break;
        await (_db.update(_db.returns)..where((t) => t.uuid.equals(ref))).write(ReturnsCompanion(
          status: const Value('synced'),
          creditNoteName: Value(asString(d['credit_note_name'])),
          serverReturnId: Value(asIntOrNull(d['return_id'])),
          flags: Value(jsonEncode(res.flags)),
          lastError: const Value(null),
        ));
      case OpType.payment:
        if (ref == null) break;
        await (_db.update(_db.collections)..where((t) => t.uuid.equals(ref))).write(CollectionsCompanion(
          status: const Value('synced'),
          flags: Value(jsonEncode(res.flags)),
          lastError: const Value(null),
        ));
        final bal = asDoubleOrNull(d['balance']);
        if (bal != null && op.partnerId != null) await _master.applyServerBalance(op.partnerId!, bal);
      case OpType.visitStart:
        if (ref == null) break;
        await (_db.update(_db.visits)..where((t) => t.uuid.equals(ref))).write(VisitsCompanion(serverVisitId: Value(asIntOrNull(d['visit_id']))));
      case OpType.loadAccept:
        final id = int.tryParse(ref ?? '');
        if (id == null) break;
        await _master.setLoadServerState(id, asString(d['state'], 'accepted'));
      case OpType.settlementSubmit:
        if (ref == null) break;
        await (_db.update(_db.settlements)..where((t) => t.uuid.equals(ref))).write(SettlementsCompanion(
          status: const Value('synced'),
          result: Value(jsonEncode(d)),
        ));
      default:
        break;
    }
  }

  /// The server refused [op]. The document keeps its effect (it happened); the reason is stored for "Sync issues".
  Future<void> onRejected(OutboxOp op, String? code, String? message) async {
    final ref = op.refUuid;
    final text = [if (code != null) code, if (message != null && message.isNotEmpty) message].join(': ');
    if (ref == null) return;
    switch (op.type) {
      case OpType.vanSale:
      case OpType.orderBooking:
        await (_db.update(_db.sales)..where((t) => t.uuid.equals(ref))).write(SalesCompanion(lastError: Value(text)));
      case OpType.returnGoods:
        await (_db.update(_db.returns)..where((t) => t.uuid.equals(ref))).write(ReturnsCompanion(lastError: Value(text)));
      case OpType.payment:
        await (_db.update(_db.collections)..where((t) => t.uuid.equals(ref))).write(CollectionsCompanion(lastError: Value(text)));
      case OpType.settlementSubmit:
        // A refused settlement no longer locks the day: the salesman can fix it and submit again.
        await (_db.update(_db.settlements)..where((t) => t.uuid.equals(ref))).write(const SettlementsCompanion(status: Value('rejected')));
      default:
        break;
    }
  }

  /// The user retried a refused operation: it counts as waiting again.
  Future<void> onRetried(OutboxOp op) async {
    final ref = op.refUuid;
    if (ref == null) return;
    if (op.type == OpType.settlementSubmit) {
      await (_db.update(_db.settlements)..where((t) => t.uuid.equals(ref))).write(const SettlementsCompanion(status: Value('pending')));
    }
  }

  /// The user deliberately gave up on an operation: the document stops counting (stock, balance, cash).
  Future<void> onDiscarded(OutboxOp op) async {
    final ref = op.refUuid;
    if (ref == null) return;
    switch (op.type) {
      case OpType.vanSale:
      case OpType.orderBooking:
        await (_db.update(_db.sales)..where((t) => t.uuid.equals(ref))).write(const SalesCompanion(status: Value('discarded')));
      case OpType.returnGoods:
        await (_db.update(_db.returns)..where((t) => t.uuid.equals(ref))).write(const ReturnsCompanion(status: Value('discarded')));
      case OpType.payment:
        await (_db.update(_db.collections)..where((t) => t.uuid.equals(ref))).write(const CollectionsCompanion(status: Value('discarded')));
      case OpType.settlementSubmit:
        await (_db.update(_db.settlements)..where((t) => t.uuid.equals(ref))).write(const SettlementsCompanion(status: Value('discarded')));
      case OpType.loadAccept:
        final id = int.tryParse(ref);
        if (id != null) await (_db.update(_db.loads)..where((t) => t.id.equals(id))).write(const LoadsCompanion(localState: Value(null), received: Value('[]')));
      default:
        break;
    }
  }

  /// `customer_create` was applied: every local record of the temporary customer moves to the real id.
  Future<void> remapPartner(int from, int to) async {
    await _db.transaction(() async {
      await (_db.update(_db.sales)..where((t) => t.partnerId.equals(from))).write(SalesCompanion(partnerId: Value(to)));
      await (_db.update(_db.returns)..where((t) => t.partnerId.equals(from))).write(ReturnsCompanion(partnerId: Value(to)));
      await (_db.update(_db.collections)..where((t) => t.partnerId.equals(from))).write(CollectionsCompanion(partnerId: Value(to)));
      await (_db.update(_db.visits)..where((t) => t.partnerId.equals(from))).write(VisitsCompanion(partnerId: Value(to)));
      await (_db.update(_db.planDays)..where((t) => t.partnerId.equals(from))).write(PlanDaysCompanion(partnerId: Value(to)));
      await _master.remapPartner(from, to);
    });
  }

  /// Removes synced documents older than [keep] (bookkeeping only; pending ones are never touched).
  Future<void> purgeOld(Duration keep, {DateTime? now}) async {
    final cutoff = (now ?? DateTime.now()).subtract(keep);
    final old = await (_db.select(_db.sales)..where((t) => t.status.equals('synced') & t.createdAt.isSmallerThanValue(cutoff))).map((s) => s.uuid).get();
    if (old.isNotEmpty) {
      await (_db.delete(_db.saleLines)..where((t) => t.saleUuid.isIn(old))).go();
      await (_db.delete(_db.salePayments)..where((t) => t.saleUuid.isIn(old))).go();
      await (_db.delete(_db.sales)..where((t) => t.uuid.isIn(old))).go();
    }
    final oldRet = await (_db.select(_db.returns)..where((t) => t.status.equals('synced') & t.createdAt.isSmallerThanValue(cutoff))).map((s) => s.uuid).get();
    if (oldRet.isNotEmpty) {
      await (_db.delete(_db.returnLines)..where((t) => t.returnUuid.isIn(oldRet))).go();
      await (_db.delete(_db.returns)..where((t) => t.uuid.isIn(oldRet))).go();
    }
    await (_db.delete(_db.collections)..where((t) => t.status.equals('synced') & t.createdAt.isSmallerThanValue(cutoff))).go();
    await (_db.delete(_db.visits)..where((t) => t.endedAt.isSmallerThanValue(cutoff))).go();
  }

  static Object? _decode(String s) {
    try {
      return jsonDecode(s);
    } catch (_) {
      return null;
    }
  }
}

double roundHalfUp2(double v, [int decimals = 2]) => roundHalfUp(v, decimals);

/// A product line sold to a customer before.
class SoldItem {
  const SoldItem({
    required this.productId,
    required this.name,
    required this.uomId,
    required this.uomName,
    required this.factor,
    required this.unitPrice,
    required this.qty,
    this.invoiceId,
    required this.at,
  });
  final int productId;
  final String name;
  final int uomId;
  final String uomName;
  final double factor;
  final double unitPrice;
  final double qty;
  final int? invoiceId;
  final DateTime at;
}

/// Totals of one business day, computed from the local documents.
class DayFigures {
  const DayFigures({
    this.salesTotal = 0,
    this.salesCount = 0,
    this.bookingsTotal = 0,
    this.bookingsCount = 0,
    this.returnsTotal = 0,
    this.returnsCount = 0,
    this.lines = 0,
    this.money = const DaySummary(),
    this.collectionsCount = 0,
    this.visitsStarted = 0,
    this.visitsEnded = 0,
    this.productiveVisits = 0,
    this.unsyncedDocuments = 0,
  });

  final double salesTotal;
  final int salesCount;
  final double bookingsTotal;
  final int bookingsCount;
  final double returnsTotal;
  final int returnsCount;
  final int lines;
  final DaySummary money;
  final int collectionsCount;
  final int visitsStarted;
  final int visitsEnded;
  final int productiveVisits;
  final int unsyncedDocuments;

  double get linesPerCall => productiveVisits == 0 ? 0 : lines / productiveVisits;
}
