import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/product_image.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/snack.dart';
import '../../ledger/data/ledger_repository.dart';
import '../../master/models/product.dart';
import '../../route/providers/route_providers.dart';
import '../../session/providers/session_provider.dart';
import '../providers/basket_provider.dart';
import '../domain/pricing.dart';
import '../domain/tax_engine.dart';

/// Bottom sheet to add a product: choose the unit of measure, set the quantity, see the price (tier by quantity) and the stock.
Future<void> showLineSheet(BuildContext context, {required Product product, required BasketKey basketKey, SoldItem? lastSold}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _LineSheet(product: product, basketKey: basketKey, lastSold: lastSold),
  );
}

class _LineSheet extends ConsumerStatefulWidget {
  const _LineSheet({required this.product, required this.basketKey, this.lastSold});

  final Product product;
  final BasketKey basketKey;
  final SoldItem? lastSold;

  @override
  ConsumerState<_LineSheet> createState() => _LineSheetState();
}

class _LineSheetState extends ConsumerState<_LineSheet> {
  late Uom _uom;
  double _qty = 1;
  final _qtyController = TextEditingController(text: '1');
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _uom = (widget.lastSold == null ? null : p.uomById(widget.lastSold!.uomId)) ?? p.baseUom;
  }

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  void _set(double q) {
    final v = q < 0 ? 0.0 : q;
    setState(() => _qty = v);
    final text = MoneyFormatQty.of(v);
    if (_qtyController.text != text) _qtyController.text = text;
  }

  Future<void> _add() async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    final notifier = ref.read(basketProvider(widget.basketKey).notifier);
    final isReturn = widget.basketKey.kind == 'return';
    final sold = widget.lastSold;
    final price = isReturn && sold != null && sold.uomId == _uom.id ? sold.unitPrice : null;
    final outcome = await notifier.add(widget.product, uom: _uom, qty: _qty, price: price);
    if (!mounted) return;
    if (outcome.blocked) {
      setState(() => _busy = false);
      showSnack(context, l10n.stockBlocked(Fmt.qty(outcome.available < 0 ? 0 : outcome.available)), error: true);
      return;
    }
    Navigator.pop(context);
    showSnack(context, l10n.productAdded(widget.product.name));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final money = ref.watch(configProvider).currency;
    final p = widget.product;
    final state = ref.watch(basketProvider(widget.basketKey));
    final pricing = state.pricing;
    final stock = ref.watch(effectiveStockProvider).value ?? const <int, double>{};
    final inBasket = state.basket.requestedBase[p.id] ?? 0;
    final available = (stock[p.id] ?? 0) - inBasket;
    final checksStock = widget.basketKey.kind == 'sale';
    final unitPrice = pricing?.priceFor(p, _uom, _qty <= 0 ? 1 : _qty) ?? p.listPrice * _uom.factor;
    final taxes = pricing?.taxesFor(p) ?? const <TaxDef>[];
    final amounts = TaxEngine.line(qty: _qty, unitPrice: unitPrice, taxes: taxes, decimals: money.decimals);
    final maxQty = checksStock ? (available / _uom.factor) : double.infinity;
    final over = checksStock && _qty * _uom.factor > available + 1e-9;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, 16 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            ProductImage(url: p.imageUrl, name: p.name, size: 56),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p.name, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                Text([p.code, p.category].where((e) => e.isNotEmpty).join(' · '), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              ]),
            ),
            if (checksStock) StatusPill(label: l10n.inVan(Fmt.qty(available < 0 ? 0 : available)), color: available <= 0 ? theme.colorScheme.error : (available <= 10 ? const Color(0xFFD97706) : const Color(0xFF16A34A))),
          ]),
          const SizedBox(height: 18),
          Text(l10n.unitOfMeasure, style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final u in p.uoms)
              ChoiceChip(
                label: Text(u.factor == 1 ? u.name : '${u.name} (×${Fmt.qty(u.factor)})'),
                selected: u.id == _uom.id,
                onSelected: (_) => setState(() => _uom = u),
              ),
          ]),
          const SizedBox(height: 18),
          Row(children: [
            _RoundButton(icon: Icons.remove, onTap: () => _set((_qty - 1).clamp(0, 1e9))),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: _qtyController,
                textAlign: TextAlign.center,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                onChanged: (t) => setState(() => _qty = double.tryParse(t.replaceAll(',', '.')) ?? 0),
                decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(vertical: 14)),
              ),
            ),
            const SizedBox(width: 12),
            _RoundButton(icon: Icons.add, onTap: () => _set(_qty + 1)),
          ]),
          if (checksStock && maxQty.isFinite)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Align(alignment: Alignment.center, child: TextButton(onPressed: maxQty < 1 ? null : () => _set(maxQty.floorToDouble()), child: Text(l10n.maxAvailable(Fmt.qty(maxQty < 0 ? 0 : maxQty.floorToDouble()))))),
            ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(14)),
            child: Column(children: [
              InfoRow(l10n.unitPrice, '${Fmt.price(unitPrice, money)} / ${_uom.name}'),
              if (taxes.isNotEmpty) InfoRow(l10n.tax, taxes.map((t) => t.name).join(', ')),
              InfoRow(l10n.lineTotal, Fmt.money(amounts.total, money), bold: true),
            ]),
          ),
          if (over)
            Padding(padding: const EdgeInsets.only(top: 10), child: NoticeBanner(kind: NoticeKind.error, icon: Icons.inventory_2_outlined, message: l10n.stockBlocked(Fmt.qty(available < 0 ? 0 : available)))),
          const SizedBox(height: 14),
          BigButton(label: l10n.addToBasket, icon: Icons.add_shopping_cart, busy: _busy, onPressed: _qty <= 0 || over || pricing == null ? null : _add),
        ]),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: onTap,
      iconSize: 28,
      style: IconButton.styleFrom(minimumSize: const Size(60, 60), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
      icon: Icon(icon),
    );
  }
}

/// Quantity text without trailing zeros (`2`, `2.5`).
class MoneyFormatQty {
  static String of(double v) => v == v.roundToDouble() ? v.round().toString() : v.toString();
}
