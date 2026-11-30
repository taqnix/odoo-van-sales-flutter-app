import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/core/utils/money.dart';
import 'package:taqnix_van_sales_app/features/sales/domain/pricing.dart';
import 'package:taqnix_van_sales_app/features/sales/domain/tax_engine.dart';

void main() {
  const vat5 = TaxDef(id: 3, name: 'VAT 5%', amount: 5);
  const vat5inc = TaxDef(id: 4, name: 'VAT 5% incl', amount: 5, priceInclude: true);
  const levy2 = TaxDef(id: 5, name: 'Levy 2%', amount: 2);
  const vat10inc = TaxDef(id: 6, name: 'VAT 10% incl', amount: 10, priceInclude: true);
  final byId = {for (final t in [vat5, vat5inc, levy2, vat10inc]) t.id: t};

  void expectConsistent(LineAmounts a, int decimals) {
    expect(a.total, roundHalfUp(a.untaxed + a.tax, decimals), reason: 'total == untaxed + tax');
  }

  group('TaxEngine.resolve', () {
    test('keeps product taxes without a fiscal position', () {
      final r = TaxEngine.resolve(productTaxIds: [3, 5], taxesById: byId);
      expect(r.map((t) => t.id), [3, 5]);
    });

    test('empty list removes the tax', () {
      const fp = FiscalPositionDef(id: 1, name: 'Exempt', taxMap: {3: []});
      expect(TaxEngine.resolve(productTaxIds: [3], taxesById: byId, fiscalPosition: fp), isEmpty);
    });

    test('replaces a tax and keeps order', () {
      const fp = FiscalPositionDef(id: 1, name: 'Intl', taxMap: {3: [6]});
      final r = TaxEngine.resolve(productTaxIds: [5, 3], taxesById: byId, fiscalPosition: fp);
      expect(r.map((t) => t.id), [5, 6]);
    });

    test('unmapped taxes stay unchanged', () {
      const fp = FiscalPositionDef(id: 1, name: 'Exempt', taxMap: {3: []});
      final r = TaxEngine.resolve(productTaxIds: [3, 5], taxesById: byId, fiscalPosition: fp);
      expect(r.map((t) => t.id), [5]);
    });

    test('a tax replaced by several taxes', () {
      const fp = FiscalPositionDef(id: 1, name: 'Split', taxMap: {3: [5, 6]});
      final r = TaxEngine.resolve(productTaxIds: [3], taxesById: byId, fiscalPosition: fp);
      expect(r.map((t) => t.id), [5, 6]);
    });

    test('unknown ids are dropped', () {
      final r = TaxEngine.resolve(productTaxIds: [99, 3, 100], taxesById: byId);
      expect(r.map((t) => t.id), [3]);
      const fp = FiscalPositionDef(id: 1, name: 'Bad', taxMap: {3: [404]});
      expect(TaxEngine.resolve(productTaxIds: [3], taxesById: byId, fiscalPosition: fp), isEmpty);
    });

    test('no duplicates', () {
      final r = TaxEngine.resolve(productTaxIds: [3, 3, 5, 3], taxesById: byId);
      expect(r.map((t) => t.id), [3, 5]);
      const fp = FiscalPositionDef(id: 1, name: 'Merge', taxMap: {3: [5]});
      final merged = TaxEngine.resolve(productTaxIds: [3, 5], taxesById: byId, fiscalPosition: fp);
      expect(merged.map((t) => t.id), [5]);
    });

    test('empty product taxes', () {
      expect(TaxEngine.resolve(productTaxIds: const [], taxesById: byId), isEmpty);
    });
  });

  group('TaxEngine.line rounding', () {
    test('1.005 rounds half up to 1.01 (no float trap)', () {
      final a = TaxEngine.line(qty: 1, unitPrice: 1.005, taxes: const [], decimals: 2);
      expect(a.untaxed, 1.01);
      expect(a.tax, 0);
      expect(a.total, 1.01);
    });

    test('2.675 rounds to 2.68', () {
      expect(TaxEngine.line(qty: 1, unitPrice: 2.675, taxes: const [], decimals: 2).total, 2.68);
    });

    test('negative half rounds away from zero', () {
      final a = TaxEngine.line(qty: -1, unitPrice: 1.005, taxes: const [], decimals: 2);
      expect(a.untaxed, -1.01);
      expect(a.total, -1.01);
    });

    test('tax .5 boundary per line: 5 % of 0.10 = 0.005 -> 0.01', () {
      final a = TaxEngine.line(qty: 1, unitPrice: 0.10, taxes: [vat5], decimals: 2);
      expect(a.untaxed, 0.10);
      expect(a.tax, 0.01);
      expect(a.total, 0.11);
    });

    test('tax .5 boundary 5 % of 0.30 = 0.015 -> 0.02', () {
      final a = TaxEngine.line(qty: 1, unitPrice: 0.30, taxes: [vat5], decimals: 2);
      expect(a.tax, 0.02);
      expect(a.total, 0.32);
    });

    test('negative quantity mirrors the positive line exactly', () {
      for (final price in [0.10, 0.30, 1.005, 2.675, 19.99]) {
        final pos = TaxEngine.line(qty: 3, unitPrice: price, taxes: [vat5], decimals: 2);
        final neg = TaxEngine.line(qty: -3, unitPrice: price, taxes: [vat5], decimals: 2);
        expect(neg.untaxed, -pos.untaxed);
        expect(neg.tax, -pos.tax);
        expect(neg.total, -pos.total);
      }
    });

    test('zero quantity gives zero (not negative zero)', () {
      final a = TaxEngine.line(qty: 0, unitPrice: 9.99, taxes: [vat5], decimals: 2);
      expect(a.untaxed, 0);
      expect(a.tax, 0);
      expect(a.total, 0);
    });

    test('discount is applied before tax', () {
      // 10 * 2.50 * 0.9 = 22.50, tax 1.125 -> 1.13
      final a = TaxEngine.line(qty: 10, unitPrice: 2.5, discountPct: 10, taxes: [vat5], decimals: 2);
      expect(a.untaxed, 22.5);
      expect(a.tax, 1.13);
      expect(a.total, 23.63);
    });

    test('NaN discount is ignored', () {
      final a = TaxEngine.line(qty: 1, unitPrice: 10, discountPct: double.nan, taxes: const [], decimals: 2);
      expect(a.total, 10);
    });

    test('currency with 3 decimals', () {
      final a = TaxEngine.line(qty: 1, unitPrice: 1.2345, taxes: [vat5], decimals: 3);
      expect(a.untaxed, 1.235);
      expect(a.tax, 0.062); // 1.235 * 0.05 = 0.06175
      expect(a.total, 1.297);
    });

    test('currency without decimals', () {
      final a = TaxEngine.line(qty: 3, unitPrice: 10.5, taxes: [vat5], decimals: 0);
      expect(a.untaxed, 32); // 31.5 -> 32
      expect(a.tax, 2); // 1.6 -> 2
      expect(a.total, 34);
    });

    test('total always equals untaxed + tax', () {
      for (var cents = 1; cents <= 400; cents += 7) {
        for (final qty in [1.0, 2.0, 3.0, 12.0, 0.5, -2.0]) {
          final a = TaxEngine.line(qty: qty, unitPrice: cents / 100 + 0.005, discountPct: 3.3, taxes: [vat5, levy2], decimals: 2);
          expectConsistent(a, 2);
        }
      }
    });
  });

  group('TaxEngine.line tax excluded', () {
    test('single 5 % tax', () {
      final a = TaxEngine.line(qty: 12, unitPrice: 1.25, taxes: [vat5], decimals: 2);
      expect(a.untaxed, 15);
      expect(a.tax, 0.75);
      expect(a.total, 15.75);
    });

    test('multiple taxes add their percentages on the same base', () {
      final a = TaxEngine.line(qty: 1, unitPrice: 100, taxes: [vat5, levy2], decimals: 2);
      expect(a.untaxed, 100);
      expect(a.tax, 7);
      expect(a.total, 107);
    });

    test('no taxes', () {
      final a = TaxEngine.line(qty: 2, unitPrice: 7.25, taxes: const [], decimals: 2);
      expect(a.untaxed, 14.5);
      expect(a.tax, 0);
      expect(a.total, 14.5);
    });

    test('tax is computed on the rounded untaxed amount', () {
      // gross 0.1049 -> untaxed 0.10 -> tax 0.005 -> 0.01
      final a = TaxEngine.line(qty: 1, unitPrice: 0.1049, taxes: [vat5], decimals: 2);
      expect(a.untaxed, 0.10);
      expect(a.tax, 0.01);
    });
  });

  group('TaxEngine.line price included', () {
    test('105 with 5 % included: 100 + 5', () {
      final a = TaxEngine.line(qty: 1, unitPrice: 105, taxes: [vat5inc], decimals: 2);
      expect(a.total, 105);
      expect(a.untaxed, 100);
      expect(a.tax, 5);
    });

    test('total is the rounded gross, tax is the difference', () {
      // 3 * 1.00 = 3.00 ; untaxed = 3 / 1.05 = 2.857 -> 2.86 ; tax = 0.14
      final a = TaxEngine.line(qty: 3, unitPrice: 1, taxes: [vat5inc], decimals: 2);
      expect(a.total, 3);
      expect(a.untaxed, 2.86);
      expect(a.tax, 0.14);
    });

    test('multiple included taxes sum their percentages', () {
      const another = TaxDef(id: 9, name: 'Inc 5', amount: 5, priceInclude: true);
      final a = TaxEngine.line(qty: 1, unitPrice: 110, taxes: [vat5inc, another], decimals: 2);
      expect(a.total, 110);
      expect(a.untaxed, 100);
      expect(a.tax, 10);
    });

    test('included tax with a discount', () {
      // 2 * 52.5 * 0.9 = 94.5 total ; untaxed 90 ; tax 4.5
      final a = TaxEngine.line(qty: 2, unitPrice: 52.5, discountPct: 10, taxes: [vat5inc], decimals: 2);
      expect(a.total, 94.5);
      expect(a.untaxed, 90);
      expect(a.tax, 4.5);
    });

    test('negative included line mirrors the positive one', () {
      final pos = TaxEngine.line(qty: 3, unitPrice: 1, taxes: [vat5inc], decimals: 2);
      final neg = TaxEngine.line(qty: -3, unitPrice: 1, taxes: [vat5inc], decimals: 2);
      expect(neg.total, -pos.total);
      expect(neg.untaxed, -pos.untaxed);
      expect(neg.tax, -pos.tax);
    });
  });

  group('TaxEngine.line mixed taxes', () {
    test('included split first, excluded charged on the untaxed base', () {
      // price 110 contains 10 % -> untaxed 100 ; extra 2 % excluded on 100 -> 2 ; total 112
      final a = TaxEngine.line(qty: 1, unitPrice: 110, taxes: [vat10inc, levy2], decimals: 2);
      expect(a.untaxed, 100);
      expect(a.tax, 12);
      expect(a.total, 112);
    });

    test('order of the tax list does not matter', () {
      final x = TaxEngine.line(qty: 1, unitPrice: 110, taxes: [vat10inc, levy2], decimals: 2);
      final y = TaxEngine.line(qty: 1, unitPrice: 110, taxes: [levy2, vat10inc], decimals: 2);
      expect(y.untaxed, x.untaxed);
      expect(y.tax, x.tax);
      expect(y.total, x.total);
    });

    test('mixed with awkward rounding stays consistent', () {
      final a = TaxEngine.line(qty: 7, unitPrice: 3.33, taxes: [vat5inc, levy2], decimals: 2);
      expectConsistent(a, 2);
      expect(a.total, closeTo(a.untaxed + a.tax, 1e-9));
    });
  });

  group('TaxEngine.sum', () {
    test('sum of lines equals the receipt', () {
      final lines = [
        TaxEngine.line(qty: 1, unitPrice: 0.10, taxes: [vat5], decimals: 2),
        TaxEngine.line(qty: 1, unitPrice: 0.30, taxes: [vat5], decimals: 2),
      ];
      final s = TaxEngine.sum(lines);
      expect(s.untaxed, 0.40);
      expect(s.tax, 0.03);
      expect(s.total, 0.43);
    });

    test('many lines add up exactly with no penny drift', () {
      final lines = [for (var i = 0; i < 1000; i++) TaxEngine.line(qty: 1, unitPrice: 0.10, taxes: [vat5], decimals: 2)];
      final s = TaxEngine.sum(lines);
      expect(s.untaxed, 100);
      expect(s.tax, 10); // 1000 lines * 0.01
      expect(s.total, 110);
      expect(s.total, roundHalfUp(s.untaxed + s.tax, 2));
    });

    test('sum of lines differs from the tax of the sum (per-line rounding rule)', () {
      final lines = [for (var i = 0; i < 10; i++) TaxEngine.line(qty: 1, unitPrice: 0.10, taxes: [vat5], decimals: 2)];
      final s = TaxEngine.sum(lines);
      expect(s.tax, 0.10); // not 0.05
    });

    test('empty and mixed signs', () {
      expect(TaxEngine.sum(const []).total, 0);
      final s = TaxEngine.sum([
        TaxEngine.line(qty: 5, unitPrice: 2, taxes: [vat5], decimals: 2),
        TaxEngine.line(qty: -2, unitPrice: 2, taxes: [vat5], decimals: 2),
      ]);
      expect(s.untaxed, 6);
      expect(s.tax, 0.3);
      expect(s.total, 6.3);
    });

    test('0.1 + 0.2 style float noise is removed', () {
      final s = TaxEngine.sum(const [
        LineAmounts(untaxed: 0.1, tax: 0, total: 0.1),
        LineAmounts(untaxed: 0.2, tax: 0, total: 0.2),
      ]);
      expect(s.untaxed, 0.3);
      expect(s.total, 0.3);
    });
  });
}
