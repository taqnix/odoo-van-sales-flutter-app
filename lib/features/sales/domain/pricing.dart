import 'package:taqnix_van_sales_app/core/utils/money.dart';

/// A unit of measure of a product (`product.uoms[]` of the API). The base unit has factor 1.
class Uom {
  /// Creates a unit of measure.
  const Uom({required this.id, required this.name, required this.factor, this.barcode});

  /// Odoo id of the UoM.
  final int id;

  /// Display name ("Units", "Case of 24").
  final String name;

  /// How many BASE units one of this UoM contains (the base unit itself is 1).
  final double factor;

  /// Barcode that adds this UoM to the basket when scanned (null when it has none).
  final String? barcode;
}

/// One step of a price list: from [minQty] base units upwards the price per BASE unit is [price].
class PriceTier {
  /// Creates a tier. [minQty] is in base units, [price] is per base unit.
  const PriceTier(this.minQty, this.price);

  /// Minimum quantity (in BASE units, inclusive) from which [price] applies.
  final double minQty;

  /// Price per BASE unit.
  final double price;
}

/// A percentage tax of the company (`taxes[]` of the API).
class TaxDef {
  /// Creates a tax definition.
  const TaxDef({required this.id, required this.name, required this.amount, this.priceInclude = false});

  /// Odoo id of the tax.
  final int id;

  /// Display name ("VAT 5%").
  final String name;

  /// The percentage: 5.0 means 5 %.
  final double amount;

  /// True when unit prices already contain this tax (tax-included pricing).
  final bool priceInclude;
}

/// A fiscal position (`fiscal_positions[]` of the API) that remaps the taxes of a product for a partner.
class FiscalPositionDef {
  /// Creates a fiscal position.
  const FiscalPositionDef({required this.id, required this.name, this.taxMap = const {}});

  /// Odoo id of the fiscal position.
  final int id;

  /// Display name ("Exempt").
  final String name;

  /// Source tax id -> replacement tax ids. An empty list removes the tax; taxes that are not keys stay unchanged.
  final Map<int, List<int>> taxMap;
}

/// Price list evaluation. Prices are always stored per BASE unit and scaled by the UoM factor for the line.
class PriceEngine {
  const PriceEngine._();

  /// Base-unit price for a quantity expressed in BASE units: the tier with the greatest `minQty <= qtyBase`
  /// (boundary inclusive). Tiers may come unsorted. Below the first tier, or with no tiers, the [listPrice] applies.
  /// A quantity <= 0 (or NaN) is treated as 1: the price shown for the first unit before a quantity is typed.
  static double tierPrice({required double listPrice, required List<PriceTier> tiers, required double qtyBase}) {
    final q = (qtyBase.isNaN || qtyBase <= 0) ? 1.0 : qtyBase;
    PriceTier? best;
    for (final t in tiers) {
      if (t.minQty <= q + 1e-9 && (best == null || t.minQty > best.minQty)) best = t;
    }
    return best?.price ?? listPrice;
  }

  /// Price of ONE line UoM: `tierPrice(qtyBase = qty * factor) * factor`, rounded half up to [priceDecimals].
  /// Switching a line from 24 units to 1 case therefore keeps the tier of 24 base units and multiplies by 24.
  static double lineUnitPrice({
    required double listPrice,
    required List<PriceTier> tiers,
    required double qty,
    required double factor,
    int priceDecimals = 4,
  }) {
    final f = factor > 0 ? factor : 1.0;
    final base = tierPrice(listPrice: listPrice, tiers: tiers, qtyBase: qty * f);
    return roundHalfUp(base * f, priceDecimals);
  }
}

/// Discount limits (`features.max_discount_pct`).
class DiscountPolicy {
  const DiscountPolicy._();

  /// Clamps [pct] into `[0, maxPct]`; NaN becomes 0. A negative [maxPct] means no discount is allowed at all.
  static double clamp(double pct, double maxPct) {
    if (pct.isNaN) return 0;
    final max = maxPct.isNaN || maxPct < 0 ? 0.0 : maxPct;
    if (pct < 0) return 0;
    if (pct > max) return max;
    return pct;
  }

  /// True when `0 <= pct <= maxPct` (with a 1e-9 tolerance for floating point noise).
  static bool isAllowed(double pct, double maxPct) {
    if (pct.isNaN || maxPct.isNaN) return false;
    return pct >= -1e-9 && pct <= maxPct + 1e-9;
  }
}
