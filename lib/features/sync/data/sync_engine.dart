import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_exception.dart';
import '../../../core/constants/app_config.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/key_value_store.dart';
import '../../../core/utils/json_utils.dart';
import '../../ledger/data/ledger_repository.dart';
import '../../master/data/master_repository.dart';
import '../models/outbox_op.dart';
import '../models/sync_models.dart';
import 'outbox_repository.dart';

/// Where the engine currently stands.
enum SyncPhase { idle, syncing, offline, error }

class SyncStatus {
  const SyncStatus({this.phase = SyncPhase.idle, this.lastSyncAt, this.lastError});
  final SyncPhase phase;
  final DateTime? lastSyncAt;
  final String? lastError;

  SyncStatus copyWith({SyncPhase? phase, DateTime? lastSyncAt, String? lastError, bool clearError = false}) => SyncStatus(
        phase: phase ?? this.phase,
        lastSyncAt: lastSyncAt ?? this.lastSyncAt,
        lastError: clearError ? null : (lastError ?? this.lastError),
      );
}

enum SyncNoticeKind { issue, flagged, loadReady }

/// One-off messages for the UI (snackbars).
class SyncNotice {
  const SyncNotice(this.kind, {this.message, this.flags = const []});
  final SyncNoticeKind kind;
  final String? message;
  final List<String> flags;
}

class SyncReport {
  const SyncReport({this.pushed = 0, this.applied = 0, this.rejected = 0, this.error, this.offline = false, this.skipped = false});
  final int pushed;
  final int applied;
  final int rejected;
  final String? error;
  final bool offline;

  /// Nothing was done (another run was in progress or the user is signed out).
  final bool skipped;

  bool get ok => error == null && !offline;
}

typedef LocationGetter = Future<({double lat, double lng})?> Function();

/// Pushes the outbox and pulls the master data. UI-free so it also runs in the background task isolate.
///
/// One run: (1) push the pending operations in `local_seq` order, in batches of at most [AppConfig.syncBatchSize]; every
/// request also pulls the master data; (2) when nothing was pending, one pull-only request. A run stops at the first
/// connectivity loss; the operations stay in the outbox and are retried (exponential backoff with jitter for server
/// errors).
///
/// Merge rule (API.md "Conflict policy"): the sync answer replaces customers, products, taxes, pricelists, the plan, the
/// loads and the van stock SNAPSHOT. Local documents that the server has not acknowledged yet keep their effect on
/// balances and stock because the effect is added when reading (see [LedgerRepository]); the answer never overwrites it.
class SyncEngine {
  SyncEngine({
    required this.api,
    required this.db,
    required this.outbox,
    required this.master,
    required this.ledger,
    required this.kv,
    required this.deviceId,
    this.location,
    this.isOnline,
    DateTime Function()? clock,
    this.maxBatchBytes = 6 * 1024 * 1024,
  }) : _clock = clock ?? DateTime.now;

  final ApiClient api;
  final AppDatabase db;
  final OutboxRepository outbox;
  final MasterRepository master;
  final LedgerRepository ledger;
  final KeyValueStore kv;
  final String Function() deviceId;
  final LocationGetter? location;
  final bool Function()? isOnline;
  final DateTime Function() _clock;

  /// Upper bound for the encoded photo data of one request.
  final int maxBatchBytes;

  final _statusController = StreamController<SyncStatus>.broadcast();
  final _noticeController = StreamController<SyncNotice>.broadcast();
  SyncStatus _status = const SyncStatus();
  Future<SyncReport>? _running;
  bool _rerun = false;
  bool _forceFullNext = false;
  int _batchLimit = AppConfig.syncBatchSize;

  SyncStatus get status => _status;
  Stream<SyncStatus> get statusStream => _statusController.stream;
  Stream<SyncNotice> get notices => _noticeController.stream;
  bool get isRunning => _running != null;

  void _emit(SyncStatus s) {
    _status = s;
    if (!_statusController.isClosed) _statusController.add(s);
  }

  void dispose() {
    _statusController.close();
    _noticeController.close();
  }

  /// Loads the last sync time (for the status chip after a restart).
  Future<void> restoreStatus() async {
    final last = parseDate(await kv.get(KvKeys.lastSyncAt));
    _emit(_status.copyWith(lastSyncAt: last));
  }

  /// Runs a sync now. While one is running, the call joins it (and asks for one more pass if new work arrived).
  /// [fullRefresh] asks the server for the complete master data (`include_master`).
  Future<SyncReport> run({bool fullRefresh = false, bool ignoreBackoff = false}) {
    if (fullRefresh) _forceFullNext = true;
    final current = _running;
    if (current != null) {
      _rerun = true;
      return current;
    }
    final future = _runLoop(ignoreBackoff: ignoreBackoff).whenComplete(() => _running = null);
    _running = future;
    return future;
  }

  Future<SyncReport> _runLoop({required bool ignoreBackoff}) async {
    var total = const SyncReport();
    var guard = 0;
    do {
      _rerun = false;
      final report = await _runOnce(ignoreBackoff: ignoreBackoff);
      total = SyncReport(
        pushed: total.pushed + report.pushed,
        applied: total.applied + report.applied,
        rejected: total.rejected + report.rejected,
        error: report.error,
        offline: report.offline,
        skipped: report.skipped,
      );
      if (!report.ok) break;
    } while (_rerun && ++guard < 5);
    return total;
  }

  Future<SyncReport> _runOnce({required bool ignoreBackoff}) async {
    if (isOnline != null && !isOnline!()) {
      _emit(_status.copyWith(phase: SyncPhase.offline));
      return const SyncReport(offline: true);
    }
    _emit(_status.copyWith(phase: SyncPhase.syncing, clearError: true));
    try {
      await outbox.recoverInterrupted();
      if (ignoreBackoff) await outbox.clearBackoff();
      var pushed = 0, applied = 0, rejected = 0;
      var pulledOnce = false;
      var iterations = 0;
      while (iterations++ < 500) {
        final batch = await outbox.nextBatch(limit: _batchLimit);
        if (batch.isEmpty && pulledOnce) break;
        final outcome = await _exchange(batch);
        pulledOnce = true;
        pushed += batch.length;
        applied += outcome.applied;
        rejected += outcome.rejected;
        if (batch.isEmpty) break;
        if (outcome.stop) break;
      }
      final now = _clock().toUtc();
      await kv.set(KvKeys.lastSyncAt, formatApiDate(now));
      await kv.set(KvKeys.lastSyncError, null);
      _emit(SyncStatus(phase: SyncPhase.idle, lastSyncAt: now));
      return SyncReport(pushed: pushed, applied: applied, rejected: rejected);
    } on ApiException catch (e) {
      if (e.isNetwork) {
        _emit(_status.copyWith(phase: SyncPhase.offline));
        return const SyncReport(offline: true);
      }
      final message = e.message.isEmpty ? e.code : e.message;
      await kv.set(KvKeys.lastSyncError, message);
      _emit(_status.copyWith(phase: SyncPhase.error, lastError: message));
      return SyncReport(error: message);
    } catch (e, st) {
      debugPrint('[sync] unexpected error: $e\n$st');
      await kv.set(KvKeys.lastSyncError, e.toString());
      _emit(_status.copyWith(phase: SyncPhase.error, lastError: e.toString()));
      return SyncReport(error: e.toString());
    }
  }

  // ------------------------------------------------------------------ one request

  Future<_Outcome> _exchange(List<OutboxOp> batch) async {
    // Turn the stored operations into wire operations (photos and signatures are read from their files).
    final wire = <Map<String, dynamic>>[];
    final sent = <OutboxOp>[];
    var bytes = 0;
    for (final op in batch) {
      final payload = await wirePayload(op.payload);
      final size = _b64Size(payload);
      if (sent.isNotEmpty && bytes + size > maxBatchBytes) break;
      bytes += size;
      sent.add(op);
      wire.add({
        'uuid': op.uuid,
        'type': op.type,
        'local_seq': op.localSeq,
        'device_time': formatApiDate(op.deviceTime),
        'payload': payload,
      });
    }

    final cursor = await kv.get(KvKeys.cursor);
    final loaded = await kv.get(KvKeys.masterLoaded);
    final includeMaster = _forceFullNext || loaded == null || cursor == null;
    final position = await location?.call();

    final body = <String, dynamic>{
      'device_id': deviceId(),
      'cursor': includeMaster ? null : cursor,
      'include_master': includeMaster,
      'pricelist_versions': includeMaster ? <String, String>{} : await master.pricelistVersions(),
      if (position != null) 'location': {'lat': position.lat, 'lng': position.lng},
      'ops': wire,
    };

    if (sent.isNotEmpty) await outbox.markSending(sent.map((o) => o.uuid));
    final SyncResponse response;
    try {
      response = await api.sync(body);
    } on ApiException catch (e) {
      if (sent.isNotEmpty) await _handleRequestFailure(sent, e);
      if (e.isNetwork) rethrow; // stop at connectivity loss
      if (e.statusCode == 400 || e.statusCode == 413) {
        if (sent.length > 1) {
          _batchLimit = 1; // find the offending operation by sending one at a time
          return const _Outcome(stop: false);
        }
        if (sent.length == 1) {
          await outbox.markRejected(sent.first.uuid, code: e.code, message: e.message);
          await ledger.onRejected(sent.first, e.code, e.message);
          _batchLimit = AppConfig.syncBatchSize;
          return const _Outcome(rejected: 1);
        }
      }
      rethrow;
    }
    if (_batchLimit != AppConfig.syncBatchSize && sent.length <= 1) _batchLimit = AppConfig.syncBatchSize;
    _forceFullNext = false;
    return _applyResponse(sent, response, includeMaster: includeMaster);
  }

  Future<void> _handleRequestFailure(List<OutboxOp> sent, ApiException e) async {
    final uuids = sent.map((o) => o.uuid);
    if (e.isNetwork || e.isUnauthorized || e.statusCode == 400 || e.statusCode == 413) {
      await outbox.markPending(uuids); // connectivity loss and refused tokens do not count as an attempt
    } else {
      await outbox.markRetryLater(uuids, error: e.message.isEmpty ? e.code : e.message);
    }
  }

  /// Replaces every `*_file` entry (a path in the app folder) by `*_b64` with the file content. A missing file is
  /// dropped: the sale already happened, a lost photo must not block it ("business reality wins").
  @visibleForTesting
  static Future<Map<String, dynamic>> wirePayload(Map<String, dynamic> payload) async {
    Future<Object?> walk(Object? node) async {
      if (node is Map) {
        final out = <String, dynamic>{};
        for (final entry in node.entries) {
          final key = entry.key.toString();
          if (key.endsWith('_file')) {
            final path = entry.value;
            if (path is String && path.isNotEmpty) {
              final file = File(path);
              if (await file.exists()) out['${key.substring(0, key.length - 5)}_b64'] = base64Encode(await file.readAsBytes());
            }
          } else {
            out[key] = await walk(entry.value);
          }
        }
        return out;
      }
      if (node is List) return [for (final e in node) await walk(e)];
      return node;
    }

    return asMap(await walk(payload));
  }

  int _b64Size(Object? node) {
    if (node is Map) {
      var n = 0;
      node.forEach((k, v) => n += (k.toString().endsWith('_b64') && v is String) ? v.length : _b64Size(v));
      return n;
    }
    if (node is List) return node.fold(0, (a, e) => a + _b64Size(e));
    return 0;
  }

  // ------------------------------------------------------------------ applying the answer

  Future<_Outcome> _applyResponse(List<OutboxOp> sent, SyncResponse r, {required bool includeMaster}) async {
    var applied = 0, rejected = 0;
    final byUuid = {for (final res in r.results) res.uuid: res};
    final notices = <SyncNotice>[];

    await db.transaction(() async {
      // 1. Results of my operations. They leave the outbox before the master data is merged.
      for (final op in sent) {
        final res = byUuid[op.uuid];
        if (res == null) {
          // The server did not answer this operation: try again later (counts as an attempt, so it cannot loop forever).
          await outbox.markRetryLater([op.uuid], error: 'No result returned by the server');
          continue;
        }
        if (res.isSuccess) {
          applied++;
          await outbox.remove(op.uuid);
          await _onApplied(op, res);
          final flags = res.flags;
          if (flags.isNotEmpty) notices.add(SyncNotice(SyncNoticeKind.flagged, flags: flags));
        } else {
          rejected++;
          await outbox.markRejected(op.uuid, code: res.code ?? res.status, message: res.message, conflict: res.isConflict);
          await ledger.onRejected(op, res.code ?? res.status, res.message);
          notices.add(SyncNotice(SyncNoticeKind.issue, message: res.message ?? res.code));
        }
      }

      // 2. Master data (server-authoritative) and the stock snapshot.
      await master.applySync(r, fullRefresh: includeMaster);

      // 3. Cursors and the sequence counter.
      if (r.cursor != null) await kv.set(KvKeys.cursor, r.cursor);
      if (includeMaster) await kv.set(KvKeys.masterLoaded, formatApiDate(_clock()));
      if (r.serverTime != null) await kv.set(KvKeys.lastServerTime, formatApiDate(r.serverTime!));
      if (r.lastLocalSeq != null) await outbox.raiseSeqTo(r.lastLocalSeq!);
    });
    notices.forEach(_noticeController.add);
    return _Outcome(applied: applied, rejected: rejected);
  }

  Future<void> _onApplied(OutboxOp op, OpResult res) async {
    if (op.type == OpType.customerCreate) {
      final from = int.tryParse(op.refUuid ?? '') ?? op.partnerId;
      final to = asIntOrNull(res.data['partner_id']);
      if (from != null && to != null && from != to) {
        await ledger.remapPartner(from, to);
        await outbox.remapPartnerId(from, to);
      }
      return;
    }
    await ledger.onApplied(op, res);
  }

  // ------------------------------------------------------------------ user decisions on issues

  /// "Discard" in Sync issues: forget the operation. A sale that already happened stops counting for stock, balance and
  /// cash, so the UI asks for a deliberate confirmation first.
  Future<void> discard(OutboxOp op) async {
    await db.transaction(() async {
      await outbox.remove(op.uuid);
      await ledger.onDiscarded(op);
    });
  }

  /// "Retry" in Sync issues.
  Future<void> retry(OutboxOp op) async {
    await outbox.retry(op.uuid);
    await ledger.onRetried(op);
  }
}

class _Outcome {
  const _Outcome({this.applied = 0, this.rejected = 0, this.stop = false});
  final int applied;
  final int rejected;
  final bool stop;
}
