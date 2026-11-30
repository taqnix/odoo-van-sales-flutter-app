import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/db/key_value_store.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/providers.dart';
import '../../../core/service_providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/pills.dart';
import '../../ledger/data/ledger_repository.dart';
import '../../loads/providers/load_providers.dart';
import '../../route/providers/route_providers.dart';
import '../../session/providers/session_provider.dart';
import '../../stock/providers/stock_providers.dart';
import '../../sync/widgets/sync_status_chip.dart';

final dayFiguresProvider = StreamProvider<DayFigures>((ref) {
  final date = todayKey(ref);
  return ref.watch(ledgerRepositoryProvider).watchDayFigures(date);
});

/// Today at a glance: the day state, the KPIs and the next things to do.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = ref.watch(localeProvider).languageCode;
    final session = ref.watch(sessionProvider);
    final config = ref.watch(configProvider);
    final money = config.currency;
    final figures = ref.watch(dayFiguresProvider).value ?? const DayFigures();
    final progress = RouteProgress.of(ref.watch(routeStopsProvider).value ?? const <RouteStop>[]);
    final loads = ref.watch(pendingLoadsProvider);
    final lock = ref.watch(dayLockProvider).value;
    final dayOpen = ref.watch(dayOpenProvider).value ?? false;
    final stockValue = stockValueOf(ref.watch(stockItemsProvider).value ?? const <StockItem>[]);
    final van = session.van;
    final collected = figures.money.collectedTotal;
    final strike = progress.strikeRate;

    String pct(double v) => '${(v * 100).round()}%';

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l10n.greeting(session.user?.name.split(' ').first ?? ''), style: const TextStyle(fontWeight: FontWeight.w800)),
          Text(Fmt.date(DateTime.now(), locale), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ]),
        actions: const [SyncStatusChip(), SizedBox(width: 12)],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(syncControllerProvider).syncNow(force: true);
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          children: [
            _DayCard(dayOpen: dayOpen, lock: lock, vanName: van == null ? '' : '${van.code} · ${van.name}'),
            const SizedBox(height: 12),
            if (loads.isNotEmpty) ...[
              NoticeBanner(
                icon: Icons.local_shipping_outlined,
                kind: NoticeKind.warning,
                title: l10n.loadsWaitingTitle(loads.length.toString()),
                message: l10n.loadsWaitingMessage,
                action: FilledButton.tonal(onPressed: () => context.push('/loads'), child: Text(l10n.reviewLoads)),
              ),
              const SizedBox(height: 12),
            ],
            // Route progress.
            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => context.go('/route'),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Icon(Icons.alt_route, color: theme.colorScheme.primary),
                      const SizedBox(width: 8),
                      Expanded(child: Text(l10n.todaysRoute, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800))),
                      Text(l10n.visitsOf(progress.done.toString(), progress.planned.toString()), style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                    ]),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(value: progress.fraction, minHeight: 10, backgroundColor: theme.colorScheme.surfaceContainerHighest),
                    ),
                    const SizedBox(height: 8),
                    Text(l10n.strikeRateValue(pct(strike)), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                  ]),
                ),
              ),
            ),
            const SizedBox(height: 12),
            for (final pair in [
              [
                StatTile(value: Fmt.money(figures.salesTotal, money), label: l10n.kpiSales(figures.salesCount.toString()), icon: Icons.point_of_sale, color: const Color(0xFF0F766E)),
                StatTile(value: Fmt.money(collected, money), label: l10n.kpiCollections, icon: Icons.payments_outlined, color: const Color(0xFF2563EB)),
              ],
              [
                StatTile(value: pct(strike), label: l10n.kpiStrikeRate, icon: Icons.track_changes, color: const Color(0xFF7C3AED)),
                StatTile(value: Fmt.qty(figures.linesPerCall), label: l10n.kpiLinesPerCall, icon: Icons.format_list_numbered, color: const Color(0xFFD97706)),
              ],
              [
                StatTile(value: Fmt.money(figures.money.credit, money), label: l10n.kpiCreditGiven, icon: Icons.account_balance_wallet_outlined, color: const Color(0xFFDC2626)),
                StatTile(value: Fmt.money(stockValue, money), label: l10n.kpiVanStockValue, icon: Icons.inventory_2_outlined, color: StatusColors.ok, onTap: () => context.go('/stock')),
              ],
            ]) ...[
              IntrinsicHeight(
                child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Expanded(child: pair[0]),
                  const SizedBox(width: 12),
                  Expanded(child: pair[1]),
                ]),
              ),
              const SizedBox(height: 12),
            ],
            if (figures.returnsCount > 0 || figures.bookingsCount > 0)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(children: [
                    if (figures.returnsCount > 0) InfoRow(l10n.kpiReturns(figures.returnsCount.toString()), Fmt.money(figures.returnsTotal, money), icon: Icons.assignment_return_outlined),
                    if (figures.bookingsCount > 0) InfoRow(l10n.kpiBookings(figures.bookingsCount.toString()), Fmt.money(figures.bookingsTotal, money), icon: Icons.event_note_outlined),
                  ]),
                ),
              ),
            const SizedBox(height: 16),
            BigButton(
              label: lock?.locked == true ? l10n.viewSettlement : l10n.endOfDay,
              icon: Icons.nightlight_round,
              outlined: true,
              onPressed: () => context.push('/settlement'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DayCard extends ConsumerWidget {
  const _DayCard({required this.dayOpen, required this.lock, required this.vanName});

  final bool dayOpen;
  final dynamic lock;
  final String vanName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locked = lock?.locked == true;
    final rejected = lock?.isRejected == true;
    final (IconData icon, String title, String message, Color color) = locked
        ? (Icons.lock_outline, l10n.dayClosed, l10n.dayClosedMessage, StatusColors.closed)
        : dayOpen
            ? (Icons.wb_sunny_outlined, l10n.dayOpen, l10n.dayOpenMessage, StatusColors.ok)
            : (Icons.wb_twilight, l10n.dayNotStarted, l10n.dayNotStartedMessage, StatusColors.toVisit);
    return Card(
      color: color.withValues(alpha: 0.10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            CircleAvatar(backgroundColor: color.withValues(alpha: 0.2), child: Icon(icon, color: color)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                if (vanName.isNotEmpty) Text(vanName, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              ]),
            ),
            if (locked) StatusPill(label: lock?.serverState == 'approved' ? l10n.settlementApproved : l10n.settlementSubmitted, color: color),
          ]),
          const SizedBox(height: 8),
          Text(rejected ? l10n.settlementRejectedMessage : message, style: theme.textTheme.bodyMedium),
          if (!locked && !dayOpen) ...[
            const SizedBox(height: 12),
            FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              onPressed: () async {
                final key = KvKeys.dayOpened(ref.read(todayProvider).value ?? '');
                await ref.read(keyValueStoreProvider).set(key, DateTime.now().toUtc().toIso8601String());
              },
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l10n.startDay),
            ),
          ],
        ]),
      ),
    );
  }
}
