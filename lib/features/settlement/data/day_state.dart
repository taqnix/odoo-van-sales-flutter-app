import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/key_value_store.dart';
import '../../../core/utils/json_utils.dart';

/// Whether the business day is open for new sales, returns and collections.
class DayLock {
  const DayLock({this.locked = false, this.serverState = 'none', this.localStatus, this.settlementName = ''});

  /// A settlement was submitted (or approved) for the day: the day is read-only until tomorrow, unless the server rejected it.
  final bool locked;

  /// `none`, `submitted`, `approved`, `rejected` (for today; from the last sync).
  final String serverState;

  /// Status of the settlement made on this device today: `pending`, `synced`, `rejected` or null.
  final String? localStatus;
  final String settlementName;

  bool get isRejected => serverState == 'rejected' || localStatus == 'rejected';
}

/// Computes the day lock from the local settlement and the last server settlement.
///
/// Rule: if the server told us about a settlement of this very date, its state decides (submitted/approved lock,
/// rejected opens the day again). Otherwise a settlement made on this device that is pending or synced locks.
class DayStateRepository {
  DayStateRepository(this._db, this._kv);

  final AppDatabase _db;
  final KeyValueStore _kv;

  Future<DayLock> lockFor(String date) async {
    final local = await (_db.select(_db.settlements)
          ..where((t) => t.businessDate.equals(date) & t.status.isNotIn(['discarded']))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
          ..limit(1))
        .getSingleOrNull();
    final raw = await _kv.get(KvKeys.settlement);
    Map<String, dynamic> server = const {};
    if (raw != null) {
      try {
        server = asMap(jsonDecode(raw));
      } catch (_) {}
    }
    final serverDate = asString(server['date']);
    final serverState = serverDate == date ? asString(server['state'], 'none') : 'none';
    final name = serverDate == date ? asString(server['name']) : '';
    bool locked;
    if (serverDate == date && serverState != 'none') {
      locked = serverState == 'submitted' || serverState == 'approved';
      // A settlement just made on this device that the server has not seen yet still locks.
      if (!locked && serverState != 'rejected' && local != null && local.status == 'pending') locked = true;
    } else {
      locked = local != null && (local.status == 'pending' || local.status == 'synced');
    }
    return DayLock(locked: locked, serverState: serverState, localStatus: local?.status, settlementName: name);
  }

  Stream<DayLock> watch(String date) =>
      _db.changes({_db.settlements, _db.keyValues}).asyncMap((_) => lockFor(date));
}
