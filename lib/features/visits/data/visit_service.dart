import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/db/app_database.dart';
import '../../../core/utils/dates.dart';
import '../../master/models/partner.dart';
import '../../sync/data/outbox_repository.dart';
import '../../sync/models/outbox_op.dart';

/// Where a route stop stands today.
enum VisitStatus { toVisit, visiting, visited, noSale, closed, skipped }

/// The start / end of customer visits. Every change is a local row plus an outbox operation, in one transaction.
class VisitService {
  VisitService(this._db, this._outbox, {DateTime Function()? clock, Uuid? uuid})
      : _clock = clock ?? DateTime.now,
        _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final OutboxRepository _outbox;
  final DateTime Function() _clock;
  final Uuid _uuid;

  /// Starts a visit (`visit_start`). The caller has already run the geofence check; [inGeofence] and [overrideReason]
  /// are recorded as given.
  Future<VisitRow> start({
    required Partner partner,
    required bool planned,
    double? lat,
    double? lng,
    double? accuracy,
    double? distanceM,
    bool inGeofence = true,
    String? overrideReason,
  }) async {
    final now = _clock();
    final uuid = _uuid.v4();
    return _db.transaction(() async {
      final op = await _outbox.enqueue(
        type: OpType.visitStart,
        partnerId: partner.id,
        refUuid: uuid,
        deviceTime: now,
        payload: {
          'visit_uuid': uuid,
          'partner_id': partner.id,
          'planned': planned,
          // The server computes the distance itself from lat/lng: without a fix it sees 0/0 (outside).
          'lat': lat ?? 0.0,
          'lng': lng ?? 0.0,
          'accuracy': accuracy,
          'distance_m': distanceM,
          'in_geofence': inGeofence,
          if (overrideReason != null && overrideReason.isNotEmpty) 'override_reason': overrideReason,
        },
      );
      await _db.into(_db.visits).insert(VisitsCompanion.insert(
            uuid: uuid,
            partnerId: partner.id,
            partnerName: Value(partner.name),
            businessDate: dateKey(now),
            planned: Value(planned),
            startedAt: now,
            latitude: Value(lat),
            longitude: Value(lng),
            accuracy: Value(accuracy),
            distanceM: Value(distanceM),
            inGeofence: Value(inGeofence),
            overrideReason: Value(overrideReason),
            startOpUuid: Value(op.uuid),
          ));
      return (await getVisit(uuid))!;
    });
  }

  /// Ends a visit (`visit_end`). [outcome]: `sale`, `no_sale`, `closed`, `skipped`.
  Future<void> end(
    String visitUuid, {
    required String outcome,
    int? noSaleReasonId,
    String note = '',
    double? lat,
    double? lng,
    String? photoPath,
  }) async {
    final visit = await getVisit(visitUuid);
    if (visit == null || visit.endedAt != null) return;
    final now = _clock();
    await _db.transaction(() async {
      final op = await _outbox.enqueue(
        type: OpType.visitEnd,
        partnerId: visit.partnerId,
        refUuid: visitUuid,
        deviceTime: now,
        payload: {
          'visit_uuid': visitUuid,
          'outcome': outcome,
          if (noSaleReasonId != null) 'no_sale_reason_id': noSaleReasonId,
          if (note.isNotEmpty) 'note': note,
          if (lat != null) 'lat': lat,
          if (lng != null) 'lng': lng,
          if (photoPath != null) 'photo_file': photoPath,
        },
      );
      await (_db.update(_db.visits)..where((t) => t.uuid.equals(visitUuid))).write(VisitsCompanion(
        endedAt: Value(now),
        outcome: Value(outcome),
        noSaleReasonId: Value(noSaleReasonId),
        note: Value(note),
        endOpUuid: Value(op.uuid),
      ));
    });
  }

  Future<VisitRow?> getVisit(String uuid) => (_db.select(_db.visits)..where((t) => t.uuid.equals(uuid))).getSingleOrNull();

  /// The visit that is currently open (at most one).
  Stream<VisitRow?> watchOpenVisit() => (_db.select(_db.visits)
        ..where((t) => t.endedAt.isNull())
        ..orderBy([(t) => OrderingTerm.desc(t.startedAt)])
        ..limit(1))
      .watchSingleOrNull();

  Future<VisitRow?> openVisit() => (_db.select(_db.visits)
        ..where((t) => t.endedAt.isNull())
        ..orderBy([(t) => OrderingTerm.desc(t.startedAt)])
        ..limit(1))
      .getSingleOrNull();

  Stream<List<VisitRow>> watchVisitsOn(String date) =>
      (_db.select(_db.visits)..where((t) => t.businessDate.equals(date))..orderBy([(t) => OrderingTerm.asc(t.startedAt)])).watch();

  /// Whether the open visit already produced a sale / booking (then the outcome is `sale`).
  Future<bool> visitHasSale(String visitUuid) async {
    final s = await (_db.select(_db.sales)..where((t) => t.visitUuid.equals(visitUuid) & t.status.equals('discarded').not())).get();
    return s.isNotEmpty;
  }

  /// Status of each partner today from the local visits (and the server `done` flag).
  static VisitStatus statusOf({required int partnerId, required List<VisitRow> visitsToday, bool serverDone = false}) {
    final mine = visitsToday.where((v) => v.partnerId == partnerId).toList();
    if (mine.any((v) => v.endedAt == null)) return VisitStatus.visiting;
    if (mine.isNotEmpty) {
      mine.sort((a, b) => a.startedAt.compareTo(b.startedAt));
      // The best outcome of the day wins: a sale beats a later "closed".
      if (mine.any((v) => v.outcome == 'sale')) return VisitStatus.visited;
      final last = mine.last.outcome;
      return switch (last) {
        'no_sale' => VisitStatus.noSale,
        'closed' => VisitStatus.closed,
        'skipped' => VisitStatus.skipped,
        _ => VisitStatus.visited,
      };
    }
    return serverDone ? VisitStatus.visited : VisitStatus.toVisit;
  }
}

