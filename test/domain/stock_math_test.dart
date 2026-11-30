import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/stock/domain/stock_math.dart';

void main() {
  group('StockMath.available', () {
    test('snapshot only', () {
      expect(StockMath.available(snapshot: 214), 214);
    });
    test('pending sales are subtracted', () {
      expect(StockMath.available(snapshot: 214, pendingSalesBase: 14), 200);
    });
    test('resellable returns and accepted loads are added', () {
      expect(StockMath.available(snapshot: 100, pendingSalesBase: 30, pendingResellableReturnsBase: 5, pendingLoadsBase: 240), 315);
    });
    test('damaged returns are excluded because the caller passes only resellable quantities', () {
      const returns = {'resellable': 4.0, 'damaged': 6.0};
      expect(StockMath.available(snapshot: 10, pendingResellableReturnsBase: returns['resellable']!), 14);
    });
    test('removes floating point noise', () {
      expect(StockMath.available(snapshot: 0.3, pendingSalesBase: 0.1, pendingLoadsBase: 0.2), 0.4);
    });
    test('can go negative (inconsistency stays visible)', () {
      expect(StockMath.available(snapshot: 5, pendingSalesBase: 8), -3);
    });
  });

  group('StockMath.toBase / maxQty', () {
    test('toBase multiplies by the factor', () {
      expect(StockMath.toBase(3, 24), 72);
      expect(StockMath.toBase(0.5, 24), 12);
      expect(StockMath.toBase(1, 1), 1);
    });
    test('maxQty floors for integer UoMs', () {
      expect(StockMath.maxQty(availableBase: 100, factor: 24), 4);
      expect(StockMath.maxQty(availableBase: 96, factor: 24), 4);
      expect(StockMath.maxQty(availableBase: 95, factor: 24), 3);
      expect(StockMath.maxQty(availableBase: 23, factor: 24), 0);
      expect(StockMath.maxQty(availableBase: 7, factor: 1), 7);
    });
    test('maxQty with fractions floors to 3 decimals', () {
      expect(StockMath.maxQty(availableBase: 100, factor: 24, allowFraction: true), 4.166);
      expect(StockMath.maxQty(availableBase: 12, factor: 24, allowFraction: true), 0.5);
    });
    test('maxQty edge cases', () {
      expect(StockMath.maxQty(availableBase: 0, factor: 24), 0);
      expect(StockMath.maxQty(availableBase: -5, factor: 1), 0);
      expect(StockMath.maxQty(availableBase: 10, factor: 0), 0);
      expect(StockMath.maxQty(availableBase: 0.3 * 10, factor: 0.1), 30);
    });
  });

  group('StockMath.shortages', () {
    test('no shortage when stock covers the request', () {
      expect(StockMath.shortages(requestedBase: {1: 10, 2: 5}, availableBase: {1: 10, 2: 6}), isEmpty);
    });
    test('requesting exactly the stock is fine', () {
      expect(StockMath.shortages(requestedBase: {1: 214}, availableBase: {1: 214}), isEmpty);
    });
    test('negative stock refusal: one over is a shortage', () {
      final s = StockMath.shortages(requestedBase: {1: 11}, availableBase: {1: 10});
      expect(s.length, 1);
      expect(s.single.productId, 1);
      expect(s.single.requestedBase, 11);
      expect(s.single.availableBase, 10);
      expect(s.single.missingBase, 1);
    });
    test('unknown product counts as zero stock', () {
      final s = StockMath.shortages(requestedBase: {7: 3}, availableBase: const {});
      expect(s.single.availableBase, 0);
      expect(s.single.missingBase, 3);
    });
    test('zero stock refuses any quantity', () {
      expect(StockMath.shortages(requestedBase: {1: 1}, availableBase: {1: 0}).length, 1);
    });
    test('negative stock missing is the full request', () {
      final s = StockMath.shortages(requestedBase: {1: 4}, availableBase: {1: -2});
      expect(s.single.missingBase, 4);
    });
    test('zero or negative requests are ignored', () {
      expect(StockMath.shortages(requestedBase: {1: 0, 2: -3}, availableBase: const {}), isEmpty);
    });
    test('results are ordered by product id', () {
      final s = StockMath.shortages(requestedBase: {9: 5, 2: 5, 5: 5}, availableBase: const {});
      expect(s.map((x) => x.productId), [2, 5, 9]);
    });
    test('float noise does not create a shortage', () {
      expect(StockMath.shortages(requestedBase: {1: 0.1 + 0.2}, availableBase: {1: 0.3}), isEmpty);
    });
    test('lines of the same product in several UoMs are summed by the caller', () {
      // 2 cases of 24 + 30 loose units = 78 base units against 77 available
      final requested = <int, double>{};
      for (final line in [(1, 2.0, 24.0), (1, 30.0, 1.0)]) {
        requested[line.$1] = (requested[line.$1] ?? 0) + StockMath.toBase(line.$2, line.$3);
      }
      expect(requested[1], 78);
      final s = StockMath.shortages(requestedBase: requested, availableBase: {1: 77});
      expect(s.single.missingBase, 1);
      // each line alone fits
      expect(StockMath.shortages(requestedBase: {1: 48}, availableBase: {1: 77}), isEmpty);
      expect(StockMath.shortages(requestedBase: {1: 30}, availableBase: {1: 77}), isEmpty);
    });
    test('live availability drives the refusal', () {
      final avail = StockMath.available(snapshot: 50, pendingSalesBase: 45, pendingLoadsBase: 0);
      expect(StockMath.shortages(requestedBase: {1: 6}, availableBase: {1: avail}).length, 1);
      final withLoad = StockMath.available(snapshot: 50, pendingSalesBase: 45, pendingLoadsBase: 24);
      expect(StockMath.shortages(requestedBase: {1: 6}, availableBase: {1: withLoad}), isEmpty);
    });
  });

  group('StockMath.level', () {
    test('zero', () {
      expect(StockMath.level(0), StockLevel.zero);
      expect(StockMath.level(-4), StockLevel.zero);
    });
    test('low boundary inclusive', () {
      expect(StockMath.level(0.5), StockLevel.low);
      expect(StockMath.level(10), StockLevel.low);
      expect(StockMath.level(10.01), StockLevel.ok);
    });
    test('custom threshold', () {
      expect(StockMath.level(20, lowThreshold: 25), StockLevel.low);
      expect(StockMath.level(26, lowThreshold: 25), StockLevel.ok);
    });
  });
}
