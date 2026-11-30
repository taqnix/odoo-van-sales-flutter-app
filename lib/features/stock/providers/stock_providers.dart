import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../master/models/product.dart';
import '../../route/providers/route_providers.dart';
import '../domain/stock_math.dart';

/// A product with its live quantity in the van.
class StockItem {
  const StockItem({required this.product, required this.qtyBase});

  final Product product;

  /// Live van stock in base units: server snapshot minus unsynced sales plus unsynced resellable returns and loads.
  final double qtyBase;

  StockLevel get level => StockMath.level(qtyBase);
  double get value => qtyBase > 0 ? qtyBase * product.listPrice : 0;
}

/// Every product with its live stock (name order).
final allProductsProvider = StreamProvider<List<Product>>((ref) => ref.watch(masterRepositoryProvider).watchProducts(limit: 20000));

final stockItemsProvider = Provider<AsyncValue<List<StockItem>>>((ref) {
  final products = ref.watch(allProductsProvider);
  final stock = ref.watch(effectiveStockProvider).value ?? const <int, double>{};
  return products.whenData((list) => [for (final p in list) StockItem(product: p, qtyBase: stock[p.id] ?? 0)]);
});

/// Value of the stock in the van at list price (computed by the widgets from [stockItemsProvider]).
double stockValueOf(Iterable<StockItem> items) => items.fold(0.0, (a, i) => a + i.value);

final categoriesProvider = StreamProvider<List<({int id, String name})>>((ref) => ref.watch(masterRepositoryProvider).watchCategories());

/// "9 cases + 4 units": the quantity in the largest UoM that fits, then the rest in the base unit.
String stockBreakdown(Product p, double qtyBase, String Function(double) fmt) {
  if (qtyBase <= 0) return '0 ${p.baseUom.name}';
  final bigger = p.uoms.where((u) => u.factor > 1).toList()..sort((a, b) => b.factor.compareTo(a.factor));
  for (final u in bigger) {
    if (qtyBase >= u.factor) {
      final whole = (qtyBase / u.factor).floor();
      final rest = qtyBase - whole * u.factor;
      return rest.abs() < 1e-9 ? '${fmt(whole.toDouble())} ${u.name}' : '${fmt(whole.toDouble())} ${u.name} + ${fmt(rest)} ${p.baseUom.name}';
    }
  }
  return '${fmt(qtyBase)} ${p.baseUom.name}';
}
