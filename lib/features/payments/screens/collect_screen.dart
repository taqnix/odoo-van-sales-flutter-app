import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/providers.dart';
import '../../../core/service_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/snack.dart';
import '../../../core/widgets/state_views.dart';
import '../../ledger/models/exceptions.dart';
import '../../route/providers/route_providers.dart';
import '../../session/models/remote_config.dart';
import '../../session/providers/session_provider.dart';
import '../data/collection_service.dart';
import '../domain/allocation.dart';
import '../widgets/pdc_sheet.dart';

/// Collects a payment against the customer's open invoices: cash, digital (reference) or a post-dated check (number,
/// bank, date, photo); allocated oldest first or on the invoices the salesman ticks; partial payments allowed.
class CollectScreen extends ConsumerStatefulWidget {
  const CollectScreen({super.key, required this.partnerId});

  final int partnerId;

  @override
  ConsumerState<CollectScreen> createState() => _CollectScreenState();
}

class _CollectScreenState extends ConsumerState<CollectScreen> {
  final _amount = TextEditingController();
  final _reference = TextEditingController();
  PaymentMode? _mode;
  PdcDetails? _pdc;
  bool _choose = false;
  final Set<int> _picked = {};
  List<OpenInvoice> _invoices = const [];
  bool _loaded = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _amount.dispose();
    _reference.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final partner = await ref.read(masterRepositoryProvider).getPartner(widget.partnerId);
    if (partner == null) return;
    final invoices = await ref.read(collectionServiceProvider).openInvoices(partner);
    final modes = ref.read(configProvider).paymentModes.where((m) => !m.isCredit).toList();
    if (!mounted) return;
    setState(() {
      _invoices = invoices;
      _mode ??= modes.where((m) => m.isCash).firstOrNull ?? modes.firstOrNull;
      _loaded = true;
      final due = invoices.fold<double>(0, (a, i) => a + i.residual);
      if (_amount.text.isEmpty && due > 0) _amount.text = _fmt(due);
    });
  }

  String _fmt(double v) => v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(2);
  double get _value => double.tryParse(_amount.text.trim().replaceAll(',', '.')) ?? 0;

  /// Allocation of the typed amount: oldest first over all invoices, or over the ticked ones.
  AllocationResult _allocation() {
    final decimals = ref.read(configProvider).currency.decimals;
    final base = _choose ? _invoices.where((i) => _picked.contains(i.id)).toList() : _invoices;
    return PaymentAllocator.oldestFirst(invoices: base, amount: _value, decimals: decimals);
  }

  Future<void> _confirm() async {
    final l10n = context.l10n;
    final mode = _mode;
    final partner = ref.read(partnerProvider(widget.partnerId)).value;
    if (mode == null || partner == null) return;
    setState(() => _busy = true);
    final alloc = _allocation();
    final fix = ref.read(locationSourceProvider).lastFix;
    final open = ref.read(openVisitProvider).value;
    try {
      final row = await ref.read(collectionServiceProvider).create(CollectionRequest(
            partner: partner,
            visitUuid: open != null && open.partnerId == partner.id ? open.uuid : null,
            mode: mode,
            amount: _value,
            reference: _reference.text.trim(),
            checkNo: _pdc?.checkNo ?? '',
            bank: _pdc?.bank ?? '',
            checkDate: _pdc?.checkDate ?? '',
            photoPath: _pdc?.photoPath,
            chosen: _choose ? {for (final a in alloc.allocations) a.invoiceId: a.amount} : null,
            lat: fix?.lat,
            lng: fix?.lng,
          ));
      ref.read(syncControllerProvider).requestSoon();
      if (mounted) context.pushReplacement('/receipt/collection/${row.uuid}?new=1');
    } on ValidationException catch (e) {
      _fail(switch (e.code) { 'reference' => l10n.referenceRequired, 'pdc_details' => l10n.pdcCheckNumberRequired, 'photo' => l10n.pdcPhotoRequired, _ => l10n.somethingWentWrong });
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
    final theme = Theme.of(context);
    final config = ref.watch(configProvider);
    final money = config.currency;
    final locale = ref.watch(localeProvider).languageCode;
    final partner = ref.watch(partnerProvider(widget.partnerId)).value;
    final effects = ref.watch(partnerEffectsProvider(widget.partnerId)).value;
    final modes = config.paymentModes.where((m) => !m.isCredit).toList();
    final mode = _mode;
    final due = _invoices.fold<double>(0, (a, i) => a + i.residual);
    final alloc = _loaded ? _allocation() : const AllocationResult([], 0);
    final byId = {for (final i in _invoices) i.id: i};
    final needPdc = mode != null && mode.isPdc;
    final pdcOk = !needPdc || (_pdc != null && (!mode.requiresPhoto || _pdc!.photoPath != null));
    final refOk = mode == null || !mode.isDigital || !mode.requiresReference || _reference.text.trim().isNotEmpty;
    final canConfirm = !_busy && _loaded && mode != null && _value > 0 && pdcOk && refOk && (!_choose || _picked.isNotEmpty);

    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l10n.collectPayment, style: const TextStyle(fontWeight: FontWeight.w800)),
          if (partner != null) Text(partner.name, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ]),
      ),
      body: !_loaded
          ? const LoadingView()
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 140),
              children: [
                Card(
                  color: theme.colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(children: [
                      Expanded(child: Text(l10n.totalDue, style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onPrimaryContainer))),
                      Text(Fmt.money(due, money), style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900, color: theme.colorScheme.onPrimaryContainer)),
                    ]),
                  ),
                ),
                const SizedBox(height: 12),
                Text(l10n.paymentMode, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final m in modes)
                    ChoiceChip(
                      avatar: Icon(switch (m.type) { 'cash' => Icons.payments_outlined, 'digital' => Icons.qr_code_2, _ => Icons.event_available_outlined }, size: 18),
                      label: Text(m.name),
                      selected: mode?.id == m.id,
                      onSelected: (_) => setState(() {
                        _mode = m;
                        _pdc = null;
                      }),
                    ),
                ]),
                const SizedBox(height: 14),
                TextField(
                  controller: _amount,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  onChanged: (_) => setState(() {}),
                  style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
                  decoration: InputDecoration(labelText: l10n.amountReceived, suffixText: money.symbol, suffixIcon: IconButton(tooltip: l10n.payAll, icon: const Icon(Icons.keyboard_double_arrow_down), onPressed: () => setState(() => _amount.text = _fmt(_choose ? _invoices.where((i) => _picked.contains(i.id)).fold<double>(0, (a, i) => a + i.residual) : due)))),
                ),
                if (mode != null && mode.isDigital) ...[
                  const SizedBox(height: 12),
                  TextField(controller: _reference, onChanged: (_) => setState(() {}), decoration: InputDecoration(labelText: '${l10n.reference}${mode.requiresReference ? ' *' : ''}', prefixIcon: const Icon(Icons.tag))),
                ],
                if (needPdc) ...[
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      leading: Icon(_pdc == null ? Icons.event_available_outlined : Icons.check_circle, color: _pdc == null ? theme.colorScheme.error : const Color(0xFF16A34A)),
                      title: Text(_pdc == null ? l10n.pdcDetailsMissing : '${l10n.checkNumber} ${_pdc!.checkNo}'),
                      subtitle: _pdc == null ? null : Text('${_pdc!.bank.isEmpty ? '' : '${_pdc!.bank} · '}${_pdc!.checkDate}'),
                      trailing: FilledButton.tonal(
                        onPressed: () async {
                          final d = await showPdcSheet(context, initial: _pdc, photoRequired: mode.requiresPhoto);
                          if (d != null) setState(() => _pdc = d);
                        },
                        child: Text(_pdc == null ? l10n.pdcAddDetails : l10n.edit),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(l10n.pdcNotCashHint, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                ],
                const SizedBox(height: 16),
                Row(children: [
                  Expanded(child: Text(l10n.allocateTo, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800))),
                  SegmentedButton<bool>(
                    showSelectedIcon: false,
                    segments: [ButtonSegment(value: false, label: Text(l10n.oldestFirst)), ButtonSegment(value: true, label: Text(l10n.chooseInvoices))],
                    selected: {_choose},
                    onSelectionChanged: (s) => setState(() => _choose = s.first),
                  ),
                ]),
                const SizedBox(height: 8),
                if (_invoices.isEmpty)
                  Padding(padding: const EdgeInsets.all(12), child: NoticeBanner(icon: Icons.info_outline, message: l10n.noOpenInvoicesToCollect))
                else
                  for (final i in _invoices)
                    Card(
                      child: CheckboxListTile(
                        enabled: _choose,
                        value: _choose ? _picked.contains(i.id) : alloc.allocations.any((a) => a.invoiceId == i.id),
                        onChanged: (v) => setState(() => v == true ? _picked.add(i.id) : _picked.remove(i.id)),
                        title: Text(i.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: Text(i.due == null ? '' : l10n.dueOn(Fmt.shortDate(i.due!, locale))),
                        secondary: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
                          Text(Fmt.money(i.residual, money), style: const TextStyle(fontWeight: FontWeight.w800)),
                          if (alloc.allocations.any((a) => a.invoiceId == i.id))
                            Text('→ ${Fmt.money(alloc.allocations.firstWhere((a) => a.invoiceId == i.id).amount, money)}', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.w700, fontSize: 12)),
                        ]),
                      ),
                    ),
                if (_value > 0 && alloc.unallocated > 0.004)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: NoticeBanner(kind: NoticeKind.info, icon: Icons.savings_outlined, message: l10n.unallocatedCredit(Fmt.money(alloc.unallocated, money))),
                  ),
                if (_value > 0 && byId.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(l10n.balanceAfterPayment(Fmt.money((partner?.credit.balance ?? 0) + (effects?.balanceDelta ?? 0) - (mode != null && mode.isPdc ? 0 : roundHalfUp(_value, money.decimals)), money)), style: theme.textTheme.bodySmall),
                  ),
              ],
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: BigButton(label: '${l10n.recordPayment} · ${Fmt.money(_value, money)}', icon: Icons.check_circle_outline, busy: _busy, onPressed: canConfirm ? _confirm : null),
        ),
      ),
    );
  }
}
