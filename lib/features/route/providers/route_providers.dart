import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/providers.dart';
import '../../../core/service_providers.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/geo.dart';
import '../../master/data/master_repository.dart';
import '../../master/models/partner.dart';
import '../../payments/domain/credit_policy.dart';
import '../../settlement/data/day_state.dart';
import '../../tracking/domain/tracking_policy.dart';
import '../../visits/data/visit_service.dart';

/// Today's date key; changes at midnight.
final todayProvider = StreamProvider<String>((ref) async* {
  var last = dateKey(DateTime.now());
  yield last;
  await for (final _ in Stream<void>.periodic(const Duration(seconds: 30))) {
    final now = dateKey(DateTime.now());
    if (now != last) {
      last = now;
      yield now;
    }
  }
});

String todayKey(Ref ref) => ref.watch(todayProvider).value ?? dateKey(DateTime.now());

/// The phone's last known position. Refreshed by the screens that need it (route, visit check).
class PositionNotifier extends Notifier<Fix?> {
  @override
  Fix? build() => ref.read(locationSourceProvider).lastFix;

  /// Asks for a fresh fix (up to the GPS timeout) and publishes it.
  Future<Fix?> refresh() async {
    final fix = await ref.read(locationSourceProvider).currentFix();
    state = fix ?? state;
    return fix;
  }

  void set(Fix? fix) => state = fix;
}

final positionProvider = NotifierProvider<PositionNotifier, Fix?>(PositionNotifier.new);

/// A stop of today's route as the list shows it.
class RouteStop {
  const RouteStop({required this.entry, required this.status, this.distanceM, this.effects = const LedgerEffects(), this.visit, this.hasPendingSync = false});

  final PlanEntry entry;
  final VisitStatus status;
  final double? distanceM;
  final LedgerEffects effects;
  final VisitRow? visit;
  final bool hasPendingSync;

  Partner get partner => entry.partner;
  int get sequence => entry.sequence;

  /// Server balance plus the effect of documents not synced yet.
  double get balance => partner.credit.balance + effects.balanceDelta;
}

final planProvider = StreamProvider<List<PlanEntry>>((ref) {
  final date = todayKey(ref);
  return ref.watch(masterRepositoryProvider).watchPlan(date);
});

final visitsTodayProvider = StreamProvider<List<VisitRow>>((ref) {
  final date = todayKey(ref);
  return ref.watch(visitServiceProvider).watchVisitsOn(date);
});

final allEffectsProvider = StreamProvider<Map<int, LedgerEffects>>((ref) => ref.watch(ledgerRepositoryProvider).watchAllEffects());

/// Today's route with the local visit status, the distance from the phone and the balance with pending effects.
final routeStopsProvider = Provider<AsyncValue<List<RouteStop>>>((ref) {
  final plan = ref.watch(planProvider);
  final visits = ref.watch(visitsTodayProvider).value ?? const <VisitRow>[];
  final effects = ref.watch(allEffectsProvider).value ?? const <int, LedgerEffects>{};
  final pending = ref.watch(pendingPartnerIdsProvider).value ?? const <int>{};
  final fix = ref.watch(positionProvider);
  return plan.whenData((entries) => [
        for (final e in entries)
          RouteStop(
            entry: e,
            status: VisitService.statusOf(partnerId: e.partner.id, visitsToday: visits, serverDone: e.serverDone),
            distanceM: (fix != null && e.partner.hasLocation) ? distanceMeters(fix.lat, fix.lng, e.partner.latitude!, e.partner.longitude!) : null,
            effects: effects[e.partner.id] ?? const LedgerEffects(),
            visit: visits.where((v) => v.partnerId == e.partner.id).lastOrNull,
            hasPendingSync: pending.contains(e.partner.id),
          ),
      ]);
});

/// Visited share of the route (strike rate = productive visits / visits made).
class RouteProgress {
  const RouteProgress({required this.planned, required this.done, required this.productive});
  final int planned;
  final int done;
  final int productive;

  double get fraction => planned == 0 ? 0 : (done / planned).clamp(0, 1).toDouble();
  double get strikeRate => done == 0 ? 0 : productive / done;

  /// Computed by the widgets (not a provider: chained providers flushed during a build make Riverpod 3 complain).
  factory RouteProgress.of(List<RouteStop> stops) => RouteProgress(
        planned: stops.length,
        done: stops.where((s) => s.status != VisitStatus.toVisit && s.status != VisitStatus.visiting).length,
        productive: stops.where((s) => s.status == VisitStatus.visited).length,
      );
}

final partnerProvider = StreamProvider.family<Partner?, int>((ref, id) => ref.watch(masterRepositoryProvider).watchPartner(id));

final partnerEffectsProvider = StreamProvider.family<LedgerEffects, int>((ref, id) => ref.watch(ledgerRepositoryProvider).watchEffectsFor(id));

/// The day lock for today.
final dayLockProvider = StreamProvider<DayLock>((ref) {
  final date = todayKey(ref);
  return ref.watch(dayStateRepositoryProvider).watch(date);
});

final effectiveStockProvider = StreamProvider<Map<int, double>>((ref) => ref.watch(ledgerRepositoryProvider).watchEffectiveStock());
