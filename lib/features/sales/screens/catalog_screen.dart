import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/product_image.dart';
import '../../../core/widgets/snack.dart';
import '../../../core/widgets/state_views.dart';
import '../../ledger/data/ledger_repository.dart';
import '../../master/models/product.dart';
import '../../route/providers/route_providers.dart';
import '../../session/providers/session_provider.dart';
import '../../stock/domain/stock_math.dart';
import '../../stock/providers/stock_providers.dart';
import '../providers/basket_provider.dart';
import '../providers/catalog_providers.dart';
import '../widgets/line_sheet.dart';

/// The product catalog for a sale, booking or return: search, category chips, last sold to this customer, stock
/// badges, barcode scanning and the basket bar.
class CatalogScreen extends ConsumerStatefulWidget {
  const CatalogScreen({super.key, required this.partnerId, required this.kind});

  final int partnerId;
  final String kind;

  @override
  ConsumerState<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends ConsumerState<CatalogScreen> {
  String _query = '';
  int? _category;
  bool _lastSoldOnly = false;

  BasketKey get _key => BasketKey(widget.partnerId, widget.kind);

  String _title(AppLocalizations l10n) => switch (widget.kind) {
        'booking' => l10n.newBooking,
        'return' => l10n.newReturn,
        _ => l10n.newSale,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final money = ref.watch(configProvider).currency;
    final partner = ref.watch(partnerProvider(widget.partnerId)).value;
    final basketState = ref.watch(basketProvider(_key));
    final products = ref.watch(catalogProductsProvider((query: _query, categoryId: _category)));
    final categories = ref.watch(categoriesProvider).value ?? const [];
    final sold = ref.watch(soldToProvider(widget.partnerId)).value ?? const <SoldItem>[];
    final stock = ref.watch(effectiveStockProvider).value ?? const <int, double>{};
    final checksStock = widget.kind == 'sale';
    final soldByProduct = <int, SoldItem>{for (final s in sold.reversed) s.productId: s};
    final basket = basketState.basket;
    final totals = basket.totals(money.decimals);

    List<Product> filtered(List<Product> list) {
      if (!_lastSoldOnly) return list;
      final order = {for (var i = 0; i < sold.length; i++) sold[i].productId: i};
      final out = list.where((p) => order.containsKey(p.id)).toList()..sort((a, b) => order[a.id]!.compareTo(order[b.id]!));
      return out;
    }

    return Scaffold(
      appBar: AppBar(
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(_title(l10n), style: const TextStyle(fontWeight: FontWeight.w800)),
          if (partner != null) Text(partner.name, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ]),
        actions: [
          IconButton(tooltip: l10n.scan, icon: const Icon(Icons.qr_code_scanner), onPressed: () => context.push('/outlet/${widget.partnerId}/scan/${widget.kind}')),
        ],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: TextField(
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l10n.searchProducts),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: FilterChip(
                label: Text(l10n.chipAll),
                selected: _category == null && !_lastSoldOnly,
                onSelected: (_) => setState(() {
                  _category = null;
                  _lastSoldOnly = false;
                }),
              ),
            ),
            if (sold.isNotEmpty)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: FilterChip(
                  avatar: const Icon(Icons.history, size: 18),
                  label: Text(l10n.chipLastSold),
                  selected: _lastSoldOnly,
                  onSelected: (v) => setState(() => _lastSoldOnly = v),
                ),
              ),
            for (final c in categories)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: FilterChip(label: Text(c.name), selected: _category == c.id, onSelected: (v) => setState(() => _category = v ? c.id : null)),
              ),
          ]),
        ),
        const SizedBox(height: 4),
        Expanded(
          child: products.when(
            loading: () => const LoadingView(),
            error: (e, _) => ErrorView(message: '$e'),
            data: (all) {
              final list = filtered(all);
              if (list.isEmpty) return EmptyState(icon: Icons.search_off, title: l10n.noProductsFound, message: l10n.noProductsFoundHint);
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
                itemCount: list.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final p = list[i];
                  final last = soldByProduct[p.id];
                  final inBasket = basket.requestedBase[p.id] ?? 0;
                  final available = (stock[p.id] ?? 0) - inBasket;
                  final price = basketState.pricing?.priceFor(p, p.baseUom, 1) ?? p.listPrice;
                  final level = StockMath.level(available);
                  final blockedByStock = checksStock && available <= 0;
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: blockedByStock
                          ? () => showSnack(context, l10n.outOfStock(p.name), error: true)
                          : () => showLineSheet(context, product: p, basketKey: _key, lastSold: last),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(children: [
                          ProductImage(url: p.imageUrl, name: p.name, size: 54),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                              const SizedBox(height: 2),
                              Text('${Fmt.price(price, money)} / ${p.baseUom.name}${p.code.isEmpty ? '' : ' · ${p.code}'}', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                              const SizedBox(height: 6),
                              Wrap(spacing: 6, runSpacing: 4, children: [
                                if (checksStock)
                                  StatusPill(
                                    label: level == StockLevel.zero ? l10n.stockZero : l10n.inVan(Fmt.qty(available)),
                                    color: switch (level) { StockLevel.zero => StatusColors.zero, StockLevel.low => StatusColors.low, StockLevel.ok => StatusColors.ok },
                                  ),
                                if (inBasket > 0) StatusPill(label: l10n.inBasketQty(Fmt.qty(inBasket)), color: theme.colorScheme.primary, icon: Icons.shopping_basket_outlined, filled: true),
                                if (last != null) StatusPill(label: l10n.lastSoldQty(Fmt.qty(last.qty), last.uomName), color: theme.colorScheme.onSurfaceVariant, icon: Icons.history),
                              ]),
                            ]),
                          ),
                          const SizedBox(width: 8),
                          IconButton.filled(
                            tooltip: l10n.addToBasket,
                            onPressed: blockedByStock
                                ? null
                                : () async {
                                    final uom = (last == null ? null : p.uomById(last.uomId)) ?? p.baseUom;
                                    final isReturn = widget.kind == 'return';
                                    final outcome = await ref.read(basketProvider(_key).notifier).add(p, uom: uom, price: isReturn && last != null && last.uomId == uom.id ? last.unitPrice : null);
                                    if (outcome.blocked && context.mounted) showSnack(context, l10n.stockBlocked(Fmt.qty(outcome.available < 0 ? 0 : outcome.available)), error: true);
                                  },
                            icon: const Icon(Icons.add),
                          ),
                        ]),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ]),
      bottomNavigationBar: basket.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(62)),
                  onPressed: () => context.push('/outlet/${widget.partnerId}/basket/${widget.kind}'),
                  child: Row(children: [
                    Badge(label: Text(Fmt.qty(basket.itemCount)), child: const Icon(Icons.shopping_basket_outlined, size: 26)),
                    const SizedBox(width: 16),
                    Expanded(child: Text(widget.kind == 'return' ? l10n.viewReturnBasket : l10n.viewBasket, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800))),
                    Text(Fmt.money(totals.total, money), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                  ]),
                ),
              ),
            ),
    );
  }
}
