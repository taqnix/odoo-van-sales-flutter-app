import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/key_value_store.dart';
import '../../../core/utils/json_utils.dart';
import '../../sales/domain/pricing.dart';
import '../../sync/models/sync_models.dart';
import '../models/partner.dart';
import '../models/product.dart';

/// One row of today's route: the plan entry and the customer.
class PlanEntry {
  const PlanEntry({required this.date, required this.sequence, required this.partner, this.routeId, this.serverDone = false});
  final String date;
  final int sequence;
  final int? routeId;
  final bool serverDone;
  final Partner partner;
}

/// A loading document.
class VanLoad {
  const VanLoad({required this.id, required this.name, this.date, required this.state, this.localState, this.note = '', required this.lines, this.received = const []});

  final int id;
  final String name;
  final DateTime? date;
  final String state;

  /// `accepted` / `disputed` while this device accepted it and the server has not confirmed yet.
  final String? localState;
  final String note;
  final List<LoadLine> lines;
  final List<LoadReceivedLine> received;

  /// Waiting for the salesman: the server still says pending and nothing was accepted on this device.
  bool get isPending => state == 'pending' && localState == null;
  String get effectiveState => localState ?? state;
}

class LoadLine {
  const LoadLine({required this.productId, required this.uomId, required this.qty});
  final int productId;
  final int uomId;
  final double qty;
}

class LoadReceivedLine {
  const LoadReceivedLine({required this.productId, required this.uomId, required this.qtyReceived, required this.qtyBase});
  final int productId;
  final int uomId;
  final double qtyReceived;
  final double qtyBase;
}

/// Server-authoritative master data: customers, products, taxes, pricelists, the plan, loads and the van stock snapshot.
/// The sync engine calls [applySync]; everything else is reads.
class MasterRepository {
  MasterRepository(this._db, this._kv);

  final AppDatabase _db;
  final KeyValueStore _kv;

  // ------------------------------------------------------------------ applying a sync answer

  /// Merges the master-data part of a `/sync` answer. Never touches local documents.
  Future<void> applySync(SyncResponse r, {required bool fullRefresh}) async {
    await _db.transaction(() async {
      // Partners.
      if (fullRefresh) {
        final keep = r.partners.map((p) => asInt(p['id'])).toSet();
        await (_db.delete(_db.partners)..where((t) => t.id.isBiggerOrEqualValue(0) & t.id.isNotIn(keep))).go();
      }
      for (final p in r.partners) {
        await _db.into(_db.partners).insertOnConflictUpdate(partnerCompanion(p));
      }
      if (r.removedPartnerIds.isNotEmpty) {
        await (_db.delete(_db.partners)..where((t) => t.id.isIn(r.removedPartnerIds))).go();
      }

      // Products (+ the barcode index).
      if (fullRefresh) {
        final keep = r.products.map((p) => asInt(p['id'])).toSet();
        final stale = await (_db.select(_db.products)..where((t) => t.id.isNotIn(keep))).map((p) => p.id).get();
        await _deleteProducts(stale);
      }
      for (final p in r.products) {
        final companion = productCompanion(p);
        final id = asInt(p['id']);
        if (!asBool(p['active'], true)) {
          await _deleteProducts([id]);
          continue;
        }
        await _db.into(_db.products).insertOnConflictUpdate(companion);
        await _reindexBarcodes(id, p);
      }
      if (r.deletedProductIds.isNotEmpty) await _deleteProducts(r.deletedProductIds);

      // Taxes and fiscal positions are always complete.
      if (r.taxes != null) {
        await _db.delete(_db.taxes).go();
        for (final t in r.taxes!) {
          await _db.into(_db.taxes).insertOnConflictUpdate(TaxesCompanion.insert(
                id: Value(asInt(t['id'])),
                name: Value(asString(t['name'])),
                amount: Value(asDouble(t['amount'])),
                priceInclude: Value(asBool(t['price_include'])),
              ));
        }
      }
      if (r.fiscalPositions != null) {
        await _db.delete(_db.fiscalPositions).go();
        for (final f in r.fiscalPositions!) {
          await _db.into(_db.fiscalPositions).insertOnConflictUpdate(FiscalPositionsCompanion.insert(
                id: Value(asInt(f['id'])),
                name: Value(asString(f['name'])),
                taxMap: Value(jsonEncode(asMap(f['tax_map']))),
              ));
        }
      }

      // Pricelists: only the changed ones are sent; each one is replaced as a whole.
      for (final pl in r.pricelists) {
        final id = asInt(pl['id']);
        await (_db.delete(_db.pricelistTiers)..where((t) => t.pricelistId.equals(id))).go();
        await _db.into(_db.pricelists).insertOnConflictUpdate(PricelistsCompanion.insert(
              id: Value(id),
              name: Value(asString(pl['name'])),
              version: Value(asString(pl['version'])),
            ));
        final tiers = asMap(pl['tiers']);
        final rows = <PricelistTiersCompanion>[];
        tiers.forEach((productId, list) {
          for (final tier in asList(list)) {
            if (tier is List && tier.length >= 2) {
              rows.add(PricelistTiersCompanion.insert(
                pricelistId: id,
                productId: asInt(productId),
                minQty: asDouble(tier[0]),
                price: asDouble(tier[1]),
              ));
            }
          }
        });
        await _db.batch((b) => b.insertAll(_db.pricelistTiers, rows, mode: InsertMode.insertOrReplace));
      }

      // The plan is always complete.
      if (r.plan != null) {
        await _db.delete(_db.planDays).go();
        final rows = <PlanDaysCompanion>[];
        for (final day in r.plan!) {
          final date = asString(day['date']);
          for (final v in asMapList(day['visits'])) {
            rows.add(PlanDaysCompanion.insert(
              date: date,
              partnerId: asInt(v['partner_id']),
              sequence: Value(asInt(v['sequence'])),
              routeId: Value(asIntOrNull(v['route_id'])),
              done: Value(asBool(v['done'])),
            ));
          }
        }
        await _db.batch((b) => b.insertAll(_db.planDays, rows, mode: InsertMode.insertOrReplace));
      }

      // Loads: the server list replaces ours; a local acceptance stays until the server shows the load as no longer pending.
      if (r.loads != null) {
        final existing = {for (final l in await _db.select(_db.loads).get()) l.id: l};
        final ids = <int>{};
        for (final l in r.loads!) {
          final id = asInt(l['id']);
          ids.add(id);
          final state = asString(l['state'], 'pending');
          final old = existing[id];
          final keepLocal = old != null && old.localState != null && state == 'pending';
          await _db.into(_db.loads).insertOnConflictUpdate(LoadsCompanion.insert(
                id: Value(id),
                name: Value(asString(l['name'])),
                date: Value(parseDate(l['date'])),
                state: Value(state),
                note: Value(asString(l['note'])),
                lines: Value(jsonEncode(asList(l['lines']))),
                localState: Value(keepLocal ? old.localState : null),
                received: Value(keepLocal ? old.received : '[]'),
                localNote: Value(keepLocal ? old.localNote : ''),
              ));
        }
        final stale = existing.values.where((l) => !ids.contains(l.id) && l.localState == null).map((l) => l.id).toList();
        if (stale.isNotEmpty) await (_db.delete(_db.loads)..where((t) => t.id.isIn(stale))).go();
      }

      // The stock snapshot.
      if (r.vanStock != null) {
        await _db.delete(_db.vanStock).go();
        await _db.batch((b) => b.insertAll(
              _db.vanStock,
              r.vanStock!.map((s) => VanStockCompanion.insert(productId: Value(s.productId), qty: Value(s.qty))).toList(),
              mode: InsertMode.insertOrReplace,
            ));
        if (r.vanStockAt != null) await _kv.set(KvKeys.vanStockAt, r.vanStockAt);
      }
      if (r.settlement != null) await _kv.set(KvKeys.settlement, jsonEncode(r.settlement));
      if (r.summary != null) await _kv.set(KvKeys.summary, jsonEncode(r.summary));
    });
  }

  Future<void> _deleteProducts(List<int> ids) async {
    if (ids.isEmpty) return;
    await (_db.delete(_db.products)..where((t) => t.id.isIn(ids))).go();
    await (_db.delete(_db.productBarcodes)..where((t) => t.productId.isIn(ids))).go();
  }

  Future<void> _reindexBarcodes(int productId, Map<String, dynamic> p) async {
    await (_db.delete(_db.productBarcodes)..where((t) => t.productId.equals(productId))).go();
    final base = asStringOrNull(p['barcode']);
    final uoms = asMapList(p['uoms']);
    final baseUomId = asIntOrNull(asMap(p['uom'])['id']);
    if (base != null) {
      await _db.into(_db.productBarcodes).insertOnConflictUpdate(
          ProductBarcodesCompanion.insert(barcode: base, productId: productId, uomId: Value(baseUomId), factor: const Value(1)));
    }
    for (final u in uoms) {
      final code = asStringOrNull(u['barcode']);
      if (code == null) continue;
      await _db.into(_db.productBarcodes).insertOnConflictUpdate(ProductBarcodesCompanion.insert(
            barcode: code,
            productId: productId,
            uomId: Value(asIntOrNull(u['id'])),
            factor: Value(asDouble(u['factor'], 1)),
          ));
    }
  }

  /// Server partner JSON to a table row (also used by tests).
  static PartnersCompanion partnerCompanion(Map<String, dynamic> p) {
    final credit = asMap(p['credit']);
    final name = asString(p['name']);
    final ref = asString(p['ref']);
    final phone = asString(p['phone']);
    final city = asString(p['city']);
    return PartnersCompanion.insert(
      id: Value(asInt(p['id'])),
      name: name,
      ref: Value(ref),
      phone: Value(phone),
      email: Value(asString(p['email'])),
      street: Value(asString(p['street'])),
      city: Value(city),
      vat: Value(asString(p['vat'])),
      latitude: Value(asDoubleOrNull(p['latitude'])),
      longitude: Value(asDoubleOrNull(p['longitude'])),
      geofenceRadiusM: Value(asIntOrNull(p['geofence_radius_m'])),
      pricelistId: Value(asIntOrNull(p['pricelist_id'])),
      fiscalPositionId: Value(asIntOrNull(p['fiscal_position_id'])),
      paymentTerm: Value(asString(p['payment_term'])),
      blocked: Value(asBool(p['blocked'])),
      blockedReason: Value(asString(p['blocked_reason'])),
      creditMode: Value(asString(credit['mode'], 'soft')),
      creditLimit: Value(asDouble(credit['limit'])),
      creditBalance: Value(asDouble(credit['balance'])),
      creditOverdue: Value(asDouble(credit['overdue'])),
      creditPdcPending: Value(asDouble(credit['pdc_pending'])),
      creditExposure: Value(asDouble(credit['exposure'], asDouble(credit['balance']))),
      openInvoices: Value(jsonEncode(asList(p['open_invoices']))),
      routes: Value(jsonEncode(asList(p['routes']))),
      lastVisit: Value(asString(p['last_visit'])),
      tags: Value(jsonEncode(asList(p['tags']))),
      searchText: Value(Partner.searchTextOf(name, ref, phone, city)),
      updatedAt: Value(asString(p['updated_at'])),
    );
  }

  static ProductsCompanion productCompanion(Map<String, dynamic> p) {
    final uom = asMap(p['uom']);
    final name = asString(p['name']);
    final code = asString(p['code']);
    final barcode = asString(p['barcode']);
    final uoms = asMapList(p['uoms']);
    return ProductsCompanion.insert(
      id: Value(asInt(p['id'])),
      name: name,
      code: Value(code),
      barcode: Value(barcode),
      categoryId: Value(asIntOrNull(p['category_id'])),
      category: Value(asString(p['category'])),
      uomId: Value(asIntOrNull(uom['id'])),
      uomName: Value(asString(uom['name'])),
      uoms: Value(jsonEncode(uoms)),
      listPrice: Value(asDouble(p['list_price'])),
      taxIds: Value(jsonEncode(asList(p['tax_ids']))),
      imageUrl: Value(asString(p['image_url'])),
      active: Value(asBool(p['active'], true)),
      searchText: Value('$name $code $barcode ${uoms.map((u) => asString(u['barcode'])).join(' ')}'.toLowerCase()),
      updatedAt: Value(asString(p['updated_at'])),
    );
  }

  // ------------------------------------------------------------------ partners

  Future<Partner?> getPartner(int id) async {
    final row = await (_db.select(_db.partners)..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : Partner.fromRow(row);
  }

  Stream<Partner?> watchPartner(int id) =>
      (_db.select(_db.partners)..where((t) => t.id.equals(id))).watchSingleOrNull().map((r) => r == null ? null : Partner.fromRow(r));

  /// Offline search over name, code, phone and city.
  Future<List<Partner>> searchPartners(String query, {int limit = 60}) async {
    final q = query.trim().toLowerCase();
    final stmt = _db.select(_db.partners)
      ..orderBy([(t) => OrderingTerm.asc(t.name)])
      ..limit(limit);
    if (q.isNotEmpty) {
      for (final word in q.split(RegExp(r'\s+'))) {
        stmt.where((t) => t.searchText.like('%$word%'));
      }
    }
    return (await stmt.get()).map(Partner.fromRow).toList();
  }

  Stream<List<Partner>> watchSearchPartners(String query, {int limit = 60}) {
    final q = query.trim().toLowerCase();
    final stmt = _db.select(_db.partners)
      ..orderBy([(t) => OrderingTerm.asc(t.name)])
      ..limit(limit);
    if (q.isNotEmpty) {
      for (final word in q.split(RegExp(r'\s+'))) {
        stmt.where((t) => t.searchText.like('%$word%'));
      }
    }
    return stmt.watch().map((rows) => rows.map(Partner.fromRow).toList());
  }

  Future<int> partnerCount() async {
    final c = _db.partners.id.count();
    return (await (_db.selectOnly(_db.partners)..addColumns([c])).map((r) => r.read(c) ?? 0).getSingle());
  }

  /// A customer created on this device (negative id) before the server confirmed it.
  Future<void> insertLocalPartner(PartnersCompanion c) => _db.into(_db.partners).insertOnConflictUpdate(c);

  /// Gives a local customer its real id (after `customer_create` was applied).
  Future<void> remapPartner(int from, int to) async {
    final exists = await (_db.select(_db.partners)..where((t) => t.id.equals(to))).getSingleOrNull();
    if (exists != null) {
      await (_db.delete(_db.partners)..where((t) => t.id.equals(from))).go();
    } else {
      await (_db.update(_db.partners)..where((t) => t.id.equals(from))).write(PartnersCompanion(id: Value(to)));
    }
  }

  /// Applies the balance the server reported after our own operation (`data.balance`) to the stored credit figures,
  /// so a customer that is not in today's plan does not keep a stale balance until the next full refresh.
  Future<void> applyServerBalance(int partnerId, double balance) async {
    final row = await (_db.select(_db.partners)..where((t) => t.id.equals(partnerId))).getSingleOrNull();
    if (row == null) return;
    final delta = balance - row.creditBalance;
    await (_db.update(_db.partners)..where((t) => t.id.equals(partnerId)))
        .write(PartnersCompanion(creditBalance: Value(balance), creditExposure: Value(row.creditExposure + delta)));
  }

  // ------------------------------------------------------------------ plan

  Stream<List<PlanEntry>> watchPlan(String date) {
    final query = _db.select(_db.planDays).join([innerJoin(_db.partners, _db.partners.id.equalsExp(_db.planDays.partnerId))])
      ..where(_db.planDays.date.equals(date))
      ..orderBy([OrderingTerm.asc(_db.planDays.sequence), OrderingTerm.asc(_db.partners.name)]);
    return query.watch().map((rows) => rows.map(_planEntry).toList());
  }

  Future<List<PlanEntry>> plan(String date) async {
    final query = _db.select(_db.planDays).join([innerJoin(_db.partners, _db.partners.id.equalsExp(_db.planDays.partnerId))])
      ..where(_db.planDays.date.equals(date))
      ..orderBy([OrderingTerm.asc(_db.planDays.sequence), OrderingTerm.asc(_db.partners.name)]);
    return (await query.get()).map(_planEntry).toList();
  }

  PlanEntry _planEntry(TypedResult r) {
    final p = r.readTable(_db.planDays);
    return PlanEntry(date: p.date, sequence: p.sequence, routeId: p.routeId, serverDone: p.done, partner: Partner.fromRow(r.readTable(_db.partners)));
  }

  // ------------------------------------------------------------------ products

  Future<Product?> getProduct(int id) async {
    final row = await (_db.select(_db.products)..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : Product.fromRow(row);
  }

  Future<List<Product>> productsByIds(Iterable<int> ids) async {
    final list = ids.toList();
    if (list.isEmpty) return const [];
    return (await (_db.select(_db.products)..where((t) => t.id.isIn(list))).get()).map(Product.fromRow).toList();
  }

  Future<List<Product>> allProducts() async =>
      (await (_db.select(_db.products)..orderBy([(t) => OrderingTerm.asc(t.name)])).get()).map(Product.fromRow).toList();

  Stream<List<Product>> watchProducts({String query = '', int? categoryId, Set<int>? onlyIds, int limit = 300}) {
    final stmt = _db.select(_db.products)
      ..orderBy([(t) => OrderingTerm.asc(t.name)])
      ..limit(limit);
    final q = query.trim().toLowerCase();
    if (q.isNotEmpty) {
      for (final word in q.split(RegExp(r'\s+'))) {
        stmt.where((t) => t.searchText.like('%$word%'));
      }
    }
    if (categoryId != null) stmt.where((t) => t.categoryId.equals(categoryId));
    if (onlyIds != null) stmt.where((t) => t.id.isIn(onlyIds));
    return stmt.watch().map((rows) => rows.map(Product.fromRow).toList());
  }

  /// `(id, name)` pairs of the product categories.
  Stream<List<({int id, String name})>> watchCategories() {
    final query = _db.selectOnly(_db.products, distinct: true)..addColumns([_db.products.categoryId, _db.products.category]);
    query.where(_db.products.categoryId.isNotNull());
    query.orderBy([OrderingTerm.asc(_db.products.category)]);
    return query.watch().map((rows) => [
          for (final r in rows) (id: r.read(_db.products.categoryId)!, name: r.read(_db.products.category) ?? ''),
        ]);
  }

  /// Finds a product by any scanned code (product barcode or packaging barcode); falls back to the internal code.
  Future<BarcodeHit?> lookupBarcode(String code) async {
    final c = code.trim();
    if (c.isEmpty) return null;
    final hit = await (_db.select(_db.productBarcodes)..where((t) => t.barcode.equals(c))).getSingleOrNull();
    if (hit != null) {
      final product = await getProduct(hit.productId);
      if (product == null) return null;
      final uom = hit.uomId == null || hit.factor == 1 ? null : product.uomById(hit.uomId);
      return BarcodeHit(product, uom);
    }
    final byCode = await (_db.select(_db.products)..where((t) => t.code.equals(c))).getSingleOrNull();
    return byCode == null ? null : BarcodeHit(Product.fromRow(byCode), null);
  }

  // ------------------------------------------------------------------ pricing data

  Future<Map<int, TaxDef>> taxesById() async {
    final rows = await _db.select(_db.taxes).get();
    return {for (final t in rows) t.id: TaxDef(id: t.id, name: t.name, amount: t.amount, priceInclude: t.priceInclude)};
  }

  Future<FiscalPositionDef?> fiscalPosition(int? id) async {
    if (id == null) return null;
    final row = await (_db.select(_db.fiscalPositions)..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return null;
    final map = <int, List<int>>{};
    asMap(_decode(row.taxMap)).forEach((k, v) => map[asInt(k)] = asList(v).map((e) => asInt(e)).toList());
    return FiscalPositionDef(id: row.id, name: row.name, taxMap: map);
  }

  /// All tiers of a pricelist: product id to tiers (ascending).
  Future<Map<int, List<PriceTier>>> tiersFor(int? pricelistId) async {
    if (pricelistId == null) return const {};
    final rows = await (_db.select(_db.pricelistTiers)
          ..where((t) => t.pricelistId.equals(pricelistId))
          ..orderBy([(t) => OrderingTerm.asc(t.minQty)]))
        .get();
    final out = <int, List<PriceTier>>{};
    for (final r in rows) {
      out.putIfAbsent(r.productId, () => []).add(PriceTier(r.minQty, r.price));
    }
    return out;
  }

  /// `{"<pricelist id>": "<version>"}` for the `/sync` request.
  Future<Map<String, String>> pricelistVersions() async {
    final rows = await _db.select(_db.pricelists).get();
    return {for (final r in rows) '${r.id}': r.version};
  }

  // ------------------------------------------------------------------ loads and stock snapshot

  Stream<List<VanLoad>> watchLoads() =>
      (_db.select(_db.loads)..orderBy([(t) => OrderingTerm.desc(t.date)])).watch().map((rows) => rows.map(_load).toList());

  Future<VanLoad?> getLoad(int id) async {
    final row = await (_db.select(_db.loads)..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _load(row);
  }

  Stream<VanLoad?> watchLoad(int id) =>
      (_db.select(_db.loads)..where((t) => t.id.equals(id))).watchSingleOrNull().map((r) => r == null ? null : _load(r));

  VanLoad _load(LoadRow r) => VanLoad(
        id: r.id,
        name: r.name,
        date: r.date,
        state: r.state,
        localState: r.localState,
        note: r.note,
        lines: asList(_decode(r.lines))
            .whereType<Map>()
            .map(asMap)
            .map((m) => LoadLine(productId: asInt(m['product_id']), uomId: asInt(m['uom_id']), qty: asDouble(m['qty'])))
            .toList(),
        received: asList(_decode(r.received))
            .whereType<Map>()
            .map(asMap)
            .map((m) => LoadReceivedLine(
                productId: asInt(m['product_id']),
                uomId: asInt(m['uom_id']),
                qtyReceived: asDouble(m['qty_received']),
                qtyBase: asDouble(m['qty_base'])))
            .toList(),
      );

  /// Marks a load as accepted on this device and keeps what was received (the stock shows it at once).
  Future<void> markLoadAccepted(int id, {required String state, required List<Map<String, dynamic>> received, String note = ''}) =>
      (_db.update(_db.loads)..where((t) => t.id.equals(id))).write(LoadsCompanion(
        localState: Value(state),
        received: Value(jsonEncode(received)),
        localNote: Value(note),
      ));

  Future<void> setLoadServerState(int id, String state) => (_db.update(_db.loads)..where((t) => t.id.equals(id))).write(
        LoadsCompanion(state: Value(state), localState: const Value(null), received: const Value('[]')),
      );

  /// Server snapshot (without the local effects).
  Future<Map<int, double>> vanStockSnapshot() async {
    final rows = await _db.select(_db.vanStock).get();
    return {for (final r in rows) r.productId: r.qty};
  }

  Future<DateTime?> vanStockAt() async => parseDate(await _kv.get(KvKeys.vanStockAt));

  // ------------------------------------------------------------------ server settlement and summary

  Map<String, dynamic> _decodeMap(String? s) {
    if (s == null) return const {};
    return asMap(_decode(s));
  }

  Stream<Map<String, dynamic>> watchServerSettlement() => _kv.watch(KvKeys.settlement).map(_decodeMap);
  Future<Map<String, dynamic>> serverSettlement() async => _decodeMap(await _kv.get(KvKeys.settlement));
  Stream<Map<String, dynamic>> watchServerSummary() => _kv.watch(KvKeys.summary).map(_decodeMap);

  static Object? _decode(String s) {
    try {
      return jsonDecode(s);
    } catch (_) {
      return null;
    }
  }
}
