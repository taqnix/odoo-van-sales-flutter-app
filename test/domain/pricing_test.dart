import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/sales/domain/pricing.dart';

void main() {
  const tiers = [PriceTier(1, 1.25), PriceTier(10, 1.2), PriceTier(100, 1.1)];

  group('PriceEngine.tierPrice', () {
    test('picks the tier at exactly minQty (boundary inclusive)', () {
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: 10), 1.2);
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: 100), 1.1);
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: 1), 1.25);
    });

    test('just below a boundary keeps the previous tier', () {
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: 9), 1.25);
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: 9.999), 1.25);
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: 99), 1.2);
    });

    test('above the last tier keeps the last tier', () {
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: 100000), 1.1);
    });

    test('below the first tier falls back to the list price', () {
      const later = [PriceTier(5, 1.5), PriceTier(20, 1.4)];
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: later, qtyBase: 4), 2);
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: later, qtyBase: 5), 1.5);
    });

    test('no tiers gives the list price', () {
      expect(PriceEngine.tierPrice(listPrice: 3.5, tiers: const [], qtyBase: 50), 3.5);
    });

    test('unsorted tiers give the same answer as sorted ones', () {
      const unsorted = [PriceTier(100, 1.1), PriceTier(1, 1.25), PriceTier(10, 1.2)];
      for (final q in [1.0, 5.0, 10.0, 11.0, 99.0, 100.0, 500.0]) {
        expect(PriceEngine.tierPrice(listPrice: 2, tiers: unsorted, qtyBase: q), PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: q));
      }
    });

    test('does not reorder the caller list', () {
      final list = [const PriceTier(100, 1.1), const PriceTier(1, 1.25)];
      PriceEngine.tierPrice(listPrice: 2, tiers: list, qtyBase: 5);
      expect(list.first.minQty, 100);
    });

    test('zero, negative and NaN quantity are priced as the first unit', () {
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: 0), 1.25);
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: -5), 1.25);
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: double.nan), 1.25);
      const later = [PriceTier(5, 1.5)];
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: later, qtyBase: 0), 2);
    });

    test('a fractional quantity below the first tier uses the list price', () {
      expect(PriceEngine.tierPrice(listPrice: 2, tiers: tiers, qtyBase: 0.5), 2);
    });
  });

  group('PriceEngine.lineUnitPrice', () {
    test('base unit equals the tier price', () {
      expect(PriceEngine.lineUnitPrice(listPrice: 2, tiers: tiers, qty: 10, factor: 1), 1.2);
    });

    test('1 case of 24 uses the tier of 24 base units times 24', () {
      // 24 base units -> tier 10 (1.2) -> 28.8 per case
      expect(PriceEngine.lineUnitPrice(listPrice: 2, tiers: tiers, qty: 1, factor: 24), 28.8);
    });

    test('switching 24 units to 1 case re-prices from 1.2 to 28.8', () {
      final asUnits = PriceEngine.lineUnitPrice(listPrice: 2, tiers: tiers, qty: 24, factor: 1);
      final asCase = PriceEngine.lineUnitPrice(listPrice: 2, tiers: tiers, qty: 1, factor: 24);
      expect(asUnits, 1.2);
      expect(asCase, 28.8);
      expect(24 * asUnits, closeTo(1 * asCase, 1e-9));
    });

    test('100 units base vs 4 cases + 4 units', () {
      // 100 base units: tier 100 -> 1.1 per unit
      expect(PriceEngine.lineUnitPrice(listPrice: 2, tiers: tiers, qty: 100, factor: 1), 1.1);
      // 4 cases = 96 base units -> tier 10 -> 1.2 * 24 = 28.8 per case
      expect(PriceEngine.lineUnitPrice(listPrice: 2, tiers: tiers, qty: 4, factor: 24), 28.8);
      // 4 loose units on their own -> tier 1 -> 1.25
      expect(PriceEngine.lineUnitPrice(listPrice: 2, tiers: tiers, qty: 4, factor: 1), 1.25);
    });

    test('5 cases = 120 base units reaches the 100 tier', () {
      expect(PriceEngine.lineUnitPrice(listPrice: 2, tiers: tiers, qty: 5, factor: 24), 26.4);
    });

    test('rounds half up to the price decimals', () {
      const t = [PriceTier(1, 0.33333)];
      expect(PriceEngine.lineUnitPrice(listPrice: 1, tiers: t, qty: 1, factor: 12), 4.0);
      expect(PriceEngine.lineUnitPrice(listPrice: 1, tiers: t, qty: 1, factor: 7), 2.3333);
      expect(PriceEngine.lineUnitPrice(listPrice: 1, tiers: t, qty: 1, factor: 7, priceDecimals: 2), 2.33);
    });

    test('1.00005 per unit rounds up at 4 decimals', () {
      const t = [PriceTier(1, 1.00005)];
      expect(PriceEngine.lineUnitPrice(listPrice: 1, tiers: t, qty: 1, factor: 1), 1.0001);
    });

    test('no tiers: list price times factor', () {
      expect(PriceEngine.lineUnitPrice(listPrice: 1.25, tiers: const [], qty: 3, factor: 24), 30);
    });

    test('zero quantity is priced as one unit of the UoM', () {
      expect(PriceEngine.lineUnitPrice(listPrice: 2, tiers: tiers, qty: 0, factor: 24), 30);
    });

    test('invalid factor falls back to 1', () {
      expect(PriceEngine.lineUnitPrice(listPrice: 2, tiers: const [], qty: 1, factor: 0), 2);
    });
  });

  group('DiscountPolicy', () {
    test('clamp keeps values inside the range', () {
      expect(DiscountPolicy.clamp(3, 5), 3);
      expect(DiscountPolicy.clamp(5, 5), 5);
      expect(DiscountPolicy.clamp(7.5, 5), 5);
      expect(DiscountPolicy.clamp(-2, 5), 0);
      expect(DiscountPolicy.clamp(0, 5), 0);
    });

    test('clamp turns NaN into 0 and a zero max forbids discounts', () {
      expect(DiscountPolicy.clamp(double.nan, 5), 0);
      expect(DiscountPolicy.clamp(10, 0), 0);
      expect(DiscountPolicy.clamp(10, -1), 0);
    });

    test('isAllowed is inclusive with tolerance', () {
      expect(DiscountPolicy.isAllowed(0, 5), isTrue);
      expect(DiscountPolicy.isAllowed(5, 5), isTrue);
      expect(DiscountPolicy.isAllowed(5.0000000001, 5), isTrue);
      expect(DiscountPolicy.isAllowed(5.01, 5), isFalse);
      expect(DiscountPolicy.isAllowed(-0.5, 5), isFalse);
      expect(DiscountPolicy.isAllowed(double.nan, 5), isFalse);
      expect(DiscountPolicy.isAllowed(1, 0), isFalse);
    });
  });

  test('FiscalPositionDef defaults to an empty map', () {
    const fp = FiscalPositionDef(id: 1, name: 'x');
    expect(fp.taxMap, isEmpty);
  });
}
