import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../constants/app_config.dart';
import 'tables.dart';

part 'app_database.g.dart';

/// The local SQLite database (Drift). The UI reads only from here.
@DriftDatabase(tables: [
  Partners,
  Products,
  ProductBarcodes,
  Taxes,
  FiscalPositions,
  Pricelists,
  PricelistTiers,
  PlanDays,
  Loads,
  VanStock,
  Visits,
  Sales,
  SaleLines,
  SalePayments,
  Returns,
  ReturnLines,
  Collections,
  Settlements,
  StockCounts,
  Printers,
  TrackingPoints,
  OutboxOps,
  KeyValues,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// Opens the on-device database. WAL mode lets the background sync task (another isolate) and the
  /// app share the file safely.
  factory AppDatabase.open() => AppDatabase(
        driftDatabase(
          name: AppConfig.databaseName,
          native: DriftNativeOptions(
            setup: (db) {
              db.execute('PRAGMA journal_mode=WAL');
              db.execute('PRAGMA busy_timeout=5000');
            },
          ),
        ),
      );

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
        // Add `onUpgrade` steps here when schemaVersion is increased.
      );

  /// Emits once now and again after every write to one of [tables]. Unlike `customSelect(...).watch()` it does not
  /// compare query results, so a screen that recomputes its data from several tables is refreshed on every change
  /// (Drift streams only emit when the rows of their query differ).
  Stream<void> changes(Set<TableInfo<Table, dynamic>> tables) async* {
    yield null;
    await for (final _ in tableUpdates(TableUpdateQuery.onAllTables(tables))) {
      yield null;
    }
  }

  /// Wipes every table (sign-out / "clear local data"). The local sequence counter survives: `local_seq` values are
  /// never reused on this device (the server also reports the highest one it saw at the next sign-in).
  Future<void> clearAll() async {
    await transaction(() async {
      final keep = await (select(keyValues)..where((t) => t.key.isIn(const ['local_seq', 'device.id']))).get();
      for (final table in allTables) {
        await delete(table).go();
      }
      for (final row in keep) {
        await into(keyValues).insertOnConflictUpdate(row);
      }
    });
  }
}
