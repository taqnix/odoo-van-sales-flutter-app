import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/providers.dart';
import '../../../core/service_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/launchers.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/section_card.dart';
import '../../../core/widgets/snack.dart';
import '../../../core/widgets/state_views.dart';
import '../../../core/theme/app_theme.dart';
import '../../ledger/models/documents.dart';
import '../../master/models/partner.dart';
import '../../payments/domain/credit_policy.dart';
import '../../route/providers/route_providers.dart';
import '../../route/widgets/status_ui.dart';
import '../../session/providers/session_provider.dart';
import '../../visits/data/visit_service.dart';
import '../../visits/widgets/end_visit_sheet.dart';

final partnerHistoryProvider = StreamProvider.family<List<HistoryItem>, int>((ref, id) => ref.watch(ledgerRepositoryProvider).watchPartnerHistory(id));

/// A customer: credit position, open invoices, last documents and the actions of a visit (sale, booking, return,
/// collection). The actions need an open visit at this outlet (that is what the geo-verification protects).
class OutletScreen extends ConsumerWidget {
  const OutletScreen({super.key, required this.partnerId});

  final int partnerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final async = ref.watch(partnerProvider(partnerId));
    return async.when(
      loading: () => Scaffold(appBar: AppBar(), body: const LoadingView()),
      error: (e, _) => Scaffold(appBar: AppBar(), body: ErrorView(message: '$e')),
      data: (partner) {
        if (partner == null) return Scaffold(appBar: AppBar(), body: EmptyState(icon: Icons.search_off, title: l10n.customerNotFound));
        return _Body(partner: partner, theme: theme);
      },
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.partner, required this.theme});

  final Partner partner;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final config = ref.watch(configProvider);
    final locale = ref.watch(localeProvider).languageCode;
    final money = config.currency;
    final effects = ref.watch(partnerEffectsProvider(partner.id)).value ?? const LedgerEffects();
    final open = ref.watch(openVisitProvider).value;
    final lock = ref.watch(dayLockProvider).value;
    final history = ref.watch(partnerHistoryProvider(partner.id)).value ?? const <HistoryItem>[];
    final visits = ref.watch(visitsTodayProvider).value ?? const [];
    final plan = ref.watch(planProvider).value ?? const [];
    final entry = plan.where((e) => e.partner.id == partner.id).firstOrNull;
    final status = VisitService.statusOf(partnerId: partner.id, visitsToday: visits, serverDone: entry?.serverDone ?? false);
    final visiting = open != null && open.partnerId == partner.id;
    final otherOpen = open != null && open.partnerId != partner.id;
    final locked = lock?.locked == true;
    final canAct = visiting && !locked;
    final balance = partner.credit.balance + effects.balanceDelta;
    final pdc = partner.credit.pdcPending + effects.pdcDelta;
    final exposure = partner.credit.exposure + effects.balanceDelta;
    final limit = partner.credit.limit;
    final features = config.features;
    final creditMode = CreditMode.parse(partner.credit.mode);
    final today = DateTime.now();
    final overdueDays = partner.openInvoices.fold<int>(0, (m, i) => i.overdueDays(today) > m ? i.overdueDays(today) : m);

    void go(String path) => context.push(path);

    return Scaffold(
      appBar: AppBar(
        title: Text(partner.name, style: const TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          if (partner.phone.isNotEmpty) IconButton(tooltip: l10n.call, icon: const Icon(Icons.call_outlined), onPressed: () => Launchers.call(partner.phone)),
          if (partner.hasLocation) IconButton(tooltip: l10n.navigate, icon: const Icon(Icons.navigation_outlined), onPressed: () => Launchers.googleMaps(partner.latitude!, partner.longitude!)),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
        children: [
          // Header.
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(partner.ref.isEmpty ? partner.name : '${partner.ref} · ${partner.name}', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
                  StatusPill(label: status.label(l10n), color: status.color, icon: status.icon),
                ]),
                if (partner.address.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 6), child: Row(children: [Icon(Icons.place_outlined, size: 18, color: theme.colorScheme.onSurfaceVariant), const SizedBox(width: 6), Expanded(child: Text(partner.address))])),
                if (partner.phone.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 4), child: Row(children: [Icon(Icons.phone_outlined, size: 18, color: theme.colorScheme.onSurfaceVariant), const SizedBox(width: 6), Text(partner.phone)])),
                if (partner.vat.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 4), child: Row(children: [Icon(Icons.badge_outlined, size: 18, color: theme.colorScheme.onSurfaceVariant), const SizedBox(width: 6), Text('${config.company.vatLabel}: ${partner.vat}')])),
                if (partner.isLocal) Padding(padding: const EdgeInsets.only(top: 10), child: StatusPill(label: l10n.newCustomerPending, color: theme.colorScheme.tertiary, icon: Icons.cloud_upload_outlined)),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          if (partner.blocked)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: NoticeBanner(kind: NoticeKind.error, icon: Icons.block, title: l10n.customerBlocked, message: partner.blockedReason.isEmpty ? l10n.customerBlockedMessage : partner.blockedReason),
            ),
          if (locked) Padding(padding: const EdgeInsets.only(bottom: 12), child: NoticeBanner(kind: NoticeKind.info, icon: Icons.lock_outline, message: l10n.dayClosedReadOnly)),
          if (otherOpen) Padding(padding: const EdgeInsets.only(bottom: 12), child: NoticeBanner(kind: NoticeKind.warning, icon: Icons.directions_walk, message: l10n.visitAlreadyOpenMessage(open.partnerName))),
          // Credit.
          SectionCard(
            title: l10n.creditPosition,
            icon: Icons.account_balance_wallet_outlined,
            action: StatusPill(
              label: switch (creditMode) { CreditMode.none => l10n.creditCashOnly, CreditMode.soft => l10n.creditSoft, CreditMode.hard => l10n.creditHard },
              color: switch (creditMode) { CreditMode.none => theme.colorScheme.error, CreditMode.soft => const Color(0xFFD97706), CreditMode.hard => theme.colorScheme.primary },
            ),
            child: Column(children: [
              Row(children: [
                Expanded(child: _Figure(label: l10n.balance, value: Fmt.money(balance, money), color: balance > 0.005 ? null : StatusColors.ok)),
                Expanded(child: _Figure(label: l10n.overdue, value: Fmt.money(partner.credit.overdue, money), color: partner.credit.overdue > 0 ? theme.colorScheme.error : null)),
                Expanded(child: _Figure(label: l10n.pdcPending, value: Fmt.money(pdc, money))),
              ]),
              if (limit > 0) ...[
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: (exposure / limit).clamp(0, 1).toDouble(),
                    minHeight: 10,
                    color: exposure > limit ? theme.colorScheme.error : (exposure > limit * 0.8 ? const Color(0xFFD97706) : StatusColors.ok),
                    backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  ),
                ),
                const SizedBox(height: 6),
                Text(l10n.creditUsage(Fmt.money(exposure, money), Fmt.money(limit, money)), style: theme.textTheme.bodySmall),
              ],
              if (overdueDays > 0 && config.credit.blockWhenOverdueDays > 0)
                Padding(padding: const EdgeInsets.only(top: 8), child: Text(l10n.overdueDaysRule(overdueDays.toString(), config.credit.blockWhenOverdueDays.toString()), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error))),
            ]),
          ),
          const SizedBox(height: 12),
          // Visit actions.
          if (!visiting && !otherOpen && !locked)
            BigButton(
              label: entry == null ? l10n.startUnplannedVisit : l10n.startVisit,
              icon: Icons.play_arrow_rounded,
              onPressed: () async {
                await context.push<bool>('/outlet/${partner.id}/visit');
              },
            ),
          if (visiting) ...[
            Row(children: [
              Expanded(child: _ActionTile(icon: Icons.point_of_sale, label: l10n.newSale, enabled: canAct, onTap: () => go('/outlet/${partner.id}/catalog/sale'))),
              const SizedBox(width: 10),
              Expanded(child: _ActionTile(icon: Icons.payments_outlined, label: l10n.collectPayment, enabled: canAct, onTap: () => go('/outlet/${partner.id}/collect'))),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: _ActionTile(icon: Icons.assignment_return_outlined, label: l10n.newReturn, enabled: canAct && features.allowReturns, onTap: () => go('/outlet/${partner.id}/catalog/return'))),
              const SizedBox(width: 10),
              Expanded(child: _ActionTile(icon: Icons.event_note_outlined, label: l10n.newBooking, enabled: canAct && features.allowBooking, onTap: () => go('/outlet/${partner.id}/catalog/booking'))),
            ]),
            const SizedBox(height: 10),
            BigButton(
              label: l10n.endVisit,
              icon: Icons.stop_circle_outlined,
              outlined: true,
              onPressed: () async {
                final ended = await showEndVisitSheet(context, visit: open);
                if (ended == true && context.mounted) showSnack(context, l10n.visitEnded);
              },
            ),
          ],
          const SizedBox(height: 16),
          // Open invoices.
          SectionCard(
            title: l10n.openInvoices,
            icon: Icons.request_quote_outlined,
            child: partner.openInvoices.isEmpty
                ? Text(l10n.noOpenInvoices, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant))
                : Column(children: [
                    for (final i in partner.openInvoices)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(children: [
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(i.name, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
                              if (i.due != null) Text(l10n.dueOn(Fmt.shortDate(i.due!, locale)), style: theme.textTheme.bodySmall?.copyWith(color: i.overdueDays(today) > 0 ? theme.colorScheme.error : theme.colorScheme.onSurfaceVariant)),
                            ]),
                          ),
                          if (i.overdueDays(today) > 0) Padding(padding: const EdgeInsets.symmetric(horizontal: 8), child: StatusPill(label: l10n.daysOverdue(i.overdueDays(today).toString()), color: theme.colorScheme.error)),
                          Text(Fmt.money(i.residual, money), style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800)),
                        ]),
                      ),
                  ]),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: l10n.lastDocuments,
            icon: Icons.receipt_long_outlined,
            child: history.isEmpty
                ? Text(l10n.noDocumentsYet, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant))
                : Column(children: [
                    for (final h in history.take(6))
                      InkWell(
                        onTap: () => context.push('/receipt/${h.kind.name}/${h.uuid}'),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(children: [
                            Icon(_kindIcon(h.kind), size: 20, color: theme.colorScheme.primary),
                            const SizedBox(width: 10),
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(h.receiptNo, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
                              Text(Fmt.dateTime(h.createdAt, locale), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                            ])),
                            Text(Fmt.money(h.kind == DocKind.returnNote ? -h.total : h.total, money), style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800)),
                            const SizedBox(width: 6),
                            Icon(h.isSynced ? Icons.cloud_done_outlined : Icons.cloud_upload_outlined, size: 16, color: h.isSynced ? StatusColors.ok : theme.colorScheme.tertiary),
                          ]),
                        ),
                      ),
                  ]),
          ),
        ],
      ),
    );
  }

  static IconData _kindIcon(DocKind k) => switch (k) {
        DocKind.sale => Icons.point_of_sale,
        DocKind.booking => Icons.event_note_outlined,
        DocKind.returnNote => Icons.assignment_return_outlined,
        DocKind.collection => Icons.payments_outlined,
      };
}

class _Figure extends StatelessWidget {
  const _Figure({required this.label, required this.value, this.color});
  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(children: [
      FittedBox(fit: BoxFit.scaleDown, child: Text(value, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: color))),
      const SizedBox(height: 2),
      Text(label, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant), textAlign: TextAlign.center),
    ]);
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.icon, required this.label, required this.enabled, required this.onTap});
  final IconData icon;
  final String label;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Card(
        color: scheme.primaryContainer,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: SizedBox(
            height: 96,
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(icon, size: 30, color: scheme.onPrimaryContainer),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(label, textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: scheme.onPrimaryContainer, fontWeight: FontWeight.w800, fontSize: 15)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
