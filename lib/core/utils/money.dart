import 'dart:math' as math;

/// Rounds half away from zero to [decimals] places, immune to binary floating point noise
/// (`roundHalfUp(1.005, 2) == 1.01`, `roundHalfUp(-1.005, 2) == -1.01`).
double roundHalfUp(double value, int decimals) {
  if (value.isNaN || value.isInfinite) return 0;
  final scale = math.pow(10, decimals).toDouble();
  final sign = value < 0 ? -1.0 : 1.0;
  // toStringAsFixed(7) removes representation noise such as 100.49999999999999 before the half is decided.
  final scaled = double.parse((value.abs() * scale).toStringAsFixed(7));
  final rounded = (scaled + 0.5).floorToDouble() / scale;
  final result = sign * rounded;
  return result == 0 ? 0.0 : result;
}

/// The company currency (`config.company.currency`) and how amounts are written. Pure Dart: no locale data is
/// needed, digits are always Latin (`1,234.50`), which is what thermal printers and the receipts use.
class MoneyFormat {
  const MoneyFormat({this.symbol = r'$', this.symbolBefore = true, this.decimals = 2, this.code = ''});

  final String symbol;
  final bool symbolBefore;
  final int decimals;
  final String code;

  factory MoneyFormat.fromJson(Object? raw) {
    final j = raw is Map ? raw : const {};
    final decimals = j['decimals'];
    return MoneyFormat(
      symbol: (j['symbol'] ?? r'$').toString(),
      symbolBefore: (j['position'] ?? 'before').toString() != 'after',
      decimals: (decimals is num ? decimals.round() : int.tryParse('$decimals') ?? 2).clamp(0, 6),
      code: (j['code'] ?? '').toString(),
    );
  }

  /// `1,234.50` (no symbol).
  String number(double value, {int? decimals}) => groupDigits(roundHalfUp(value, decimals ?? this.decimals), decimals ?? this.decimals);

  /// `$1,234.50` / `1,234.50 AED`.
  String format(double value) {
    final n = number(value);
    if (symbolBefore && n.startsWith('-')) return '-$symbol${n.substring(1)}';
    return symbolBefore ? '$symbol$n' : '$n $symbol';
  }

  /// A unit price: at least [decimals] places, up to `decimals + 2` when the price needs them (`0.125`, `1.2`).
  String price(double value) {
    final rounded = roundHalfUp(value, decimals + 2);
    var places = decimals;
    while (places < decimals + 2 && roundHalfUp(rounded, places) != rounded) {
      places++;
    }
    return number(rounded, decimals: places);
  }

  /// `1,234.5` for quantities (up to 3 places, no trailing zeros).
  static String qty(double value) {
    final r = roundHalfUp(value, 3);
    if (r == r.roundToDouble()) return groupDigits(r, 0);
    var s = r.toStringAsFixed(3);
    while (s.endsWith('0')) {
      s = s.substring(0, s.length - 1);
    }
    final parts = s.split('.');
    return '${_group(parts[0])}.${parts[1]}';
  }

  /// `1234567.5` -> `1,234,567.50` for [decimals] = 2.
  static String groupDigits(double value, int decimals) {
    final negative = value < 0;
    final fixed = value.abs().toStringAsFixed(decimals);
    final parts = fixed.split('.');
    final head = _group(parts[0]);
    final text = parts.length > 1 ? '$head.${parts[1]}' : head;
    final isZero = double.parse(fixed) == 0;
    return negative && !isZero ? '-$text' : text;
  }

  static String _group(String digits) {
    final b = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) b.write(',');
      b.write(digits[i]);
    }
    return b.toString();
  }

  @override
  bool operator ==(Object other) =>
      other is MoneyFormat && other.symbol == symbol && other.symbolBefore == symbolBefore && other.decimals == decimals && other.code == code;

  @override
  int get hashCode => Object.hash(symbol, symbolBefore, decimals, code);
}
