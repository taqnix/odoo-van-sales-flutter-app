import 'dart:convert';

import '../../../core/db/app_database.dart';
import '../../../core/utils/json_utils.dart';
import '../../sales/domain/pricing.dart';

/// A sellable product with its units of measure.
class Product {
  const Product({
    required this.id,
    required this.name,
    this.code = '',
    this.barcode = '',
    this.categoryId,
    this.category = '',
    this.uomId,
    this.uomName = '',
    this.uoms = const [],
    this.listPrice = 0,
    this.taxIds = const [],
    this.imageUrl = '',
  });

  final int id;
  final String name;
  final String code;
  final String barcode;
  final int? categoryId;
  final String category;
  final int? uomId;
  final String uomName;

  /// Includes the base unit (factor 1). Never empty: a product without UoMs gets its base unit.
  final List<Uom> uoms;

  /// Price of one base unit when no pricelist tier applies.
  final double listPrice;
  final List<int> taxIds;
  final String imageUrl;

  /// The base unit.
  Uom get baseUom => uoms.firstWhere((u) => u.factor == 1, orElse: () => uoms.first);

  Uom? uomById(int? id) {
    for (final u in uoms) {
      if (u.id == id) return u;
    }
    return null;
  }

  factory Product.fromRow(ProductRow r) {
    final uoms = _uoms(r.uoms);
    final base = Uom(id: r.uomId ?? 0, name: r.uomName.isEmpty ? 'Unit' : r.uomName, factor: 1);
    return Product(
      id: r.id,
      name: r.name,
      code: r.code,
      barcode: r.barcode,
      categoryId: r.categoryId,
      category: r.category,
      uomId: r.uomId,
      uomName: r.uomName,
      uoms: uoms.isEmpty ? [base] : (uoms.any((u) => u.factor == 1) ? uoms : [base, ...uoms]),
      listPrice: r.listPrice,
      taxIds: _ints(r.taxIds),
      imageUrl: r.imageUrl,
    );
  }

  static List<Uom> _uoms(String json) {
    try {
      final v = jsonDecode(json);
      if (v is! List) return const [];
      return v
          .whereType<Map>()
          .map(asMap)
          .map((m) => Uom(id: asInt(m['id']), name: asString(m['name']), factor: asDouble(m['factor'], 1) <= 0 ? 1 : asDouble(m['factor'], 1), barcode: asStringOrNull(m['barcode'])))
          .toList(growable: false);
    } catch (_) {
      return const [];
    }
  }

  static List<int> _ints(String json) {
    try {
      final v = jsonDecode(json);
      return v is List ? v.map((e) => asInt(e)).toList(growable: false) : const [];
    } catch (_) {
      return const [];
    }
  }
}

/// The result of a barcode lookup: the product and the packaging (UoM) the code stands for (null: the base unit).
class BarcodeHit {
  const BarcodeHit(this.product, this.uom);
  final Product product;
  final Uom? uom;
}
