import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/product_image.dart';
import '../../../core/widgets/snack.dart';
import '../../../core/widgets/state_views.dart';
import '../../route/providers/route_providers.dart';
import '../../session/providers/session_provider.dart';
import '../../stock/domain/stock_math.dart';
import '../domain/basket.dart';
import '../providers/basket_provider.dart';

/// The basket: quantities with big steppers, unit of measure, discount, price edit (if allowed), totals.
class BasketScreen extends ConsumerWidget {
  const BasketScreen({super.key, required this.partnerId, required this.kind});

  final int partnerId;
  final String kind;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final key = BasketKey(partnerId, kind);
    final config = ref.watch(configProvider);
    final money = config.currency;
    final state = ref.watch(basketProvider(key));
    final basket = state.basket;
    final totals = basket.totals(money.decimals);
    final stock = ref.watch(effectiveStockProvider).value ?? const <int, double>{};
    final short = kind == 'sale'
        ? StockMath.shortages(requestedBase: basket.requestedBase, availableBase: stock)
        : const <StockShortage>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(kind == 'booking' ? l10n.bookingBasket : l10n.basket, style: const TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          if (!basket.isEmpty)
            IconButton(
              tooltip: l10n.clearBasket,
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(l10n.clearBasket),
                    content: Text(l10n.clearBasketConfirm),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
                      FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l10n.clear)),
                    ],
                  ),
                );
                if (ok == true) ref.read(basketProvider(key).notifier).clear();
              },
            ),
        ],
      ),
      body: basket.isEmpty
          ? EmptyState(icon: Icons.shopping_basket_outlined, title: l10n.basketEmptyTitle, message: l10n.basketEmptyMessage, action: FilledButton(onPressed: () => context.pop(), child: Text(l10n.addProducts)))
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 140),
              children: [
                if (short.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: NoticeBanner(kind: NoticeKind.error, icon: Icons.inventory_2_outlined, message: l10n.basketOverStock),
                  ),
                for (final line in basket.lines) ...[
                  _LineCard(key: ValueKey(line.id), line: line, basketKey: key),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 6),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(children: [
                      InfoRow(l10n.untaxed, Fmt.money(totals.untaxed, money)),
                      InfoRow(l10n.tax, Fmt.money(totals.tax, money)),
                      const Divider(height: 20),
                      Row(children: [
                        Expanded(child: Text(l10n.total, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
                        Text(Fmt.money(totals.total, money), style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                      ]),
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
                child: FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(64)),
                  onPressed: short.isNotEmpty
                      ? null
                      : () {
                          if (ref.read(basketProvider(key)).basket.isEmpty) return;
                          context.push('/outlet/$partnerId/checkout/$kind');
                        },
                  child: Row(children: [
                    Expanded(child: Text(kind == 'booking' ? l10n.confirmBooking : l10n.checkout, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800))),
                    Text(Fmt.money(totals.total, money), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                    const SizedBox(width: 6),
                    const Icon(Icons.arrow_forward_rounded),
                  ]),
                ),
              ),
            ),
    );
  }
}

class _LineCard extends ConsumerWidget {
  const _LineCard({super.key, required this.line, required this.basketKey});

  final BasketLine line;
  final BasketKey basketKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final config = ref.watch(configProvider);
    final money = config.currency;
    final notifier = ref.read(basketProvider(basketKey).notifier);
    final amounts = line.amounts(money.decimals);
    final canDiscount = config.features.maxDiscountPct > 0;
    final canEditPrice = config.features.allowPriceEdit;

    Future<void> change(Future<AddOutcome> Function() f) async {
      final outcome = await f();
      if (outcome.blocked && context.mounted) showSnack(context, l10n.stockBlocked(Fmt.qty(outcome.available < 0 ? 0 : outcome.available)), error: true);
    }

    return Dismissible(
      key: ValueKey('d-${line.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(color: theme.colorScheme.error, borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      onDismissed: (_) => notifier.remove(line.id),
      child: Card(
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
              const SizedBox(height: 8),
              Wrap(spacing: 8, runSpacing: 6, children: [
                for (final u in line.uoms)
                  ChoiceChip(
                    visualDensity: VisualDensity.compact,
                    label: Text(u.name),
                    selected: u.id == line.uom.id,
                    onSelected: (_) => change(() => notifier.setUom(line.id, u)),
                  ),
              ]),
            ],
            const SizedBox(height: 10),
            Row(children: [
              _Stepper(
                qty: line.qty,
                onMinus: () => change(() => notifier.setQty(line.id, line.qty - 1)),
                onPlus: () => change(() => notifier.setQty(line.id, line.qty + 1)),
                onEdit: (v) => change(() => notifier.setQty(line.id, v)),
              ),
              const Spacer(),
              Flexible(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                InkWell(
                  onTap: canEditPrice || basketKey.kind == 'return'
                      ? () async {
                          final v = await _askNumber(context, title: l10n.unitPrice, initial: line.unitPrice, suffix: money.symbol);
                          if (v != null) notifier.setPrice(line.id, v);
                        }
                      : null,
                  child: Text('${Fmt.price(line.unitPrice, money)} / ${line.uom.name}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(color: line.priceEdited ? theme.colorScheme.tertiary : theme.colorScheme.onSurfaceVariant, decoration: canEditPrice ? TextDecoration.underline : null)),
                ),
                FittedBox(fit: BoxFit.scaleDown, child: Text(Fmt.money(amounts.total, money), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900))),
              ])),
            ]),
            if (canDiscount && basketKey.kind != 'return')
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: ActionChip(
                    visualDensity: VisualDensity.compact,
                    avatar: const Icon(Icons.percent, size: 16),
                    label: Text(line.discountPct > 0 ? l10n.discountValue(Fmt.qty(line.discountPct)) : l10n.addDiscount),
                    onPressed: () async {
                      final v = await _askNumber(context, title: l10n.discountPercent, initial: line.discountPct, suffix: '%', hint: l10n.discountMax(Fmt.qty(config.features.maxDiscountPct)));
                      if (v != null) notifier.setDiscount(line.id, v);
                    },
                  ),
                ),
              ),
          ]),
        ),
      ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({required this.qty, required this.onMinus, required this.onPlus, required this.onEdit});

  final double qty;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
  final ValueChanged<double> onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(16)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        IconButton(onPressed: onMinus, iconSize: 26, style: IconButton.styleFrom(minimumSize: const Size(52, 52)), icon: const Icon(Icons.remove)),
        InkWell(
          onTap: () async {
            final v = await _askNumber(context, title: context.l10n.quantity, initial: qty);
            if (v != null) onEdit(v);
          },
          child: Container(
            constraints: const BoxConstraints(minWidth: 52),
            alignment: Alignment.center,
            child: Text(Fmt.qty(qty), style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
          ),
        ),
        IconButton(onPressed: onPlus, iconSize: 26, style: IconButton.styleFrom(minimumSize: const Size(52, 52)), icon: const Icon(Icons.add)),
      ]),
    );
  }
}

Future<double?> _askNumber(BuildContext context, {required String title, required double initial, String? suffix, String? hint}) {
  final controller = TextEditingController(text: initial == initial.roundToDouble() ? initial.round().toString() : initial.toString());
  return showDialog<double>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: TextField(
        controller: controller,
        autofocus: true,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(suffixText: suffix, helperText: hint),
        onSubmitted: (v) => Navigator.pop(ctx, double.tryParse(v.replaceAll(',', '.'))),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(ctx.l10n.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, double.tryParse(controller.text.replaceAll(',', '.'))), child: Text(ctx.l10n.ok)),
      ],
    ),
  );
}
