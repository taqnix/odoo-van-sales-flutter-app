import 'package:taqnix_van_sales_app/core/utils/money.dart';
import 'package:taqnix_van_sales_app/features/sales/domain/pricing.dart';

/// The monetary result of one line (or of a sum of lines), already rounded to the currency decimals.
class LineAmounts {
  /// Creates amounts. [total] must equal [untaxed] + [tax]; [TaxEngine.line] and [TaxEngine.sum] guarantee it.
  const LineAmounts({required this.untaxed, required this.tax, required this.total});

  /// No amounts at all.
  static const zero = LineAmounts(untaxed: 0, tax: 0, total: 0);

  /// Amount without tax.
  final double untaxed;

  /// Tax amount.
  final double tax;

  /// Amount the customer pays: `untaxed + tax`.
  final double total;

  @override
  String toString() => 'LineAmounts(untaxed: $untaxed, tax: $tax, total: $total)';
}

/// Per-line tax computation, identical on the receipt, the basket and the server (round half up per line).
class TaxEngine {
  const TaxEngine._();

  /// Product taxes -> taxes actually charged. Every product tax id is mapped through the [fiscalPosition]
  /// (a key with an empty list removes the tax, a missing key keeps it), unknown ids are dropped, duplicates
  /// are removed and the order of first appearance is kept.
  static List<TaxDef> resolve({
    required List<int> productTaxIds,
    required Map<int, TaxDef> taxesById,
    FiscalPositionDef? fiscalPosition,
  }) {
    final seen = <int>{};
    final out = <TaxDef>[];
    for (final id in productTaxIds) {
      final mapped = fiscalPosition != null && fiscalPosition.taxMap.containsKey(id) ? fiscalPosition.taxMap[id]! : [id];
      for (final target in mapped) {
        if (!seen.add(target)) continue;
        final tax = taxesById[target];
        if (tax != null) out.add(tax);
      }
    }
    return out;
  }

  /// Computes one line. `gross = qty * unitPrice * (1 - discountPct / 100)`.
  ///
  /// * Tax-excluded taxes only: `untaxed = round(gross)`, `tax = round(untaxed * sumPct / 100)`.
  /// * Price-include taxes only: the price already contains the tax, `total = round(gross)`,
  ///   `untaxed = round(total / (1 + sumPct / 100))`, `tax = total - untaxed`.
  /// * Mixed: the included taxes are split out first (as above) to obtain the base [untaxed]; the excluded taxes
  ///   are then charged on that base: `tax = includedTax + round(untaxed * excludedPct / 100)`.
  ///
  /// `total` is always `untaxed + tax`, so there is never a penny of drift. Negative quantities (returns) round
  /// half away from zero, exactly mirroring the positive case.
  static LineAmounts line({
    required double qty,
    required double unitPrice,
    double discountPct = 0,
    required List<TaxDef> taxes,
    required int decimals,
  }) {
    final pct = discountPct.isNaN ? 0.0 : discountPct;
    final gross = qty * unitPrice * (1 - pct / 100);
    var includedPct = 0.0;
    var excludedPct = 0.0;
    for (final t in taxes) {
      if (t.priceInclude) {
        includedPct += t.amount;
      } else {
        excludedPct += t.amount;
      }
    }
    final grossRounded = roundHalfUp(gross, decimals);
    final untaxed = includedPct == 0 ? grossRounded : roundHalfUp(grossRounded / (1 + includedPct / 100), decimals);
    final includedTax = roundHalfUp(grossRounded - untaxed, decimals);
    final excludedTax = excludedPct == 0 ? 0.0 : roundHalfUp(untaxed * excludedPct / 100, decimals);
    final tax = roundHalfUp(includedTax + excludedTax, decimals);
    final total = roundHalfUp(untaxed + tax, decimals);
    return LineAmounts(untaxed: untaxed, tax: tax, total: total);
  }

  /// Sums already rounded lines. The sum is NOT re-rounded line by line from raw values: the receipt total is
  /// exactly the sum of the printed lines. Only floating point noise is removed (to 6 decimals).
  static LineAmounts sum(Iterable<LineAmounts> lines) {
    var u = 0.0;
    var t = 0.0;
    for (final l in lines) {
      u += l.untaxed;
      t += l.tax;
    }
    final untaxed = roundHalfUp(u, 6);
    final tax = roundHalfUp(t, 6);
    return LineAmounts(untaxed: untaxed, tax: tax, total: roundHalfUp(untaxed + tax, 6));
  }
}
