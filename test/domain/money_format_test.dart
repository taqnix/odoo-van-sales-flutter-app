import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/core/utils/money.dart';

void main() {
  test('negative amounts put the sign before the symbol', () {
    const usd = MoneyFormat();
    expect(usd.format(-2), r'-$2.00');
    expect(usd.format(1234.5), r'$1,234.50');
    expect(const MoneyFormat(symbol: 'AED', symbolBefore: false).format(-3.5), '-3.50 AED');
  });
}
