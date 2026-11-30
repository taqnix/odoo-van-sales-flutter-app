import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/service_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/state_views.dart';
import '../../session/providers/session_provider.dart';
import '../../sync/widgets/sync_status_chip.dart';
import '../../visits/data/visit_service.dart';
import '../providers/route_providers.dart';
import '../widgets/status_ui.dart';

/// Today's route (the permanent journey plan) in visiting order.
class RouteScreen extends ConsumerStatefulWidget {
  const RouteScreen({super.key});

  @override
  ConsumerState<RouteScreen> createState() => _RouteScreenState();
}

class _RouteScreenState extends ConsumerState<RouteScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => ref.read(positionProvider.notifier).refresh());
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => ref.read(positionProvider.notifier).refresh());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final stops = ref.watch(routeStopsProvider);
    final progress = RouteProgress.of(ref.watch(routeStopsProvider).value ?? const <RouteStop>[]);
    final config = ref.watch(configProvider);
    final van = ref.watch(vanProvider);
    final locale = ref.watch(localeProvider).languageCode;
    final allowUnplanned = (van?.allowUnplanned ?? false) && config.features.allowUnplanned;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.todaysRoute, style: const TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(tooltip: l10n.routeMap, icon: const Icon(Icons.map_outlined), onPressed: () => context.push('/route/map')),
          if (allowUnplanned) IconButton(tooltip: l10n.unplannedVisit, icon: const Icon(Icons.person_search_outlined), onPressed: () => context.push('/customers')),
          const SyncStatusChip(compact: true),
          const SizedBox(width: 8),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          unawaited(ref.read(positionProvider.notifier).refresh());
          await ref.read(syncControllerProvider).syncNow(force: true);
        },
        child: stops.when(
          loading: () => const LoadingView(),
          error: (e, _) => ErrorView(message: '$e'),
          data: (list) {
            if (list.isEmpty) {
              return ListView(children: [
                SizedBox(
                  height: 420,
                  child: EmptyState(
                    icon: Icons.alt_route,
                    title: l10n.emptyRouteTitle,
                    message: l10n.emptyRouteMessage,
                    action: allowUnplanned ? FilledButton.icon(onPressed: () => context.push('/customers'), icon: const Icon(Icons.person_search_outlined), label: Text(l10n.unplannedVisit)) : null,
                  ),
                ),
              ]);
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              itemCount: list.length + 1,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                if (i == 0) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          Text(l10n.visitsOf(progress.done.toString(), progress.planned.toString()), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                          const Spacer(),
                          StatusPill(label: l10n.strikeRateValue('${(progress.strikeRate * 100).round()}%'), color: theme.colorScheme.primary, icon: Icons.track_changes),
                        ]),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(value: progress.fraction, minHeight: 10, backgroundColor: theme.colorScheme.surfaceContainerHighest),
                        ),
                      ]),
                    ),
                  );
                }
                return _StopCard(stop: list[i - 1], locale: locale);
              },
            );
          },
        ),
      ),
    );
  }
}

class _StopCard extends ConsumerWidget {
  const _StopCard({required this.stop, required this.locale});

  final RouteStop stop;
  final String locale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final money = ref.watch(configProvider).currency;
    final color = stop.status.color;
    final done = stop.status != VisitStatus.toVisit && stop.status != VisitStatus.visiting;
    final p = stop.partner;
    final balance = stop.balance;
    final overdue = p.credit.overdue > 0;
    return Card(
      color: stop.status == VisitStatus.visiting ? color.withValues(alpha: 0.08) : null,
      shape: stop.status == VisitStatus.visiting
          ? RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: color, width: 1.5))
          : null,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/outlet/${p.id}'),
        child: Opacity(
          opacity: done ? 0.78 : 1,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                child: done && stop.status == VisitStatus.visited
                    ? const Icon(Icons.check, color: Colors.white, size: 22)
                    : Text('${stop.sequence}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(p.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800))),
                    if (stop.hasPendingSync) Padding(padding: const EdgeInsetsDirectional.only(start: 6), child: Icon(Icons.cloud_upload_outlined, size: 16, color: theme.colorScheme.tertiary)),
                  ]),
                  const SizedBox(height: 2),
                  Text([p.ref, p.address].where((e) => e.isNotEmpty).join(' · '), maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                  const SizedBox(height: 8),
                  Wrap(spacing: 6, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
                    StatusPill(label: stop.status.label(l10n), color: color, icon: stop.status.icon),
                    if (p.blocked) StatusPill(label: l10n.blockedShort, color: theme.colorScheme.error, icon: Icons.block),
                    if (balance > 0.005) StatusPill(label: l10n.balanceShort(Fmt.money(balance, money)), color: overdue ? theme.colorScheme.error : const Color(0xFFD97706), icon: Icons.account_balance_wallet_outlined),
                  ]),
                ]),
              ),
              if (stop.distanceM != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 8),
                  child: Column(children: [
                    Icon(Icons.near_me_outlined, size: 18, color: theme.colorScheme.onSurfaceVariant),
                    Text(Fmt.distanceKm(stop.distanceM! / 1000, l10n, locale), style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700)),
                  ]),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}
