import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/service_providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/json_utils.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/product_image.dart';
import '../../../core/widgets/section_card.dart';
import '../../../core/widgets/snack.dart';
import '../../../core/widgets/state_views.dart';
import '../../ledger/models/exceptions.dart';
import '../../session/providers/session_provider.dart';
import '../data/settlement_service.dart';
import '../domain/settlement_math.dart';

final settlementPlanProvider = StreamProvider.autoDispose<SettlementPlan>((ref) => ref.watch(settlementServiceProvider).watchPlan());
final _serverSettlementProvider = StreamProvider.autoDispose<Map<String, dynamic>>((ref) => ref.watch(masterRepositoryProvider).watchServerSettlement());

/// Default note and coin values of the denomination counter (the currency decides which ones are used in practice).
const denominationValues = ['1000', '500', '200', '100', '50', '20', '10', '5', '1', '0.5', '0.25'];

/// End-of-day reconciliation: (1) summary of the day, (2) physical stock count, (3) cash handover, (4) signature and
/// submit. After submitting the day is locked (read-only) until the server decides.
class SettlementScreen extends ConsumerStatefulWidget {
  const SettlementScreen({super.key});

  @override
  ConsumerState<SettlementScreen> createState() => _SettlementScreenState();
}

class _SettlementScreenState extends ConsumerState<SettlementScreen> {
  int _step = 0;
  final _declared = TextEditingController();
  final Map<String, int> _denominations = {};
  final _note = TextEditingController();
  String? _signature;
  bool _busy = false;
  bool _declaredTouched = false;

  @override
  void dispose() {
    _declared.dispose();
    _note.dispose();
    super.dispose();
  }

  double get _declaredValue => double.tryParse(_declared.text.trim().replaceAll(',', '.')) ?? 0;

  Future<void> _submit(SettlementPlan plan) async {
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        icon: const Icon(Icons.lock_outline, size: 34),
        title: Text(l10n.submitSettlementTitle),
        content: Text(l10n.submitSettlementConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.submit)),
        ],
      ),
    );
    if (ok != true) return;
    setState(() => _busy = true);
    try {
      await ref.read(settlementServiceProvider).submit(
            handoverAmount: _declaredValue,
            denominations: _denominations,
            note: _note.text.trim(),
            signaturePath: _signature,
          );
      ref.read(syncControllerProvider).syncNow(force: true);
      if (mounted) setState(() => _busy = false);
    } on ValidationException catch (e) {
      _fail(e.code == 'count_incomplete' ? l10n.countIncomplete : l10n.somethingWentWrong);
    } on DayClosedException {
      _fail(l10n.dayClosedReadOnly);
    } catch (_) {
      _fail(l10n.somethingWentWrong);
    }
  }

  void _fail(String m) {
    if (!mounted) return;
    setState(() => _busy = false);
    showSnack(context, m, error: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final async = ref.watch(settlementPlanProvider);
    return async.when(
      loading: () => Scaffold(appBar: AppBar(title: Text(l10n.endOfDay)), body: const LoadingView()),
      error: (e, _) => Scaffold(appBar: AppBar(title: Text(l10n.endOfDay)), body: ErrorView(message: '$e')),
      data: (plan) {
        if (plan.lock.locked) return _StatusView(plan: plan);
        final config = ref.watch(configProvider);
        final money = config.currency;
        final cfg = config.settlement;
        if (!_declaredTouched && _declared.text.isEmpty) _declared.text = _fmt(plan.money.expectedCash);
        final variance = SettlementMath.cashVariance(expected: plan.money.expectedCash, declared: _declaredValue, decimals: money.decimals);
        final cashOk = SettlementMath.cashWithinTolerance(variance, cfg.cashTolerance);
        final steps = [l10n.stepSummary, l10n.stepCount, l10n.stepCash, l10n.stepSign];
        final canNext = switch (_step) {
          1 => !cfg.requireCount || plan.allCounted,
          _ => true,
        };
        return Scaffold(
          appBar: AppBar(title: Text(l10n.endOfDay, style: const TextStyle(fontWeight: FontWeight.w800))),
          body: Column(children: [
            _Stepper(current: _step, labels: steps),
            if (plan.lock.isRejected)
              Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 8), child: NoticeBanner(kind: NoticeKind.warning, icon: Icons.replay, message: l10n.settlementRejectedMessage)),
            Expanded(
              child: switch (_step) {
                0 => _SummaryStep(plan: plan),
                1 => _CountStep(plan: plan),
                2 => _CashStep(
                    plan: plan,
                    declared: _declared,
                    denominations: _denominations,
                    variance: variance,
                    withinTolerance: cashOk,
                    onChanged: () => setState(() => _declaredTouched = true),
                    onDenominations: (total) => setState(() {
                      _declared.text = _fmt(total);
                      _declaredTouched = true;
                    }),
                  ),
                _ => _SignStep(plan: plan, variance: variance, cashOk: cashOk, note: _note, signature: _signature, onSign: (p) => setState(() => _signature = p)),
              },
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Row(children: [
                  if (_step > 0) ...[
                    Expanded(flex: 2, child: BigButton(label: l10n.back, icon: Icons.arrow_back, outlined: true, height: 58, onPressed: () => setState(() => _step--))),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    flex: 3,
                    child: _step < 3
                        ? BigButton(label: l10n.next, icon: Icons.arrow_forward, height: 58, onPressed: canNext ? () => setState(() => _step++) : null)
                        : BigButton(
                            label: l10n.submitSettlement,
                            icon: Icons.lock_outline,
                            height: 58,
                            busy: _busy,
                            onPressed: (cfg.requireCount && !plan.allCounted) ? null : () => _submit(plan),
                          ),
                  ),
                ]),
              ),
            ),
          ]),
        );
      },
    );
  }

  String _fmt(double v) => v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(2);
}

class _Stepper extends StatelessWidget {
  const _Stepper({required this.current, required this.labels});
  final int current;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Row(children: [
        for (var i = 0; i < labels.length; i++) ...[
          Expanded(
            child: Column(children: [
              Container(
                height: 6,
                decoration: BoxDecoration(color: i <= current ? theme.colorScheme.primary : theme.colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(3)),
              ),
              const SizedBox(height: 6),
              Text(labels[i], maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.labelSmall?.copyWith(fontWeight: i == current ? FontWeight.w900 : FontWeight.w500, color: i == current ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant)),
            ]),
          ),
          if (i < labels.length - 1) const SizedBox(width: 6),
        ],
      ]),
    );
  }
}

class _SummaryStep extends ConsumerWidget {
  const _SummaryStep({required this.plan});
  final SettlementPlan plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final money = ref.watch(configProvider).currency;
    final d = plan.day;
    final m = plan.money;
    return ListView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 24), children: [
      SectionCard(
        title: l10n.summarySales,
        icon: Icons.point_of_sale,
        child: Column(children: [
          InfoRow(l10n.kpiSales(d.salesCount.toString()), Fmt.money(d.salesTotal, money), bold: true),
          if (d.bookingsCount > 0) InfoRow(l10n.kpiBookings(d.bookingsCount.toString()), Fmt.money(d.bookingsTotal, money)),
          InfoRow(l10n.kpiReturns(d.returnsCount.toString()), Fmt.money(d.returnsTotal, money)),
          InfoRow(l10n.summaryVisits, l10n.visitsOf(d.visitsEnded.toString(), d.visitsStarted.toString())),
        ]),
      ),
      const SizedBox(height: 12),
      SectionCard(
        title: l10n.summaryCollected,
        icon: Icons.payments_outlined,
        child: Column(children: [
          InfoRow(l10n.modeCash, Fmt.money(m.cash, money), bold: true),
          InfoRow(l10n.modeDigital, Fmt.money(m.digital, money)),
          InfoRow(l10n.modePdc, Fmt.money(m.pdc, money), icon: Icons.event_available_outlined),
          if (m.cashRefunds > 0) InfoRow(l10n.cashRefunds, Fmt.money(-m.cashRefunds, money), color: theme.colorScheme.error),
          const Divider(height: 18),
          InfoRow(l10n.creditGiven, Fmt.money(m.credit, money)),
        ]),
      ),
      const SizedBox(height: 12),
      Card(
        color: theme.colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Expanded(child: Text(l10n.expectedCash, style: theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onPrimaryContainer, fontWeight: FontWeight.w700))),
            Text(Fmt.money(m.expectedCash, money), style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900, color: theme.colorScheme.onPrimaryContainer)),
          ]),
        ),
      ),
      const SizedBox(height: 6),
      Text(l10n.pdcNotCashHint, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      if (d.unsyncedDocuments > 0) Padding(padding: const EdgeInsets.only(top: 12), child: NoticeBanner(icon: Icons.cloud_upload_outlined, message: l10n.settlementUnsynced(d.unsyncedDocuments.toString()))),
    ]);
  }
}

class _CountStep extends ConsumerWidget {
  const _CountStep({required this.plan});
  final SettlementPlan plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final money = ref.watch(configProvider).currency;
    final service = ref.read(settlementServiceProvider);
    final summary = plan.variance;
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: Row(children: [
          Expanded(child: Text(l10n.countProgress(plan.countedLines.toString(), plan.entries.length.toString()), style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800))),
          TextButton.icon(onPressed: () => service.fillExpected(plan.entries), icon: const Icon(Icons.done_all), label: Text(l10n.fillExpected)),
          IconButton(
            tooltip: l10n.scan,
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: () async {
              final code = await context.push<String>('/scanner');
              if (code == null) return;
              final hit = await ref.read(masterRepositoryProvider).lookupBarcode(code);
              if (hit == null || !context.mounted) {
                if (context.mounted) showSnack(context, l10n.unknownBarcode(code), error: true);
                return;
              }
              final entry = plan.entries.where((e) => e.product.id == hit.product.id).firstOrNull;
              final add = (hit.uom ?? hit.product.baseUom).factor;
              await service.setCount(hit.product.id, (entry?.countedBase ?? 0) + add);
              if (context.mounted) showSnack(context, l10n.countScanned(hit.product.name));
            },
          ),
        ]),
      ),
      Expanded(
        child: plan.entries.isEmpty
            ? EmptyState(icon: Icons.inventory_2_outlined, title: l10n.countNothingTitle, message: l10n.countNothingMessage)
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                itemCount: plan.entries.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, i) => _CountRow(key: ValueKey(plan.entries[i].product.id), entry: plan.entries[i], onChanged: (v) => service.setCount(plan.entries[i].product.id, v)),
              ),
      ),
      if (plan.countedLines > 0)
        Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          child: Row(children: [
            Expanded(child: Text(l10n.stockVarianceShort(Fmt.money(summary.shortValue, money)), style: TextStyle(color: summary.shortValue > 0 ? theme.colorScheme.error : null, fontWeight: FontWeight.w700))),
            Expanded(child: Text(l10n.stockVarianceOver(Fmt.money(summary.overValue, money)), textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.w700))),
          ]),
        ),
    ]);
  }
}

class _CountRow extends ConsumerStatefulWidget {
  const _CountRow({super.key, required this.entry, required this.onChanged});
  final CountEntry entry;
  final ValueChanged<double?> onChanged;

  @override
  ConsumerState<_CountRow> createState() => _CountRowState();
}

class _CountRowState extends ConsumerState<_CountRow> {
  late final TextEditingController _c = TextEditingController(text: _text(widget.entry.countedBase));

  String _text(double? v) => v == null ? '' : (v == v.roundToDouble() ? v.round().toString() : v.toString());

  @override
  void didUpdateWidget(covariant _CountRow old) {
    super.didUpdateWidget(old);
    final parsed = double.tryParse(_c.text.replaceAll(',', '.'));
    if (widget.entry.countedBase != parsed && !(widget.entry.countedBase == null && _c.text.isEmpty)) {
      _c.text = _text(widget.entry.countedBase);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final money = ref.watch(configProvider).currency;
    final e = widget.entry;
    final diff = e.countedBase == null ? null : e.countedBase! - e.expectedBase;
    final color = diff == null ? null : (diff.abs() < 1e-9 ? StatusColors.ok : (diff < 0 ? theme.colorScheme.error : StatusColors.low));
    return Card(
      shape: diff != null && diff.abs() > 1e-9 ? RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: color!, width: 1.2)) : null,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(children: [
          ProductImage(url: e.product.imageUrl, name: e.product.name, size: 44),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(e.product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
              Text(l10n.expectedQty('${Fmt.qty(e.expectedBase)} ${e.product.baseUom.name}'), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              if (diff != null && diff.abs() > 1e-9)
                Text('${diff > 0 ? '+' : ''}${Fmt.qty(diff)} · ${Fmt.money(diff * e.unitValue, money)}', style: theme.textTheme.bodySmall?.copyWith(color: color, fontWeight: FontWeight.w800)),
            ]),
          ),
          SizedBox(
            width: 96,
            child: TextField(
              controller: _c,
              textAlign: TextAlign.center,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
              onChanged: (t) => widget.onChanged(t.trim().isEmpty ? null : double.tryParse(t.replaceAll(',', '.'))),
              decoration: InputDecoration(hintText: '—', contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12)),
            ),
          ),
        ]),
      ),
    );
  }
}

class _CashStep extends ConsumerWidget {
  const _CashStep({
    required this.plan,
    required this.declared,
    required this.denominations,
    required this.variance,
    required this.withinTolerance,
    required this.onChanged,
    required this.onDenominations,
  });

  final SettlementPlan plan;
  final TextEditingController declared;
  final Map<String, int> denominations;
  final double variance;
  final bool withinTolerance;
  final VoidCallback onChanged;
  final ValueChanged<double> onDenominations;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final money = ref.watch(configProvider).currency;
    final m = plan.money;
    final varColor = variance.abs() < 0.005 ? StatusColors.ok : (withinTolerance ? StatusColors.low : theme.colorScheme.error);
    return ListView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 24), children: [
      Card(
        color: theme.colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(children: [
            Text(l10n.expectedCash, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onPrimaryContainer)),
            Text(Fmt.money(m.expectedCash, money), style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900, color: theme.colorScheme.onPrimaryContainer)),
            Text(l10n.expectedCashBreakdown(Fmt.money(m.cash, money), Fmt.money(m.cashRefunds, money)), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onPrimaryContainer)),
          ]),
        ),
      ),
      const SizedBox(height: 14),
      TextField(
        controller: declared,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        onChanged: (_) => onChanged(),
        style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
        decoration: InputDecoration(labelText: l10n.cashHandedOver, suffixText: money.symbol),
      ),
      const SizedBox(height: 12),
      Card(
        color: varColor.withValues(alpha: 0.12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(children: [
            Icon(variance.abs() < 0.005 ? Icons.check_circle : Icons.warning_amber_rounded, color: varColor),
            const SizedBox(width: 10),
            Expanded(child: Text(variance.abs() < 0.005 ? l10n.cashVarianceNone : (variance < 0 ? l10n.cashVarianceShort : l10n.cashVarianceOver), style: TextStyle(fontWeight: FontWeight.w700, color: varColor))),
            Text(Fmt.signedMoney(variance, money), style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900, color: varColor)),
          ]),
        ),
      ),
      const SizedBox(height: 14),
      SectionCard(
        title: l10n.denominationCounter,
        icon: Icons.calculate_outlined,
        child: Column(children: [
          for (final d in denominationValues)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(children: [
                SizedBox(width: 80, child: Text(d, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800))),
                const Spacer(),
                IconButton(onPressed: (denominations[d] ?? 0) > 0 ? () => _step(d, -1) : null, icon: const Icon(Icons.remove_circle_outline)),
                SizedBox(width: 36, child: Text('${denominations[d] ?? 0}', textAlign: TextAlign.center, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900))),
                IconButton(onPressed: () => _step(d, 1), icon: const Icon(Icons.add_circle_outline)),
                SizedBox(width: 84, child: Text(Fmt.money((double.parse(d)) * (denominations[d] ?? 0), money), textAlign: TextAlign.end, style: theme.textTheme.bodySmall)),
              ]),
            ),
        ]),
      ),
    ]);
  }

  void _step(String key, int delta) {
    final next = (denominations[key] ?? 0) + delta;
    if (next <= 0) {
      denominations.remove(key);
    } else {
      denominations[key] = next;
    }
    onDenominations(SettlementMath.denominationsTotal(denominations));
  }
}

class _SignStep extends ConsumerWidget {
  const _SignStep({required this.plan, required this.variance, required this.cashOk, required this.note, required this.signature, required this.onSign});

  final SettlementPlan plan;
  final double variance;
  final bool cashOk;
  final TextEditingController note;
  final String? signature;
  final ValueChanged<String> onSign;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final config = ref.watch(configProvider);
    final money = config.currency;
    final sv = plan.variance;
    return ListView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 24), children: [
      SectionCard(
        title: l10n.settlementReview,
        icon: Icons.fact_check_outlined,
        child: Column(children: [
          InfoRow(l10n.expectedCash, Fmt.money(plan.money.expectedCash, money)),
          InfoRow(l10n.cashVariance, Fmt.signedMoney(variance, money), bold: true, color: variance.abs() < 0.005 ? null : (cashOk ? StatusColors.low : theme.colorScheme.error)),
          const Divider(height: 18),
          InfoRow(l10n.stockLinesCounted, '${plan.countedLines}/${plan.entries.length}'),
          InfoRow(l10n.stockVarianceNet, Fmt.signedMoney(sv.netValue, money), bold: true, color: sv.netValue < 0 ? theme.colorScheme.error : null),
          for (final line in sv.lines.take(4)) InfoRow(line.name, '${line.diffBase > 0 ? '+' : ''}${Fmt.qty(line.diffBase)}', color: line.isShort ? theme.colorScheme.error : null),
        ]),
      ),
      if (config.settlement.enforceEmptyVan) ...[
        const SizedBox(height: 12),
        NoticeBanner(icon: Icons.warehouse_outlined, message: l10n.enforceEmptyVanInfo),
      ],
      const SizedBox(height: 12),
      TextField(controller: note, maxLines: 2, textCapitalization: TextCapitalization.sentences, decoration: InputDecoration(labelText: l10n.noteOptional)),
      const SizedBox(height: 12),
      Card(
        child: ListTile(
          leading: Icon(signature == null ? Icons.draw_outlined : Icons.check_circle, color: signature == null ? theme.colorScheme.primary : StatusColors.ok),
          title: Text(signature == null ? l10n.signToSubmit : l10n.signatureSaved),
          trailing: FilledButton.tonal(
            onPressed: () async {
              final path = await context.push<String>('/signature');
              if (path != null) onSign(path);
            },
            child: Text(signature == null ? l10n.sign : l10n.redo),
          ),
        ),
      ),
      const SizedBox(height: 8),
      Text(l10n.settlementLockHint, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
    ]);
  }
}

/// After submitting: what was sent and what the supervisor decided.
class _StatusView extends ConsumerWidget {
  const _StatusView({required this.plan});
  final SettlementPlan plan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final config = ref.watch(configProvider);
    final money = config.currency;
    final server = ref.watch(_serverSettlementProvider).value ?? const <String, dynamic>{};
    final local = ref.watch(_latestLocalProvider).value;
    final serverToday = asString(server['date']) == plan.date;
    final state = serverToday ? asString(server['state'], 'submitted') : 'submitted';
    final waiting = local != null && local.status == 'pending';
    final (IconData icon, Color color, String title, String message) = waiting
        ? (Icons.cloud_upload_outlined, theme.colorScheme.tertiary, l10n.settlementWaitingSync, l10n.settlementWaitingSyncMessage)
        : switch (state) {
            'approved' => (Icons.verified_outlined, StatusColors.ok, l10n.settlementApproved, l10n.settlementApprovedMessage),
            _ => (Icons.hourglass_top, const Color(0xFFD97706), l10n.settlementSubmitted, l10n.settlementSubmittedMessage),
          };
    final expected = serverToday ? asDouble(server['expected_cash']) : (local?.expectedCash ?? 0);
    final varianceCash = serverToday ? asDouble(server['variance_cash']) : (local?.cashVariance ?? 0);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.endOfDay, style: const TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Center(child: CircleAvatar(radius: 44, backgroundColor: color.withValues(alpha: 0.15), child: Icon(icon, size: 44, color: color))),
        const SizedBox(height: 16),
        Text(title, textAlign: TextAlign.center, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        Text(message, textAlign: TextAlign.center, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(children: [
              if (asString(server['name']).isNotEmpty && serverToday) InfoRow(l10n.settlementNumber, asString(server['name'])),
              InfoRow(l10n.expectedCash, Fmt.money(expected, money)),
              if (local != null) InfoRow(l10n.cashHandedOver, Fmt.money(local.handoverAmount, money)),
              InfoRow(l10n.cashVariance, Fmt.signedMoney(varianceCash, money), bold: true, color: varianceCash.abs() < 0.005 ? null : theme.colorScheme.error),
              if (local != null) InfoRow(l10n.stockVarianceNet, Fmt.signedMoney(local.stockVarianceValue, money)),
              if (asString(server['note']).isNotEmpty && serverToday) InfoRow(l10n.supervisorNote, asString(server['note'])),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        NoticeBanner(icon: Icons.lock_outline, message: l10n.dayClosedReadOnly),
        if (config.settlement.enforceEmptyVan) ...[const SizedBox(height: 12), NoticeBanner(icon: Icons.warehouse_outlined, message: l10n.enforceEmptyVanInfo)],
      ]),
    );
  }
}

final _latestLocalProvider = StreamProvider.autoDispose((ref) => ref.watch(settlementServiceProvider).watchLatest());
