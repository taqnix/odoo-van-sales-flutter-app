import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/service_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/snack.dart';
import '../../ledger/models/exceptions.dart';
import '../../master/models/partner.dart';
import '../../payments/domain/credit_policy.dart';
import '../../payments/widgets/pdc_sheet.dart';
import '../../route/providers/route_providers.dart';
import '../../session/models/remote_config.dart';
import '../../session/providers/session_provider.dart';
import '../data/sales_service.dart';
import '../providers/basket_provider.dart';

/// Checkout of a sale (payments split across the payment modes, credit rules, signature) or of a booking.
class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key, required this.partnerId, required this.kind});

  final int partnerId;
  final String kind;

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  final Map<int, TextEditingController> _amounts = {};
  final Map<int, TextEditingController> _refs = {};
  final Map<int, PdcDetails> _pdc = {};
  final _note = TextEditingController();
  String? _signature;
  bool _busy = false;
  CreditDecision? _decision;
  int _decisionTicket = 0;

  bool get _isSale => widget.kind == 'sale';
  BasketKey get _key => BasketKey(widget.partnerId, widget.kind);

  @override
  void dispose() {
    for (final c in [..._amounts.values, ..._refs.values, _note]) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _amountOf(int id) => _amounts.putIfAbsent(id, () => TextEditingController());
  TextEditingController _refOf(int id) => _refs.putIfAbsent(id, () => TextEditingController());

  double _parse(String s) => double.tryParse(s.trim().replaceAll(',', '.')) ?? 0;

  List<PaymentMode> get _modes {
    final modes = ref.read(configProvider).paymentModes.where((m) => !m.isCredit).toList();
    return modes;
  }

  double _entered(PaymentMode m) => _parse(_amountOf(m.id).text);

  /// The amounts that are really recorded: cash is capped to what is still due (the rest is change).
  List<PaymentInput> _inputs(double total) {
    final decimals = ref.read(configProvider).currency.decimals;
    final cash = _modes.where((m) => m.isCash).firstOrNull;
    final others = _modes.where((m) => !m.isCash).fold<double>(0, (a, m) => a + _entered(m));
    final out = <PaymentInput>[];
    for (final m in _modes) {
      var amount = _entered(m);
      if (amount <= 0) continue;
      if (m == cash) amount = amount.clamp(0, (total - others).clamp(0, double.infinity)).toDouble();
      if (amount <= 0) continue;
      final pdc = _pdc[m.id];
      out.add(PaymentInput(
        mode: m,
        amount: roundHalfUp(amount, decimals),
        reference: _refOf(m.id).text.trim(),
        checkNo: pdc?.checkNo ?? '',
        bank: pdc?.bank ?? '',
        checkDate: pdc?.checkDate ?? '',
        photoPath: pdc?.photoPath,
      ));
    }
    return out;
  }

  double _change(double total) {
    final cash = _modes.where((m) => m.isCash).firstOrNull;
    if (cash == null) return 0;
    final others = _modes.where((m) => !m.isCash).fold<double>(0, (a, m) => a + _entered(m));
    final over = _entered(cash) - (total - others);
    return over > 0 ? roundHalfUp(over, ref.read(configProvider).currency.decimals) : 0;
  }

  Future<void> _refreshDecision(Partner partner, double total) async {
    if (!_isSale) return;
    final ticket = ++_decisionTicket;
    final d = await ref.read(salesServiceProvider).creditDecision(partner: partner, total: total, payments: _inputs(total));
    if (mounted && ticket == _decisionTicket) setState(() => _decision = d);
  }

  void _changed(Partner partner, double total) {
    setState(() {});
    _refreshDecision(partner, total);
  }

  void _fill(PaymentMode? mode, double total, Partner partner) {
    for (final c in _amounts.values) {
      c.clear();
    }
    if (mode != null) _amountOf(mode.id).text = _fmtInput(total);
    _changed(partner, total);
  }

  String _fmtInput(double v) => v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(ref.read(configProvider).currency.decimals);

  Future<void> _confirm(Partner partner, double total) async {
    final l10n = context.l10n;
    if (_isSale && ref.read(configProvider).features.requireSignatureOnSale && _signature == null) {
      final path = await context.push<String>('/signature');
      if (path == null || !mounted) return;
      setState(() => _signature = path);
    }
    final config = ref.read(configProvider);
    final svc = ref.read(salesServiceProvider);
    final state = ref.read(basketProvider(_key));
    final inputs = _isSale ? _inputs(total) : const <PaymentInput>[];
    var acknowledge = false;
    if (_isSale) {
      final decision = await svc.creditDecision(partner: partner, total: total, payments: inputs);
      if (!mounted) return;
      final unpaid = SalesService.unpaidAfterNow(total, inputs);
      if (decision.status == CreditStatus.warn && unpaid > 0) {
        final ok = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            icon: const Icon(Icons.warning_amber_rounded, color: Color(0xFFD97706), size: 36),
            title: Text(l10n.creditWarningTitle),
            content: Text('${_reasonsText(l10n, decision)}\n\n${l10n.creditWarningConfirm}'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
              FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.confirmAnyway)),
            ],
          ),
        );
        if (ok != true) return;
        acknowledge = true;
      }
    }
    setState(() => _busy = true);
    final fix = ref.read(locationSourceProvider).lastFix;
    final open = ref.read(openVisitProvider).value;
    try {
      final bundle = await svc.create(SaleRequest(
        kind: widget.kind,
        partner: partner,
        visitUuid: open != null && open.partnerId == partner.id ? open.uuid : null,
        lines: state.basket.lines,
        payments: inputs,
        change: _isSale ? _change(total) : 0,
        note: _note.text.trim(),
        signaturePath: _signature,
        lat: fix?.lat,
        lng: fix?.lng,
        creditWarningAcknowledged: acknowledge,
      ));
      ref.read(basketProvider(_key).notifier).clear();
      ref.read(syncControllerProvider).requestSoon();
      if (!mounted) return;
      context.pushReplacement('/receipt/${widget.kind}/${bundle.sale.uuid}?new=1');
    } on StockShortageException {
      _fail(l10n.basketOverStock);
    } on CreditBlockedException catch (e) {
      _fail(_reasonsText(l10n, e.decision));
      _refreshDecision(partner, total);
    } on DayClosedException {
      _fail(l10n.dayClosedReadOnly);
    } on ValidationException catch (e) {
      _fail(_validationText(l10n, e.code));
    } catch (_) {
      _fail(l10n.somethingWentWrong);
    }
    if (config.features.allowPriceEdit && mounted) {}
  }

  void _fail(String message) {
    if (!mounted) return;
    setState(() => _busy = false);
    showSnack(context, message, error: true);
  }

  static String _validationText(AppLocalizations l10n, String code) => switch (code) {
        'signature' => l10n.signatureRequiredForSale,
        'reference' => l10n.referenceRequired,
        'pdc_details' => l10n.pdcCheckNumberRequired,
        'photo' => l10n.pdcPhotoRequired,
        'overpaid' => l10n.paymentsExceedTotal,
        'discount' => l10n.discountTooHigh,
        'price_edit' => l10n.priceEditNotAllowed,
        _ => l10n.somethingWentWrong,
      };

  static String _reasonsText(AppLocalizations l10n, CreditDecision d) => d.reasons
      .map((r) => switch (r) {
            CreditReason.creditDisabled => l10n.creditReasonDisabled,
            CreditReason.cashOnly => l10n.creditReasonCashOnly,
            CreditReason.customerBlocked => l10n.creditReasonBlocked,
            CreditReason.overdue => l10n.creditReasonOverdue,
            CreditReason.limitExceeded => l10n.creditReasonLimit,
          })
      .join('\n');

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final config = ref.watch(configProvider);
    final money = config.currency;
    final partner = ref.watch(partnerProvider(widget.partnerId)).value;
    final state = ref.watch(basketProvider(_key));
    final effects = ref.watch(partnerEffectsProvider(widget.partnerId)).value ?? const LedgerEffects();
    final totals = state.basket.totals(money.decimals);
    final total = totals.total;
    if (partner == null) return Scaffold(appBar: AppBar(), body: const Center(child: CircularProgressIndicator()));

    final inputs = _isSale ? _inputs(total) : const <PaymentInput>[];
    final paidNow = inputs.where((p) => p.mode.isCash || p.mode.isDigital).fold(0.0, (a, p) => a + p.amount);
    final pdcAmount = inputs.where((p) => p.mode.isPdc).fold(0.0, (a, p) => a + p.amount);
    final credit = roundHalfUp(total - paidNow - pdcAmount, money.decimals);
    final change = _isSale ? _change(total) : 0.0;
    final unpaid = SalesService.unpaidAfterNow(total, inputs);
    final decision = _decision;
    final creditBlocked = _isSale && unpaid > 0 && decision != null && decision.status == CreditStatus.blocked;
    final creditWarn = _isSale && unpaid > 0 && decision != null && decision.status == CreditStatus.warn;
    final balanceBefore = partner.credit.balance + effects.balanceDelta;
    final balanceAfter = balanceBefore + (_isSale ? credit + pdcAmount : 0);
    final pdcMissing = inputs.any((p) => p.mode.isPdc && p.checkNo.isEmpty);
    final refMissing = inputs.any((p) => p.mode.isDigital && p.reference.isEmpty);
    final canConfirm = !_busy && total > 0 && !creditBlocked && !pdcMissing && !refMissing && (!_isSale || credit >= -0.005);
    final cashMode = _modes.where((m) => m.isCash).firstOrNull;

    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(_isSale ? l10n.checkout : l10n.confirmBooking, style: const TextStyle(fontWeight: FontWeight.w800)),
          Text(partner.name, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ]),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 140),
        children: [
          Card(
            color: theme.colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(children: [
                Text(l10n.totalToPay, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onPrimaryContainer)),
                const SizedBox(height: 4),
                Text(Fmt.money(total, money), style: theme.textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900, color: theme.colorScheme.onPrimaryContainer)),
                const SizedBox(height: 4),
                Text(l10n.totalBreakdown(Fmt.money(totals.untaxed, money), Fmt.money(totals.tax, money)), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onPrimaryContainer)),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          if (_isSale) ...[
            Row(children: [
              Expanded(child: OutlinedButton.icon(onPressed: () => _fill(cashMode, total, partner), icon: const Icon(Icons.payments_outlined), label: Text(l10n.payFullCash))),
              const SizedBox(width: 10),
              Expanded(child: OutlinedButton.icon(onPressed: () => _fill(null, total, partner), icon: const Icon(Icons.schedule), label: Text(l10n.payOnCredit))),
            ]),
            const SizedBox(height: 12),
            for (final m in _modes) ...[
              _PaymentRow(
                mode: m,
                controller: _amountOf(m.id),
                reference: m.isDigital ? _refOf(m.id) : null,
                pdc: _pdc[m.id],
                remaining: total,
                money: money,
                onChanged: () => _changed(partner, total),
                onPdc: () async {
                  final details = await showPdcSheet(context, initial: _pdc[m.id], photoRequired: m.requiresPhoto);
                  if (details != null) {
                    setState(() => _pdc[m.id] = details);
                    _changed(partner, total);
                  }
                },
                onFill: () {
                  final others = _modes.where((o) => o != m).fold<double>(0, (a, o) => a + (o.isCash ? 0 : _entered(o)));
                  _amountOf(m.id).text = _fmtInput((total - others).clamp(0, double.infinity).toDouble());
                  _changed(partner, total);
                },
              ),
              const SizedBox(height: 10),
            ],
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(children: [
                  InfoRow(l10n.paidNow, Fmt.money(paidNow, money), bold: true),
                  if (pdcAmount > 0) InfoRow(l10n.pdcAmount, Fmt.money(pdcAmount, money)),
                  InfoRow(l10n.onCredit, Fmt.money(credit < 0 ? 0 : credit, money), bold: true, color: credit > 0.005 ? const Color(0xFFD97706) : null),
                  if (change > 0) InfoRow(l10n.changeToGive, Fmt.money(change, money), bold: true, color: const Color(0xFF16A34A)),
                  const Divider(height: 18),
                  InfoRow(l10n.balanceBefore, Fmt.money(balanceBefore, money)),
                  InfoRow(l10n.balanceAfterSale, Fmt.money(balanceAfter, money), bold: true),
                  if (partner.credit.limit > 0) InfoRow(l10n.creditLimit, Fmt.money(partner.credit.limit, money)),
                ]),
              ),
            ),
            if (creditBlocked) ...[
              const SizedBox(height: 12),
              NoticeBanner(kind: NoticeKind.error, icon: Icons.block, title: l10n.creditBlockedTitle, message: '${_reasonsText(l10n, decision)}\n${l10n.creditBlockedCashHint}'),
            ],
            if (creditWarn) ...[
              const SizedBox(height: 12),
              NoticeBanner(kind: NoticeKind.warning, icon: Icons.warning_amber_rounded, title: l10n.creditWarningTitle, message: _reasonsText(l10n, decision)),
            ],
            if (credit < -0.005) ...[
              const SizedBox(height: 12),
              NoticeBanner(kind: NoticeKind.error, icon: Icons.error_outline, message: l10n.paymentsExceedTotal),
            ],
          ],
          if (_isSale && config.features.requireSignatureOnSale) ...[
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: Icon(_signature == null ? Icons.draw_outlined : Icons.check_circle, color: _signature == null ? theme.colorScheme.error : const Color(0xFF16A34A)),
                title: Text(_signature == null ? l10n.customerSignatureRequired : l10n.signatureSaved),
                trailing: FilledButton.tonal(
                  onPressed: () async {
                    final path = await context.push<String>('/signature');
                    if (path != null) setState(() => _signature = path);
                  },
                  child: Text(_signature == null ? l10n.sign : l10n.redo),
                ),
              ),
            ),
          ],
          const SizedBox(height: 12),
          TextField(controller: _note, textCapitalization: TextCapitalization.sentences, maxLines: 2, decoration: InputDecoration(labelText: l10n.noteOptional)),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: BigButton(
            label: _isSale ? '${l10n.confirmSale} · ${Fmt.money(total, money)}' : l10n.confirmBooking,
            icon: Icons.check_circle_outline,
            busy: _busy,
            onPressed: canConfirm ? () => _confirm(partner, total) : null,
          ),
        ),
      ),
    );
  }
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({
    required this.mode,
    required this.controller,
    required this.remaining,
    required this.money,
    required this.onChanged,
    required this.onFill,
    required this.onPdc,
    this.reference,
    this.pdc,
  });

  final PaymentMode mode;
  final TextEditingController controller;
  final TextEditingController? reference;
  final PdcDetails? pdc;
  final double remaining;
  final MoneyFormat money;
  final VoidCallback onChanged;
  final VoidCallback onFill;
  final VoidCallback onPdc;

  IconData get _icon => switch (mode.type) {
        'cash' => Icons.payments_outlined,
        'digital' => Icons.qr_code_2,
        'pdc' => Icons.event_available_outlined,
        _ => Icons.account_balance_wallet_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          Row(children: [
            CircleAvatar(backgroundColor: theme.colorScheme.secondaryContainer, child: Icon(_icon, color: theme.colorScheme.onSecondaryContainer)),
            const SizedBox(width: 12),
            Expanded(child: Text(mode.name, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800))),
            SizedBox(
              width: 132,
              child: TextField(
                controller: controller,
                textAlign: TextAlign.end,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                onChanged: (_) => onChanged(),
                decoration: InputDecoration(hintText: '0', suffixText: money.symbol, contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12)),
              ),
            ),
            IconButton(tooltip: l10n.fillRemaining, onPressed: onFill, icon: const Icon(Icons.keyboard_double_arrow_down)),
          ]),
          if (reference != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: TextField(controller: reference, onChanged: (_) => onChanged(), decoration: InputDecoration(labelText: '${l10n.reference}${mode.requiresReference ? ' *' : ''}', prefixIcon: const Icon(Icons.tag))),
            ),
          if (mode.isPdc)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(children: [
                Expanded(
                  child: pdc == null
                      ? Text(l10n.pdcDetailsMissing, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error))
                      : Text('${l10n.checkNumber} ${pdc!.checkNo} · ${pdc!.bank.isEmpty ? '' : '${pdc!.bank} · '}${pdc!.checkDate}', style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700)),
                ),
                OutlinedButton.icon(onPressed: onPdc, icon: Icon(pdc?.photoPath == null ? Icons.add_a_photo_outlined : Icons.check_circle_outline), label: Text(pdc == null ? l10n.pdcAddDetails : l10n.edit)),
              ]),
            ),
        ]),
      ),
    );
  }
}
