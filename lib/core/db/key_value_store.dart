
import 'app_database.dart';

/// Keys used in the `key_values` table.
class KvKeys {
  const KvKeys._();
  static const cursor = 'sync.cursor';
  static const masterLoaded = 'sync.master_loaded';
  static const vanStockAt = 'sync.van_stock_at';
  static const settlement = 'sync.settlement';
  static const summary = 'sync.summary';

  /// The immutable per-device operation counter (see `OutboxOps`).
  static const localSeq = 'local_seq';
  static String dayOpened(String date) => 'day.opened.$date';
  static const printerAuto = 'printer.auto_print';
  static const printerPaper = 'printer.paper_mm';
  static const printerMode = 'printer.mode';
  static const printerCopies = 'printer.copies';
  static const printerDrawer = 'printer.drawer';
  static const logoPng = 'company.logo_b64';
  static const logoFetchedFor = 'company.logo_url';
  static const lastSyncAt = 'sync.last_at';
  static const lastSyncError = 'sync.last_error';
  static const lastServerTime = 'sync.server_time';
  static const lastPosition = 'location.last';
  static const deviceId = 'device.id';
  static const pushToken = 'push.token';
  static const trackingLastSend = 'tracking.last_send';
  static const trackingLastError = 'tracking.last_error';
  static const offlineSimulated = 'debug.offline';
}

/// Small string key/value store backed by Drift (sync cursors and bookkeeping).
class KeyValueStore {
  KeyValueStore(this._db);

  final AppDatabase _db;

  Future<String?> get(String key) async {
    final row = await (_db.select(_db.keyValues)..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> set(String key, String? value) async {
    if (value == null) {
      await (_db.delete(_db.keyValues)..where((t) => t.key.equals(key))).go();
      return;
    }
    await _db.into(_db.keyValues).insertOnConflictUpdate(KeyValuesCompanion.insert(key: key, value: value));
  }

  Stream<String?> watch(String key) =>
      (_db.select(_db.keyValues)..where((t) => t.key.equals(key))).watchSingleOrNull().map((r) => r?.value);

  Future<void> removeAll(Iterable<String> keys) => (_db.delete(_db.keyValues)..where((t) => t.key.isIn(keys))).go();
}
