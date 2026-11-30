import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/money.dart';
import '../../ledger/data/ledger_repository.dart';
import '../../ledger/models/exceptions.dart';
import '../../master/data/master_repository.dart';
import '../../master/models/product.dart';
import '../../session/models/remote_config.dart';
import '../../sync/data/outbox_repository.dart';
import '../../sync/models/outbox_op.dart';
import '../domain/settlement_math.dart';
import 'day_state.dart';

/// A product of the physical count.
class CountEntry {
  const CountEntry({required this.product, required this.expectedBase, this.countedBase});
  final Product product;

  /// Expected quantity in base units (the live van stock).
  final double expectedBase;

  /// What the salesman counted (null: not counted yet).
  final double? countedBase;

  bool get counted => countedBase != null;
  double get diffBase => (countedBase ?? expectedBase) - expectedBase;
  double get unitValue => product.listPrice;
}

/// Everything the settlement wizard shows, computed from local data.
class SettlementPlan {
  const SettlementPlan({required this.date, required this.day, required this.entries, required this.lock});
  final String date;
  final DayFigures day;
  final List<CountEntry> entries;
  final DayLock lock;

  DaySummary get money => day.money;
  bool get allCounted => entries.every((e) => e.counted);
  int get countedLines => entries.where((e) => e.counted).length;

  StockVarianceSummary get variance => SettlementMath.stockVariance([
        for (final e in entries.where((e) => e.counted))
          CountLine(productId: e.product.id, name: e.product.name, expectedBase: e.expectedBase, countedBase: e.countedBase!, unitValue: e.unitValue),
      ]);
}

/// The end-of-day settlement: stock count, cash handover and `settlement_submit`.
class SettlementService {
  SettlementService({
    required this.db,
    required this.outbox,
    required this.ledger,
    required this.master,
    required this.dayState,
    required this.config,
    DateTime Function()? clock,
    Uuid? uuid,
  })  : _clock = clock ?? DateTime.now,
        _uuid = uuid ?? const Uuid();

  final AppDatabase db;
  final OutboxRepository outbox;
  final LedgerRepository ledger;
  final MasterRepository master;
  final DayStateRepository dayState;
  final RemoteConfig Function() config;
  final DateTime Function() _clock;
  final Uuid _uuid;

  String get today => dateKey(_clock());

  Stream<SettlementPlan> watchPlan() => db
      .changes({
        db.vanStock,
        db.sales,
        db.saleLines,
        db.salePayments,
        db.returns,
        db.returnLines,
        db.collections,
        db.loads,
        db.products,
        db.stockCounts,
        db.visits,
        db.settlements,
        db.keyValues,
      })
      .asyncMap((_) async {
        final t = Stopwatch()..start();
        try {
          return await plan();
        } finally {
          debugPrint('[settlement] plan computed in ${t.elapsedMilliseconds} ms');
        }
      });

  Future<SettlementPlan> plan() async {
    final date = today;
    final stock = await ledger.effectiveStock();
    final soldToday = await db
        .customSelect(
          "SELECT DISTINCT sl.product_id AS pid FROM sale_lines sl JOIN sales s ON s.uuid = sl.sale_uuid WHERE s.business_date = ? AND s.status != 'discarded'",
          variables: [Variable<String>(date)],
          readsFrom: {db.sales, db.saleLines},
        )
        .get();
    final counts = {for (final c in await (db.select(db.stockCounts)..where((t) => t.businessDate.equals(date))).get()) c.productId: c.counted};
    final ids = <int>{
      for (final e in stock.entries)
        if (e.value.abs() > 1e-9) e.key,
      for (final r in soldToday) r.read<int>('pid'),
      ...counts.keys,
    };
    final products = await master.productsByIds(ids);
    products.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    final entries = [
      for (final p in products) CountEntry(product: p, expectedBase: stock[p.id] ?? 0, countedBase: counts[p.id]),
    ];
    return SettlementPlan(date: date, day: await ledger.dayFigures(date), entries: entries, lock: await dayState.lockFor(date));
  }

  Future<void> setCount(int productId, double? qtyBase) async {
    final date = today;
    if (qtyBase == null) {
      await (db.delete(db.stockCounts)..where((t) => t.businessDate.equals(date) & t.productId.equals(productId))).go();
      return;
    }
    await db.into(db.stockCounts).insertOnConflictUpdate(StockCountsCompanion.insert(businessDate: date, productId: productId, counted: qtyBase));
  }

  /// Fills every uncounted line with the expected quantity ("everything is as expected").
  Future<void> fillExpected(List<CountEntry> entries) async {
    final date = today;
    // One transaction: the screen is refreshed once, not once per product.
    await db.transaction(() async {
      for (final e in entries.where((e) => !e.counted)) {
        await db.into(db.stockCounts).insertOnConflictUpdate(StockCountsCompanion.insert(businessDate: date, productId: e.product.id, counted: e.expectedBase));
      }
    });
  }

  Future<void> submit({
    required double handoverAmount,
    Map<String, int> denominations = const {},
    String note = '',
    String? signaturePath,
  }) async {
    final cfg = config();
    final decimals = cfg.currency.decimals;
    final now = _clock();
    final date = dateKey(now);
    if ((await dayState.lockFor(date)).locked) throw const DayClosedException();
    final p = await plan();
    if (cfg.settlement.requireCount && !p.allCounted) throw const ValidationException('count_incomplete');
    if (handoverAmount < 0) throw const ValidationException('payment_amount');
    final expectedCash = SettlementMath.summarize(await ledger.moneyEntries(date), decimals: decimals).expectedCash;
    final variance = SettlementMath.cashVariance(expected: expectedCash, declared: handoverAmount, decimals: decimals);
    final counts = [for (final e in p.entries.where((e) => e.counted)) {'product_id': e.product.id, 'qty': e.countedBase}];
    final uuid = _uuid.v4();
    await db.transaction(() async {
      final op = await outbox.enqueue(
        type: OpType.settlementSubmit,
        refUuid: uuid,
        deviceTime: now,
        payload: {
          'settlement_uuid': uuid,
          'date': date,
          'counts': counts,
          'cash': {'handover_amount': roundHalfUp(handoverAmount, decimals), if (denominations.isNotEmpty) 'denominations': denominations},
          if (note.isNotEmpty) 'note': note,
          if (signaturePath != null) 'signature_file': signaturePath,
        },
      );
      await db.into(db.settlements).insert(SettlementsCompanion.insert(
            uuid: uuid,
            opUuid: op.uuid,
            businessDate: date,
            createdAt: now,
            counts: Value(jsonEncode(counts)),
            expectedCash: Value(expectedCash),
            handoverAmount: Value(handoverAmount),
            denominations: Value(jsonEncode(denominations)),
            cashVariance: Value(variance),
            stockVarianceValue: Value(p.variance.netValue),
            note: Value(note),
            signaturePath: Value(signaturePath),
          ));
    });
  }

  /// The latest settlement made on this device for today (any status except discarded).
  Stream<SettlementRow?> watchLatest() => (db.select(db.settlements)
        ..where((t) => t.businessDate.equals(today) & t.status.equals('discarded').not())
        ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
        ..limit(1))
      .watchSingleOrNull();
}
