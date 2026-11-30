import 'pricing.dart';
import 'tax_engine.dart';

/// One product line of the basket. Immutable: every change returns a new line.
///
/// Pricing rule: the unit price of the line UoM is `tier(qty in base units) * factor`, where the tier is chosen by the
/// line quantity in base units (see [PriceEngine]). Switching the UoM or the quantity re-prices the line, unless the
/// salesman typed a price by hand ([priceEdited], only possible with `features.allow_price_edit`).
class BasketLine {
  const BasketLine({
    required this.id,
    required this.productId,
    required this.name,
    this.code = '',
    this.category = '',
    required this.uom,
    required this.uoms,
    required this.qty,
    required this.listPrice,
    this.tiers = const [],
    this.taxes = const [],
    required this.unitPrice,
    this.priceEdited = false,
    this.discountPct = 0,
    this.note = '',
    this.imageUrl = '',
  });

  /// Local key of the line (not sent to the server).
  final String id;
  final int productId;
  final String name;
  final String code;
  final String category;
  final Uom uom;
  final List<Uom> uoms;
  final double qty;

  /// Price of one base unit without any pricelist.
  final double listPrice;
  final List<PriceTier> tiers;

  /// The taxes charged (after the fiscal position).
  final List<TaxDef> taxes;
  final double unitPrice;
  final bool priceEdited;
  final double discountPct;
  final String note;
  final String imageUrl;

  double get qtyBase => qty * uom.factor;

  /// The price the pricelist gives for the current quantity and UoM.
  double get systemPrice => PriceEngine.lineUnitPrice(listPrice: listPrice, tiers: tiers, qty: qty, factor: uom.factor);

  List<int> get taxIds => taxes.map((t) => t.id).toList();
  double get taxPct => taxes.fold(0.0, (a, t) => a + t.amount);

  LineAmounts amounts(int decimals) =>
      TaxEngine.line(qty: qty, unitPrice: unitPrice, discountPct: discountPct, taxes: taxes, decimals: decimals);

  BasketLine copyWith({
    double? qty,
    Uom? uom,
    double? unitPrice,
    bool? priceEdited,
    double? discountPct,
    String? note,
  }) =>
      BasketLine(
        id: id,
        productId: productId,
        name: name,
        code: code,
        category: category,
        uom: uom ?? this.uom,
        uoms: uoms,
        qty: qty ?? this.qty,
        listPrice: listPrice,
        tiers: tiers,
        taxes: taxes,
        unitPrice: unitPrice ?? this.unitPrice,
        priceEdited: priceEdited ?? this.priceEdited,
        discountPct: discountPct ?? this.discountPct,
        note: note ?? this.note,
        imageUrl: imageUrl,
      );

  /// New quantity; the price follows the tier unless it was edited by hand.
  BasketLine withQty(double newQty) {
    final next = copyWith(qty: newQty);
    return priceEdited ? next : next.copyWith(unitPrice: next.systemPrice);
  }

  /// New unit of measure: the quantity stays, the price is recomputed (`tier(qty_base) * factor`).
  BasketLine withUom(Uom newUom) {
    final next = copyWith(uom: newUom);
    return priceEdited ? next.copyWith(priceEdited: false, unitPrice: next.systemPrice) : next.copyWith(unitPrice: next.systemPrice);
  }

  /// A hand-typed price (null or equal to the system price clears the edit).
  BasketLine withPrice(double? price) {
    if (price == null || (price - systemPrice).abs() < 1e-9) return copyWith(priceEdited: false, unitPrice: systemPrice);
    return copyWith(priceEdited: true, unitPrice: price < 0 ? 0 : price);
  }
}

/// The lines of one sale / booking / return in progress.
class Basket {
  const Basket([this.lines = const []]);

  final List<BasketLine> lines;

  bool get isEmpty => lines.isEmpty;
  int get lineCount => lines.length;

  /// Sum of the line quantities (all UoMs mixed: only for the badge on the basket button).
  double get itemCount => lines.fold(0.0, (a, l) => a + l.qty);

  LineAmounts totals(int decimals) => TaxEngine.sum(lines.map((l) => l.amounts(decimals)));

  /// Requested base quantity per product (a product on two lines in two UoMs counts both).
  Map<int, double> get requestedBase {
    final out = <int, double>{};
    for (final l in lines) {
      out[l.productId] = (out[l.productId] ?? 0) + l.qtyBase;
    }
    return out;
  }

  BasketLine? lineFor(int productId, int uomId) {
    for (final l in lines) {
      if (l.productId == productId && l.uom.id == uomId) return l;
    }
    return null;
  }

  /// Adds [line] or, when the product with the same UoM is already there, increases its quantity.
  Basket add(BasketLine line) {
    final existing = lineFor(line.productId, line.uom.id);
    if (existing == null) return Basket([...lines, line]);
    return replace(existing.id, existing.withQty(existing.qty + line.qty));
  }

  Basket replace(String id, BasketLine? line) {
    final out = <BasketLine>[];
    for (final l in lines) {
      if (l.id == id) {
        if (line != null) out.add(line);
      } else {
        out.add(l);
      }
    }
    return Basket(out);
  }

  /// Changes the UoM of a line; when another line of the same product already uses that UoM the two are merged.
  Basket changeUom(String id, Uom uom) {
    final line = lines.firstWhere((l) => l.id == id);
    final other = lineFor(line.productId, uom.id);
    final switched = line.withUom(uom);
    if (other == null || other.id == id) return replace(id, switched);
    return replace(id, null).replace(other.id, other.withQty(other.qty + line.qty));
  }
}
