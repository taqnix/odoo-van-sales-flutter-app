import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/settlement/domain/settlement_math.dart';

void main() {
  group('SettlementMath.summarize', () {
    test('empty day', () {
      final s = SettlementMath.summarize(const []);
      expect(s.cash, 0);
      expect(s.expectedCash, 0);
      expect(s.collectedTotal, 0);
    });

    test('PDC and digital are not counted as cash', () {
      final s = SettlementMath.summarize(const [
        DayMoneyEntry(MoneyKind.cash, 300),
        DayMoneyEntry(MoneyKind.digital, 120),
        DayMoneyEntry(MoneyKind.pdc, 500),
        DayMoneyEntry(MoneyKind.credit, 80),
      ]);
      expect(s.cash, 300);
      expect(s.digital, 120);
      expect(s.pdc, 500);
      expect(s.credit, 80);
      expect(s.expectedCash, 300);
      expect(s.collectedTotal, 920);
    });

    test('cash refunds subtract from the expected cash', () {
      final s = SettlementMath.summarize(const [
        DayMoneyEntry(MoneyKind.cash, 500),
        DayMoneyEntry(MoneyKind.cash, -45.5),
        DayMoneyEntry(MoneyKind.cash, -4.5),
      ]);
      expect(s.cash, 500);
      expect(s.cashRefunds, 50);
      expect(s.expectedCash, 450);
    });

    test('refunds larger than receipts give negative expected cash', () {
      final s = SettlementMath.summarize(const [DayMoneyEntry(MoneyKind.cash, -20)]);
      expect(s.expectedCash, -20);
      expect(s.cashRefunds, 20);
    });

    test('negative non-cash entries never touch the cash box', () {
      final s = SettlementMath.summarize(const [
        DayMoneyEntry(MoneyKind.cash, 100),
        DayMoneyEntry(MoneyKind.digital, 50),
        DayMoneyEntry(MoneyKind.digital, -20),
        DayMoneyEntry(MoneyKind.pdc, -10),
      ]);
      expect(s.digital, 30);
      expect(s.pdc, -10);
      expect(s.cashRefunds, 0);
      expect(s.expectedCash, 100);
    });

    test('rounds to the decimals and removes float noise', () {
      final s = SettlementMath.summarize(const [
        DayMoneyEntry(MoneyKind.cash, 0.1),
        DayMoneyEntry(MoneyKind.cash, 0.2),
        DayMoneyEntry(MoneyKind.cash, 1.005),
      ]);
      expect(s.cash, 1.31);
      expect(s.expectedCash, 1.31);
      final s0 = SettlementMath.summarize(const [DayMoneyEntry(MoneyKind.cash, 10.5)], decimals: 0);
      expect(s0.cash, 11);
    });

    test('NaN entries are ignored', () {
      final s = SettlementMath.summarize([const DayMoneyEntry(MoneyKind.cash, 5), DayMoneyEntry(MoneyKind.cash, double.nan)]);
      expect(s.cash, 5);
    });

    test('works on any iterable', () {
      final s = SettlementMath.summarize([1, 2, 3].map((i) => DayMoneyEntry(MoneyKind.cash, i * 10.0)));
      expect(s.cash, 60);
    });
  });

  group('cash variance and tolerance', () {
    test('variance is declared - expected', () {
      expect(SettlementMath.cashVariance(expected: 450, declared: 449), -1);
      expect(SettlementMath.cashVariance(expected: 450, declared: 452.5), 2.5);
      expect(SettlementMath.cashVariance(expected: 450, declared: 450), 0);
    });
    test('variance is rounded', () {
      expect(SettlementMath.cashVariance(expected: 0.1, declared: 0.3), 0.2);
      expect(SettlementMath.cashVariance(expected: 0, declared: 1.005), 1.01);
    });
    test('tolerance is symmetric and inclusive', () {
      expect(SettlementMath.cashWithinTolerance(1, 1), isTrue);
      expect(SettlementMath.cashWithinTolerance(-1, 1), isTrue);
      expect(SettlementMath.cashWithinTolerance(1.01, 1), isFalse);
      expect(SettlementMath.cashWithinTolerance(-1.01, 1), isFalse);
      expect(SettlementMath.cashWithinTolerance(0, 0), isTrue);
      expect(SettlementMath.cashWithinTolerance(0.01, 0), isFalse);
    });
  });

  group('denominationsTotal', () {
    test('adds notes and coins', () {
      expect(SettlementMath.denominationsTotal({'100': 3, '0.5': 4}), 302);
      expect(SettlementMath.denominationsTotal({'50': 2, '10': 1, '0.25': 3}), 110.75);
    });
    test('invalid keys and counts are ignored', () {
      expect(SettlementMath.denominationsTotal({'abc': 5, '': 2, '-10': 3, '0': 4, '20': 2, '5': -3, '1': 0}), 40);
    });
    test('empty', () {
      expect(SettlementMath.denominationsTotal(const {}), 0);
    });
    test('keys with spaces are trimmed', () {
      expect(SettlementMath.denominationsTotal({' 5 ': 2}), 10);
    });
    test('rounds to the decimals', () {
      expect(SettlementMath.denominationsTotal({'0.333': 1}), 0.33);
      expect(SettlementMath.denominationsTotal({'0.333': 1}, decimals: 3), 0.333);
    });
  });

  group('stock variance', () {
    const lines = [
      CountLine(productId: 1, name: 'Water', expectedBase: 100, countedBase: 96, unitValue: 1.25),
      CountLine(productId: 2, name: 'Cola', expectedBase: 50, countedBase: 50, unitValue: 2),
      CountLine(productId: 3, name: 'Juice', expectedBase: 20, countedBase: 22, unitValue: 5),
      CountLine(productId: 4, name: 'Milk', expectedBase: 10, countedBase: 4, unitValue: 4),
      CountLine(productId: 5, name: 'Gum', expectedBase: 30, countedBase: 27, unitValue: 0),
    ];

    test('drops exact lines and sorts by absolute value descending', () {
      final s = SettlementMath.stockVariance(lines);
      expect(s.lines.map((l) => l.productId), [4, 3, 1, 5]);
    });

    test('totals', () {
      final s = SettlementMath.stockVariance(lines);
      // short: water 4 * 1.25 = 5 ; milk 6 * 4 = 24 ; gum 0 -> 29 ; over: juice 2 * 5 = 10
      expect(s.shortValue, 29);
      expect(s.overValue, 10);
      expect(s.netValue, -19);
      expect(s.shortUnits, 13);
      expect(s.overUnits, 2);
    });

    test('line values and signs', () {
      final s = SettlementMath.stockVariance(lines);
      final water = s.lines.firstWhere((l) => l.productId == 1);
      expect(water.diffBase, -4);
      expect(water.diffValue, -5);
      expect(water.isShort, isTrue);
      final juice = s.lines.firstWhere((l) => l.productId == 3);
      expect(juice.diffBase, 2);
      expect(juice.diffValue, 10);
      expect(juice.isShort, isFalse);
    });

    test('diffValue is rounded half up', () {
      const line = StockVarianceLine(productId: 1, name: 'x', expectedBase: 3, countedBase: 2, unitValue: 0.335);
      expect(line.diffValue, -0.34);
      const over = StockVarianceLine(productId: 1, name: 'x', expectedBase: 2, countedBase: 3, unitValue: 0.335);
      expect(over.diffValue, 0.34);
    });

    test('ties are ordered by quantity then name', () {
      final s = SettlementMath.stockVariance(const [
        CountLine(productId: 1, name: 'B', expectedBase: 5, countedBase: 4, unitValue: 0),
        CountLine(productId: 2, name: 'A', expectedBase: 5, countedBase: 4, unitValue: 0),
        CountLine(productId: 3, name: 'C', expectedBase: 5, countedBase: 1, unitValue: 0),
      ]);
      expect(s.lines.map((l) => l.name), ['C', 'A', 'B']);
    });

    test('a perfect count has an empty summary', () {
      final s = SettlementMath.stockVariance(const [CountLine(productId: 1, name: 'x', expectedBase: 3, countedBase: 3, unitValue: 9)]);
      expect(s.lines, isEmpty);
      expect(s.shortValue, 0);
      expect(s.overValue, 0);
      expect(s.netValue, 0);
      expect(s.shortUnits, 0);
      expect(s.overUnits, 0);
    });

    test('float noise in the counts is not a variance', () {
      final s = SettlementMath.stockVariance([CountLine(productId: 1, name: 'x', expectedBase: 0.1 + 0.2, countedBase: 0.3, unitValue: 5)]);
      expect(s.lines, isEmpty);
    });

    test('empty input', () {
      expect(SettlementMath.stockVariance(const []).lines, isEmpty);
    });
  });

  group('stockWithinTolerance', () {
    StockVarianceLine line(double expected, double counted) =>
        StockVarianceLine(productId: 1, name: 'x', expectedBase: expected, countedBase: counted);

    test('zero tolerance accepts only exact counts', () {
      expect(SettlementMath.stockWithinTolerance(line(100, 100), 0), isTrue);
      expect(SettlementMath.stockWithinTolerance(line(100, 99), 0), isFalse);
    });
    test('percentage boundary is inclusive', () {
      expect(SettlementMath.stockWithinTolerance(line(100, 98), 2), isTrue);
      expect(SettlementMath.stockWithinTolerance(line(100, 97), 2), isFalse);
      expect(SettlementMath.stockWithinTolerance(line(100, 102), 2), isTrue);
      expect(SettlementMath.stockWithinTolerance(line(100, 103), 2), isFalse);
    });
    test('float noise at the boundary', () {
      expect(SettlementMath.stockWithinTolerance(line(30, 29.1), 3), isTrue);
    });
    test('nothing expected: surplus is never within tolerance', () {
      expect(SettlementMath.stockWithinTolerance(line(0, 1), 50), isFalse);
      expect(SettlementMath.stockWithinTolerance(line(0, 0), 0), isTrue);
    });
  });
}
