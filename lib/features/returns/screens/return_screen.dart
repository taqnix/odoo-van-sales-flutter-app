import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/service_providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/photo_field.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/product_image.dart';
import '../../../core/widgets/snack.dart';
import '../../../core/widgets/state_views.dart';
import '../../ledger/models/exceptions.dart';
import '../../route/providers/route_providers.dart';
import '../../sales/domain/basket.dart';
import '../../sales/providers/basket_provider.dart';
import '../../sales/providers/catalog_providers.dart';
import '../../session/models/remote_config.dart';
import '../../session/providers/session_provider.dart';
import '../data/returns_service.dart';

/// The return basket: for each line the reason (it decides where the goods go), the expiry date and, where required, a
/// photo; then credit note or cash refund. Resellable goods go back to the van stock at once, damaged and expired goods
/// do not (the server puts them in quarantine).
class ReturnScreen extends ConsumerStatefulWidget {
  const ReturnScreen({super.key, required this.partnerId});

  final int partnerId;

  @override
  ConsumerState<ReturnScreen> createState() => _ReturnScreenState();
}

class _ReturnScreenState extends ConsumerState<ReturnScreen> {
  String _settle = 'credit_note';
  final _note = TextEditingController();
  bool _busy = false;

  BasketKey get _key => BasketKey(widget.partnerId, 'return');

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    final l10n = context.l10n;
    final config = ref.read(configProvider);
    final partner = ref.read(partnerProvider(widget.partnerId)).value;
    final state = ref.read(basketProvider(_key));
    if (partner == null) return;
    final sold = await ref.read(ledgerRepositoryProvider).soldTo(widget.partnerId, limit: 400);
    final lines = <ReturnDraftLine>[];
    for (final l in state.basket.lines) {
      final meta = state.meta[l.id];
      if (meta?.reason == null) {
        if (mounted) showSnack(context, l10n.returnReasonRequired, error: true);
        return;
      }
      final match = sold.where((s) => s.productId == l.productId && s.uomId == l.uom.id).firstOrNull;
      lines.add(ReturnDraftLine(line: l, reason: meta!.reason!, invoiceId: meta.invoiceId ?? match?.invoiceId, expiryDate: meta.expiryDate, photoPath: meta.photoPath));
    }
    setState(() => _busy = true);
    final fix = ref.read(locationSourceProvider).lastFix;
    final open = ref.read(openVisitProvider).value;
    try {
      final bundle = await ref.read(returnsServiceProvider).create(ReturnRequest(
            partner: partner,
            visitUuid: open != null && open.partnerId == partner.id ? open.uuid : null,
            lines: lines,
            settle: _settle,
            refundMode: config.modeOfType('cash'),
            note: _note.text.trim(),
            lat: fix?.lat,
            lng: fix?.lng,
          ));
      ref.read(basketProvider(_key).notifier).clear();
      ref.read(syncControllerProvider).requestSoon();
      if (mounted) context.pushReplacement('/receipt/returnNote/${bundle.ret.uuid}?new=1');
    } on ValidationException catch (e) {
      _fail(e.code == 'photo' ? l10n.returnPhotoRequired : l10n.somethingWentWrong);
    } on DayClosedException {
      _fail(l10n.dayClosedReadOnly);
    } catch (_) {
      _fail(l10n.somethingWentWrong);
    }
  }

  void _fail(String message) {
    if (!mounted) return;
    setState(() => _busy = false);
    showSnack(context, message, error: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final config = ref.watch(configProvider);
    final money = config.currency;
    final state = ref.watch(basketProvider(_key));
    final basket = state.basket;
    final totals = basket.totals(money.decimals);
    final reasons = config.returnReasons;
    final allReasons = basket.lines.every((l) => state.meta[l.id]?.reason != null);
    final photosOk = basket.lines.every((l) {
      final m = state.meta[l.id];
      final r = m?.reason;
      if (r == null) return false;
      final needs = r.requiresPhoto || (r.condition == 'damaged' && config.features.returnRequiresPhotoForDamage);
      return !needs || m?.photoPath != null;
    });
    final cashMode = config.modeOfType('cash');
    final sold = ref.watch(soldToProvider(widget.partnerId)).value ?? const [];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.returnBasket, style: const TextStyle(fontWeight: FontWeight.w800))),
      body: basket.isEmpty
          ? EmptyState(icon: Icons.assignment_return_outlined, title: l10n.returnEmptyTitle, message: l10n.returnEmptyMessage, action: FilledButton(onPressed: () => context.pop(), child: Text(l10n.addProducts)))
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 140),
              children: [
                for (final line in basket.lines) ...[
                  _ReturnLineCard(
                    line: line,
                    meta: state.meta[line.id] ?? const ReturnMeta(),
                    reasons: reasons,
                    basketKey: _key,
                    soldHint: sold.where((s) => s.productId == line.productId).firstOrNull,
                  ),
                  const SizedBox(height: 10),
                ],
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(l10n.returnSettlement, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 10),
                      SegmentedButton<String>(
                        showSelectedIcon: false,
                        style: const ButtonStyle(minimumSize: WidgetStatePropertyAll(Size(0, 52))),
                        segments: [
                          ButtonSegment(value: 'credit_note', label: Text(l10n.creditNote), icon: const Icon(Icons.receipt_long_outlined)),
                          if (cashMode != null) ButtonSegment(value: 'cash_refund', label: Text(l10n.cashRefund), icon: const Icon(Icons.payments_outlined)),
                        ],
                        selected: {_settle},
                        onSelectionChanged: (s) => setState(() => _settle = s.first),
                      ),
                      const SizedBox(height: 8),
                      Text(_settle == 'credit_note' ? l10n.creditNoteHint : l10n.cashRefundHint, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                    ]),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(controller: _note, maxLines: 2, textCapitalization: TextCapitalization.sentences, decoration: InputDecoration(labelText: l10n.noteOptional)),
                const SizedBox(height: 10),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(children: [
                      InfoRow(l10n.untaxed, Fmt.money(totals.untaxed, money)),
                      InfoRow(l10n.tax, Fmt.money(totals.tax, money)),
                      const Divider(height: 18),
                      InfoRow(l10n.returnTotal, Fmt.money(totals.total, money), bold: true),
                    ]),
                  ),
                ),
              ],
            ),
      bottomNavigationBar: basket.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  if (!allReasons || !photosOk) Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(!allReasons ? l10n.returnReasonRequired : l10n.returnPhotoRequired, style: TextStyle(color: theme.colorScheme.error, fontWeight: FontWeight.w700))),
                  BigButton(label: '${l10n.confirmReturn} · ${Fmt.money(totals.total, money)}', icon: Icons.check_circle_outline, busy: _busy, onPressed: allReasons && photosOk ? _confirm : null),
                ]),
              ),
            ),
    );
  }
}

class _ReturnLineCard extends ConsumerWidget {
  const _ReturnLineCard({required this.line, required this.meta, required this.reasons, required this.basketKey, this.soldHint});

  final BasketLine line;
  final ReturnMeta meta;
  final List<ReturnReason> reasons;
  final BasketKey basketKey;
  final dynamic soldHint;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final config = ref.watch(configProvider);
    final money = config.currency;
    final notifier = ref.read(basketProvider(basketKey).notifier);
    final reason = meta.reason;
    final needsPhoto = reason != null && (reason.requiresPhoto || (reason.condition == 'damaged' && config.features.returnRequiresPhotoForDamage));
    final amounts = line.amounts(money.decimals);
    final resellable = reason?.isResellable ?? true;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            ProductImage(url: line.imageUrl, name: line.name, size: 44),
            const SizedBox(width: 10),
            Expanded(child: Text(line.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800))),
            IconButton(onPressed: () => notifier.remove(line.id), icon: const Icon(Icons.close)),
          ]),
          if (line.uoms.length > 1) ...[
            const SizedBox(height: 6),
            Wrap(spacing: 8, runSpacing: 6, children: [
              for (final u in line.uoms) ChoiceChip(visualDensity: VisualDensity.compact, label: Text(u.name), selected: u.id == line.uom.id, onSelected: (_) => notifier.setUom(line.id, u)),
            ]),
          ],
          const SizedBox(height: 10),
          Row(children: [
            IconButton.filledTonal(onPressed: () => notifier.setQty(line.id, line.qty - 1), icon: const Icon(Icons.remove)),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: Text(Fmt.qty(line.qty), style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900))),
            IconButton.filledTonal(onPressed: () => notifier.setQty(line.id, line.qty + 1), icon: const Icon(Icons.add)),
            const Spacer(),
            Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text('${Fmt.price(line.unitPrice, money)} / ${line.uom.name}', style: theme.textTheme.bodySmall),
              Text(Fmt.money(amounts.total, money), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
            ]),
          ]),
          const SizedBox(height: 10),
          Text('${l10n.returnReason} *', style: theme.textTheme.labelLarge),
          const SizedBox(height: 6),
          Wrap(spacing: 8, runSpacing: 6, children: [
            for (final r in reasons)
              ChoiceChip(
                label: Text(r.name),
                selected: reason?.id == r.id,
                onSelected: (_) => notifier.updateMeta(line.id, (m) => m.copyWith(reason: r)),
              ),
          ]),
          if (reason != null) ...[
            const SizedBox(height: 8),
            StatusPill(
              label: resellable ? l10n.returnGoesToVan : (reason.condition == 'expired' ? l10n.returnGoesToQuarantineExpired : l10n.returnGoesToQuarantine),
              color: resellable ? StatusColors.ok : StatusColors.noSale,
              icon: resellable ? Icons.local_shipping_outlined : Icons.warning_amber_rounded,
            ),
          ],
          const SizedBox(height: 10),
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: parseDateKey(meta.expiryDate ?? '') ?? DateTime.now(),
                firstDate: DateTime.now().subtract(const Duration(days: 730)),
                lastDate: DateTime.now().add(const Duration(days: 1460)),
              );
              if (picked != null) notifier.updateMeta(line.id, (m) => m.copyWith(expiryDate: dateKey(picked)));
            },
            child: InputDecorator(
              decoration: InputDecoration(labelText: l10n.expiryDate, prefixIcon: const Icon(Icons.event_busy_outlined), suffixIcon: meta.expiryDate == null ? null : IconButton(icon: const Icon(Icons.clear), onPressed: () => notifier.updateMeta(line.id, (m) => m.copyWith(clearExpiry: true)))),
              child: Text(meta.expiryDate ?? l10n.optional, style: theme.textTheme.bodyLarge),
            ),
          ),
          if (reason != null) ...[
            const SizedBox(height: 10),
            PhotoField(path: meta.photoPath, required: needsPhoto, label: needsPhoto ? l10n.returnPhotoRequiredLabel : l10n.photo, onChanged: (p) => notifier.updateMeta(line.id, (m) => m.copyWith(photoPath: p, clearPhoto: p == null))),
          ],
        ]),
      ),
    );
  }
}
