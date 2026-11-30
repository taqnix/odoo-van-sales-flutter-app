import 'package:taqnix_van_sales_app/core/utils/money.dart';

/// A product the basket asks more of than the van holds.
class StockShortage {
  /// Creates a shortage.
  const StockShortage({required this.productId, required this.requestedBase, required this.availableBase});

  /// The product.
  final int productId;

  /// Requested quantity in BASE units (all lines of the product, any UoM).
  final double requestedBase;

  /// Quantity available in BASE units.
  final double availableBase;

  /// How many base units are missing: `requested - max(available, 0)`.
  double get missingBase => roundHalfUp(requestedBase - (availableBase > 0 ? availableBase : 0), 6);
}

/// Badge level of a stock quantity.
enum StockLevel {
  /// Nothing (or less) left.
  zero,

  /// At or below the low threshold.
  low,

  /// Plenty.
  ok,
}

/// Van stock arithmetic, always in BASE units.
class StockMath {
  const StockMath._();

  static const double _eps = 1e-9;

  /// Live van stock in BASE units = server [snapshot] - pending (unsynced) sales/deliveries + pending resellable
  /// returns + pending accepted loads. Never mutates the snapshot. Damaged and expired returns are NOT added: the
  /// caller passes only the resellable quantities. The result is not clamped (a negative value exposes an
  /// inconsistency) but floating point noise is removed.
  static double available({
    required double snapshot,
    double pendingSalesBase = 0,
    double pendingResellableReturnsBase = 0,
    double pendingLoadsBase = 0,
  }) {
    return roundHalfUp(snapshot - pendingSalesBase + pendingResellableReturnsBase + pendingLoadsBase, 6);
  }

  /// [requestedBase] is the base quantity per product (all basket lines of a product, any UoM, already summed);
  /// [availableBase] the live stock per product. A van sale may never exceed the stock (negative stock is refused):
  /// `requested > available + 1e-9` is a shortage. Products with no known stock count as 0 available. Requests <= 0
  /// are ignored. The result is ordered by product id.
  static List<StockShortage> shortages({required Map<int, double> requestedBase, required Map<int, double> availableBase}) {
    final out = <StockShortage>[];
    for (final e in requestedBase.entries) {
      if (e.value <= _eps) continue;
      final avail = availableBase[e.key] ?? 0;
      if (e.value > avail + _eps) {
        out.add(StockShortage(productId: e.key, requestedBase: e.value, availableBase: avail));
      }
    }
    out.sort((a, b) => a.productId.compareTo(b.productId));
    return out;
  }

  /// Base quantity of a basket line: `qty * factor` (the UoM factor).
  static double toBase(double qty, double factor) => roundHalfUp(qty * factor, 6);

  /// Largest quantity of a UoM that still fits in [availableBase]. Integer UoMs (default): `floor(available /
  /// factor)`. With [allowFraction] the result is floored to 3 decimals. Never negative; a non-positive factor or
  /// stock gives 0.
  static double maxQty({required double availableBase, required double factor, bool allowFraction = false}) {
    if (availableBase <= 0 || factor <= 0) return 0;
    final raw = availableBase / factor;
    if (!allowFraction) return (raw + _eps).floorToDouble();
    return ((raw + _eps) * 1000).floorToDouble() / 1000;
  }

  /// Stock badge: [StockLevel.zero] for <= 0, [StockLevel.low] for <= [lowThreshold], otherwise [StockLevel.ok].
  static StockLevel level(double availableBase, {double lowThreshold = 10}) {
    if (availableBase <= _eps) return StockLevel.zero;
    if (availableBase <= lowThreshold + _eps) return StockLevel.low;
    return StockLevel.ok;
  }
}
