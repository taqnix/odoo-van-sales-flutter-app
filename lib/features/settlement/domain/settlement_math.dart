import 'package:taqnix_van_sales_app/core/utils/money.dart';

/// How a money movement of the day was settled.
enum MoneyKind {
  /// Notes and coins in the salesman's hand.
  cash,

  /// Card / UPI QR / bank transfer: already in the bank, not in the cash box.
  digital,

  /// Post-dated check: a paper in the box, not cash.
  pdc,

  /// Left unpaid (on account).
  credit,
}

/// One money movement of the day.
class DayMoneyEntry {
  /// Creates an entry.
  const DayMoneyEntry(this.kind, this.amount);

  /// The way the money moved.
  final MoneyKind kind;

  /// > 0: money received (or given on credit); < 0: money paid out (cash refunds).
  final double amount;
}

/// The day's money by kind.
class DaySummary {
  /// Creates a summary.
  const DaySummary({this.cash = 0, this.digital = 0, this.pdc = 0, this.credit = 0, this.cashRefunds = 0});

  /// Cash received.
  final double cash;

  /// Digital payments received (not part of the cash box).
  final double digital;

  /// Post-dated checks received (not part of the cash box).
  final double pdc;

  /// Amount given on credit.
  final double credit;

  /// Cash paid out to customers, as a POSITIVE number.
  final double cashRefunds;

  /// Cash the salesman must hand over: cash received minus cash refunds. PDC and digital are excluded.
  double get expectedCash => roundHalfUp(cash - cashRefunds, 6);

  /// Everything collected: cash + digital + pdc (credit was not collected).
  double get collectedTotal => roundHalfUp(cash + digital + pdc, 6);
}

/// One product line of the end-of-day van count.
class CountLine {
  /// Creates a count line.
  const CountLine({
    required this.productId,
    required this.name,
    required this.expectedBase,
    required this.countedBase,
    this.unitValue = 0,
  });

  /// The product.
  final int productId;

  /// Product name.
  final String name;

  /// Quantity the system expects in the van (BASE units).
  final double expectedBase;

  /// Quantity the salesman counted (BASE units).
  final double countedBase;

  /// Value of one base unit (cost or price) used to value the difference.
  final double unitValue;
}

/// The difference of one counted product.
class StockVarianceLine {
  /// Creates a variance line; [decimals] is the currency precision used to value the difference.
  const StockVarianceLine({
    required this.productId,
    required this.name,
    required this.expectedBase,
    required this.countedBase,
    this.unitValue = 0,
    this.decimals = 2,
  });

  /// The product.
  final int productId;

  /// Product name.
  final String name;

  /// Expected base quantity.
  final double expectedBase;

  /// Counted base quantity.
  final double countedBase;

  /// Value of one base unit.
  final double unitValue;

  /// Currency decimals for [diffValue].
  final int decimals;

  /// Counted minus expected (negative: short).
  double get diffBase => roundHalfUp(countedBase - expectedBase, 6);

  /// [diffBase] times [unitValue], rounded (negative: short).
  double get diffValue => roundHalfUp(diffBase * unitValue, decimals);

  /// True when less was counted than expected.
  bool get isShort => diffBase < 0;
}

/// The whole count, reduced to the lines that matter.
class StockVarianceSummary {
  /// Creates a summary.
  const StockVarianceSummary({
    required this.lines,
    required this.shortValue,
    required this.overValue,
    required this.netValue,
    required this.shortUnits,
    required this.overUnits,
  });

  /// Only the lines with a difference, sorted by absolute value of the difference, largest first.
  final List<StockVarianceLine> lines;

  /// Total value missing (a positive number).
  final double shortValue;

  /// Total value in excess (a positive number).
  final double overValue;

  /// `overValue - shortValue`: negative when the van is short overall.
  final double netValue;

  /// Missing base units (rounded per line to whole units, positive).
  final int shortUnits;

  /// Surplus base units (rounded per line to whole units, positive).
  final int overUnits;
}

/// End-of-day arithmetic.
class SettlementMath {
  const SettlementMath._();

  static const double _eps = 1e-9;

  /// Sums the day's [entries]. PDC is NOT cash and digital is not cash: only `cash` entries count towards
  /// `expectedCash`. A negative cash entry is a refund (added to `cashRefunds` as a positive number). Negative
  /// entries of the other kinds reduce that kind. Everything is rounded to [decimals].
  static DaySummary summarize(Iterable<DayMoneyEntry> entries, {int decimals = 2}) {
    var cash = 0.0, digital = 0.0, pdc = 0.0, credit = 0.0, refunds = 0.0;
    for (final e in entries) {
      if (e.amount.isNaN || e.amount.isInfinite) continue;
      switch (e.kind) {
        case MoneyKind.cash:
          if (e.amount < 0) {
            refunds += -e.amount;
          } else {
            cash += e.amount;
          }
        case MoneyKind.digital:
          digital += e.amount;
        case MoneyKind.pdc:
          pdc += e.amount;
        case MoneyKind.credit:
          credit += e.amount;
      }
    }
    return DaySummary(
      cash: roundHalfUp(cash, decimals),
      digital: roundHalfUp(digital, decimals),
      pdc: roundHalfUp(pdc, decimals),
      credit: roundHalfUp(credit, decimals),
      cashRefunds: roundHalfUp(refunds, decimals),
    );
  }

  /// `declared - expected`: negative when the salesman hands in less than expected.
  static double cashVariance({required double expected, required double declared, int decimals = 2}) =>
      roundHalfUp(declared - expected, decimals);

  /// True when `|variance| <= tolerance` (plus 1e-9 for floating point noise).
  static bool cashWithinTolerance(double variance, double tolerance) => variance.abs() <= tolerance + _eps;

  /// Cash count by denomination: `{'100': 3, '0.5': 4}` -> 3 * 100 + 4 * 0.5. Keys that are not a positive number
  /// and counts <= 0 are ignored.
  static double denominationsTotal(Map<String, int> counts, {int decimals = 2}) {
    var total = 0.0;
    for (final e in counts.entries) {
      final value = double.tryParse(e.key.trim());
      if (value == null || value.isNaN || value.isInfinite || value <= 0 || e.value <= 0) continue;
      total += value * e.value;
    }
    return roundHalfUp(total, decimals);
  }

  /// Compares the count with the expectation. Lines without a difference are dropped; the rest is sorted by
  /// `|diffValue|` (then `|diffBase|`, then name). `shortUnits`/`overUnits` round each line's difference to whole
  /// base units.
  static StockVarianceSummary stockVariance(Iterable<CountLine> lines, {int decimals = 2}) {
    final out = <StockVarianceLine>[];
    for (final l in lines) {
      final v = StockVarianceLine(
        productId: l.productId,
        name: l.name,
        expectedBase: l.expectedBase,
        countedBase: l.countedBase,
        unitValue: l.unitValue,
        decimals: decimals,
      );
      if (v.diffBase.abs() > _eps) out.add(v);
    }
    out.sort((a, b) {
      final byValue = b.diffValue.abs().compareTo(a.diffValue.abs());
      if (byValue != 0) return byValue;
      final byQty = b.diffBase.abs().compareTo(a.diffBase.abs());
      if (byQty != 0) return byQty;
      return a.name.compareTo(b.name);
    });
    var shortValue = 0.0, overValue = 0.0;
    var shortUnits = 0, overUnits = 0;
    for (final v in out) {
      final units = v.diffBase.abs().round();
      if (v.isShort) {
        shortValue += v.diffValue.abs();
        shortUnits += units;
      } else {
        overValue += v.diffValue.abs();
        overUnits += units;
      }
    }
    final sv = roundHalfUp(shortValue, decimals);
    final ov = roundHalfUp(overValue, decimals);
    return StockVarianceSummary(
      lines: List.unmodifiable(out),
      shortValue: sv,
      overValue: ov,
      netValue: roundHalfUp(ov - sv, decimals),
      shortUnits: shortUnits,
      overUnits: overUnits,
    );
  }

  /// `settlement.stock_tolerance_pct`: a line is within tolerance when `|diffBase| <= expectedBase * pct / 100`
  /// (plus 1e-9). With a tolerance of 0 only exact counts pass.
  static bool stockWithinTolerance(StockVarianceLine line, double tolerancePct) {
    final expected = line.expectedBase > 0 ? line.expectedBase : 0.0;
    return line.diffBase.abs() <= expected * tolerancePct / 100 + _eps;
  }
}
