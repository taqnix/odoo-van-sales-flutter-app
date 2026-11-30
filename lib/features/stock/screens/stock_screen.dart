import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/product_image.dart';
import '../../../core/widgets/snack.dart';
import '../../../core/widgets/state_views.dart';
import '../../loads/providers/load_providers.dart';
import '../../session/providers/session_provider.dart';
import '../../sync/widgets/sync_status_chip.dart';
import '../domain/stock_math.dart';
import '../providers/stock_providers.dart';

enum _Filter { all, inStock, low, zero }

/// The live van stock: server snapshot minus what was sold and not synced yet, plus resellable returns and accepted loads.
class StockScreen extends ConsumerStatefulWidget {
  const StockScreen({super.key});

  @override
  ConsumerState<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends ConsumerState<StockScreen> {
  String _query = '';
  _Filter _filter = _Filter.inStock;
  int? _category;
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _scan() async {
    final l10n = context.l10n;
    final code = await context.push<String>('/scanner');
    if (code == null || !mounted) return;
    final hit = await ref.read(masterRepositoryProvider).lookupBarcode(code);
    if (!mounted) return;
    if (hit == null) {
      showSnack(context, l10n.unknownBarcode(code), error: true);
      return;
    }
    setState(() {
      _filter = _Filter.all;
      _category = null;
      _query = hit.product.name;
      _search.text = hit.product.name;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final money = ref.watch(configProvider).currency;
    final items = ref.watch(stockItemsProvider);
    final categories = ref.watch(categoriesProvider).value ?? const [];
    final value = stockValueOf(ref.watch(stockItemsProvider).value ?? const <StockItem>[]);
    final loads = ref.watch(pendingLoadsProvider);

    List<StockItem> apply(List<StockItem> all) {
      final q = _query.trim().toLowerCase();
      return all.where((i) {
        if (_category != null && i.product.categoryId != _category) return false;
        if (q.isNotEmpty && !'${i.product.name} ${i.product.code} ${i.product.barcode}'.toLowerCase().contains(q)) return false;
        return switch (_filter) {
          _Filter.all => true,
          _Filter.inStock => i.qtyBase > 0,
          _Filter.low => i.level == StockLevel.low,
          _Filter.zero => i.level == StockLevel.zero,
        };
      }).toList();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.vanStock, style: const TextStyle(fontWeight: FontWeight.w800)),
        actions: [IconButton(tooltip: l10n.scan, icon: const Icon(Icons.qr_code_scanner), onPressed: _scan), const SyncStatusChip(compact: true), const SizedBox(width: 8)],
      ),
      body: Column(children: [
        if (loads.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: NoticeBanner(kind: NoticeKind.warning, icon: Icons.local_shipping_outlined, message: l10n.loadsWaitingMessage, action: FilledButton.tonal(onPressed: () => context.push('/loads'), child: Text(l10n.reviewLoads))),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: TextField(
            controller: _search,
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l10n.searchProducts, suffixIcon: _query.isEmpty ? null : IconButton(icon: const Icon(Icons.clear), onPressed: () => setState(() { _query = ''; _search.clear(); }))),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), children: [
            for (final (f, label) in [(_Filter.inStock, l10n.filterInStock), (_Filter.all, l10n.chipAll), (_Filter.low, l10n.filterLow), (_Filter.zero, l10n.filterZero)])
              Padding(padding: const EdgeInsetsDirectional.only(end: 8), child: ChoiceChip(label: Text(label), selected: _filter == f, onSelected: (_) => setState(() => _filter = f))),
            const SizedBox(width: 6),
            for (final c in categories)
              Padding(padding: const EdgeInsetsDirectional.only(end: 8), child: FilterChip(label: Text(c.name), selected: _category == c.id, onSelected: (v) => setState(() => _category = v ? c.id : null))),
          ]),
        ),
        Expanded(
          child: items.when(
            loading: () => const LoadingView(),
            error: (e, _) => ErrorView(message: '$e'),
            data: (all) {
              final list = apply(all);
              final inVan = all.where((i) => i.qtyBase > 0).length;
              return ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                itemCount: list.length + 1,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  if (i == 0) {
                    return Row(children: [
                      Expanded(child: StatTile(dense: true, value: '$inVan', label: l10n.stockSkus, icon: Icons.category_outlined)),
                      const SizedBox(width: 10),
                      Expanded(child: StatTile(dense: true, value: Fmt.money(value, money), label: l10n.stockValue, icon: Icons.account_balance_wallet_outlined, color: StatusColors.ok)),
                    ]);
                  }
                  if (list.isEmpty) return const SizedBox.shrink();
                  final item = list[i - 1];
                  final p = item.product;
                  final color = switch (item.level) { StockLevel.zero => StatusColors.zero, StockLevel.low => StatusColors.low, StockLevel.ok => StatusColors.ok };
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(children: [
                        ProductImage(url: p.imageUrl, name: p.name, size: 50),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                            Text([p.code, p.category].where((e) => e.isNotEmpty).join(' · '), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                            const SizedBox(height: 4),
                            Text(stockBreakdown(p, item.qtyBase, Fmt.qty), style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600)),
                          ]),
                        ),
                        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                          Text(Fmt.qty(item.qtyBase), style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900, color: item.qtyBase <= 0 ? color : null)),
                          const SizedBox(height: 2),
                          StatusPill(label: switch (item.level) { StockLevel.zero => l10n.stockZero, StockLevel.low => l10n.stockLow, StockLevel.ok => l10n.stockOk }, color: color),
                        ]),
                      ]),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ]),
    );
  }
}
