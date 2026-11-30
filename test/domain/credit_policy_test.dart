import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/payments/domain/credit_policy.dart';

OutletCredit outlet({
  CreditMode mode = CreditMode.hard,
  double limit = 5000,
  double balance = 1250,
  double pdc = 500,
  double? exposure,
  bool blocked = false,
  int overdueDays = 0,
}) =>
    OutletCredit(
      mode: mode,
      limit: limit,
      balance: balance,
      pdcPending: pdc,
      exposure: exposure ?? balance + pdc, // the figure the server reports (the test data is arbitrary)
      blocked: blocked,
      blockedReason: blocked ? 'Legal' : '',
      oldestOverdueDays: overdueDays,
    );

CreditDecision eval(OutletCredit o, double unpaid, {LedgerEffects pending = const LedgerEffects(), CreditRules rules = const CreditRules()}) =>
    CreditPolicy.evaluate(outlet: o, pending: pending, newUnpaid: unpaid, rules: rules);

void main() {
  group('CreditMode.parse', () {
    test('known values', () {
      expect(CreditMode.parse('none'), CreditMode.none);
      expect(CreditMode.parse('soft'), CreditMode.soft);
      expect(CreditMode.parse('hard'), CreditMode.hard);
      expect(CreditMode.parse(' HARD '), CreditMode.hard);
    });
    test('null and unknown fall back to soft', () {
      expect(CreditMode.parse(null), CreditMode.soft);
      expect(CreditMode.parse(''), CreditMode.soft);
      expect(CreditMode.parse('weird'), CreditMode.soft);
    });
  });

  group('cash sales', () {
    test('a cash sale is always allowed, even for a blocked cash-only outlet with credit disabled', () {
      final d = eval(outlet(mode: CreditMode.none, blocked: true), 0, rules: const CreditRules(allowCreditSales: false));
      expect(d.status, CreditStatus.allowed);
      expect(d.allowed, isTrue);
      expect(d.reasons, isEmpty);
    });
    test('negative unpaid (fully paid, overpaid) is allowed', () {
      expect(eval(outlet(blocked: true), -5).allowed, isTrue);
    });
    test('numbers are still reported', () {
      final d = eval(outlet(), 0);
      expect(d.balance, 1250);
      expect(d.exposure, 1750);
      expect(d.exposureAfter, 1750);
      expect(d.limit, 5000);
      expect(d.available, 3250);
    });
  });

  group('hard mode', () {
    test('within the limit is allowed', () {
      final d = eval(outlet(), 1000);
      expect(d.status, CreditStatus.allowed);
      expect(d.exposureAfter, 2750);
    });
    test('exactly reaching the limit is allowed', () {
      final d = eval(outlet(), 3250);
      expect(d.exposureAfter, 5000);
      expect(d.status, CreditStatus.allowed);
    });
    test('one cent over the limit is blocked', () {
      final d = eval(outlet(), 3250.01);
      expect(d.status, CreditStatus.blocked);
      expect(d.reasons, [CreditReason.limitExceeded]);
      expect(d.allowed, isFalse);
    });
    test('limit 0 means no credit at all', () {
      final d = eval(outlet(limit: 0, balance: 0, pdc: 0), 1);
      expect(d.status, CreditStatus.blocked);
      expect(d.reasons, [CreditReason.limitExceeded]);
      expect(d.available, 0);
    });
  });

  group('soft mode', () {
    test('over the limit warns but is allowed', () {
      final d = eval(outlet(mode: CreditMode.soft), 4000);
      expect(d.status, CreditStatus.warn);
      expect(d.allowed, isTrue);
      expect(d.reasons, [CreditReason.limitExceeded]);
    });
    test('exactly at the limit is fine', () {
      expect(eval(outlet(mode: CreditMode.soft), 3250).status, CreditStatus.allowed);
    });
    test('limit 0 means unlimited', () {
      final d = eval(outlet(mode: CreditMode.soft, limit: 0), 1000000);
      expect(d.status, CreditStatus.allowed);
      expect(d.reasons, isEmpty);
    });
  });

  group('none mode and switches', () {
    test('cash only outlet is blocked for credit', () {
      final d = eval(outlet(mode: CreditMode.none), 10);
      expect(d.status, CreditStatus.blocked);
      expect(d.reasons, [CreditReason.cashOnly]);
    });
    test('credit disabled company wide', () {
      final d = eval(outlet(mode: CreditMode.soft, limit: 0), 10, rules: const CreditRules(allowCreditSales: false));
      expect(d.status, CreditStatus.blocked);
      expect(d.reasons, [CreditReason.creditDisabled]);
    });
    test('blocked customer', () {
      final d = eval(outlet(mode: CreditMode.soft, limit: 0, blocked: true), 10);
      expect(d.status, CreditStatus.blocked);
      expect(d.reasons, [CreditReason.customerBlocked]);
    });
    test('reasons accumulate in rule order', () {
      final d = eval(
        outlet(mode: CreditMode.none, blocked: true),
        10,
        rules: const CreditRules(allowCreditSales: false),
      );
      expect(d.reasons, [CreditReason.creditDisabled, CreditReason.customerBlocked, CreditReason.cashOnly]);
      expect(d.status, CreditStatus.blocked);
    });
  });

  group('overdue', () {
    const rules = CreditRules(blockWhenOverdueDays: 30);
    test('hard: older than the threshold is blocked', () {
      final d = eval(outlet(overdueDays: 31), 100, rules: rules);
      expect(d.status, CreditStatus.blocked);
      expect(d.reasons, [CreditReason.overdue]);
    });
    test('exactly at the threshold is fine', () {
      expect(eval(outlet(overdueDays: 30), 100, rules: rules).status, CreditStatus.allowed);
    });
    test('soft: warns', () {
      final d = eval(outlet(mode: CreditMode.soft, overdueDays: 45), 100, rules: rules);
      expect(d.status, CreditStatus.warn);
      expect(d.reasons, [CreditReason.overdue]);
    });
    test('threshold 0 disables the check', () {
      expect(eval(outlet(overdueDays: 400), 100).status, CreditStatus.allowed);
    });
    test('overdue and limit exceeded together: blocked, both reasons', () {
      final d = eval(outlet(overdueDays: 60), 9999, rules: rules);
      expect(d.reasons, [CreditReason.overdue, CreditReason.limitExceeded]);
      expect(d.status, CreditStatus.blocked);
    });
    test('soft: overdue and limit exceeded: still only a warning', () {
      final d = eval(outlet(mode: CreditMode.soft, overdueDays: 60), 9999, rules: rules);
      expect(d.reasons, [CreditReason.overdue, CreditReason.limitExceeded]);
      expect(d.status, CreditStatus.warn);
    });
    test('a cash sale ignores overdue', () {
      expect(eval(outlet(overdueDays: 60), 0, rules: rules).allowed, isTrue);
    });
  });

  group('pending local documents', () {
    test('unsynced unpaid sale raises balance and exposure', () {
      final d = eval(outlet(), 100, pending: const LedgerEffects(balanceDelta: 700));
      expect(d.balance, 1950);
      expect(d.exposure, 2450);
      expect(d.exposureAfter, 2550);
    });

    test('unsynced sales can push a document over the limit', () {
      // server exposure 1750, local unsynced credit 3000 -> 4750; +300 -> 5050 > 5000
      final d = eval(outlet(), 300, pending: const LedgerEffects(balanceDelta: 3000));
      expect(d.status, CreditStatus.blocked);
      expect(eval(outlet(), 250, pending: const LedgerEffects(balanceDelta: 3000)).status, CreditStatus.allowed);
    });

    test('unsynced collections reduce balance and exposure', () {
      final d = eval(outlet(), 100, pending: const LedgerEffects(balanceDelta: -1000));
      expect(d.balance, 250);
      expect(d.exposure, 750);
      expect(d.available, 4250);
    });

    test('a collection frees room under a hard limit', () {
      expect(eval(outlet(), 4000).status, CreditStatus.blocked);
      expect(eval(outlet(), 4000, pending: const LedgerEffects(balanceDelta: -1000)).status, CreditStatus.allowed);
    });

    test('pending PDC changes neither the balance nor the exposure (it is already inside the balance)', () {
      final d = eval(outlet(), 100, pending: const LedgerEffects(pdcDelta: 800));
      expect(d.balance, 1250);
      expect(d.exposure, 1750);
    });

    test('a PDC collection does not lower the balance: the invoice stays open until the check clears', () {
      final d = eval(outlet(), 0, pending: const LedgerEffects(pdcDelta: 400));
      expect(d.balance, 1250);
      expect(d.exposure, 1750);
    });

    test('a sale paid with PDC keeps the amount in exposure', () {
      // unpaid part 600 paid by PDC: the invoice stays open, balance +600; the PDC is not added on top
      final d = eval(outlet(), 0, pending: const LedgerEffects(balanceDelta: 600, pdcDelta: 600));
      expect(d.exposure, 2350);
    });

    test('available never goes negative', () {
      final d = eval(outlet(), 0, pending: const LedgerEffects(balanceDelta: 10000));
      expect(d.available, 0);
    });

    test('unlimited outlet reports available 0 (not meaningful)', () {
      expect(eval(outlet(mode: CreditMode.soft, limit: 0), 10).available, 0);
    });
  });

  group('CreditPolicy.oldestOverdueDays', () {
    final today = DateTime(2026, 10, 26, 15, 30);

    test('none overdue', () {
      expect(CreditPolicy.oldestOverdueDays(const [], today), 0);
      expect(
        CreditPolicy.oldestOverdueDays([
          {'due': '2026-10-27', 'residual': 450.0},
        ], today),
        0,
      );
    });
    test('due today is not overdue', () {
      expect(CreditPolicy.oldestOverdueDays([{'due': '2026-10-26', 'residual': 10.0}], today), 0);
    });
    test('due yesterday is 1 day', () {
      expect(CreditPolicy.oldestOverdueDays([{'due': '2026-10-25', 'residual': 10.0}], today), 1);
    });
    test('takes the oldest among several', () {
      expect(
        CreditPolicy.oldestOverdueDays([
          {'due': '2026-10-20', 'residual': 10.0},
          {'due': '2026-09-26', 'residual': 5.0},
          {'due': '2026-10-01', 'residual': 5.0},
        ], today),
        30,
      );
    });
    test('fully paid invoices are ignored', () {
      expect(CreditPolicy.oldestOverdueDays([{'due': '2026-01-01', 'residual': 0}, {'due': '2026-10-20', 'residual': 1}], today), 6);
    });
    test('missing or invalid due dates are ignored', () {
      expect(
        CreditPolicy.oldestOverdueDays([
          {'residual': 5.0},
          {'due': null, 'residual': 5.0},
          {'due': 'oops', 'residual': 5.0},
          {'due': false, 'residual': 5.0},
        ], today),
        0,
      );
    });
    test('time of day does not shift the count', () {
      final late = DateTime(2026, 10, 26, 23, 59, 59);
      final early = DateTime(2026, 10, 26, 0, 0, 1);
      final inv = [{'due': '2026-10-19', 'residual': 1.0}];
      expect(CreditPolicy.oldestOverdueDays(inv, late), 7);
      expect(CreditPolicy.oldestOverdueDays(inv, early), 7);
    });
    test('crosses month and year boundaries and DST safely', () {
      expect(CreditPolicy.oldestOverdueDays([{'due': '2025-12-31', 'residual': 1.0}], DateTime(2026, 1, 2)), 2);
      expect(CreditPolicy.oldestOverdueDays([{'due': '2026-03-01', 'residual': 1.0}], DateTime(2026, 4, 1)), 31);
    });
    test('accepts a datetime string and string residual', () {
      expect(CreditPolicy.oldestOverdueDays([{'due': '2026-10-16 00:00:00', 'residual': '12.5'}], today), 10);
    });
  });

  group('OutletCredit.fromPartnerJson', () {
    final today = DateTime(2026, 10, 26);
    test('reads the partner JSON', () {
      final o = OutletCredit.fromPartnerJson({
        'blocked': true,
        'blocked_reason': 'Legal',
        'credit': {'limit': 5000.0, 'mode': 'hard', 'balance': 1250, 'overdue': 300.0, 'pdc_pending': 500.0, 'exposure': 1750.0},
        'open_invoices': [
          {'id': 31, 'due': '2026-10-16', 'residual': 450.0},
        ],
      }, today);
      expect(o.mode, CreditMode.hard);
      expect(o.limit, 5000);
      expect(o.balance, 1250);
      expect(o.overdue, 300);
      expect(o.pdcPending, 500);
      expect(o.exposure, 1750);
      expect(o.blocked, isTrue);
      expect(o.blockedReason, 'Legal');
      expect(o.oldestOverdueDays, 10);
    });
    test('missing credit uses the default mode and zero limit', () {
      final o = OutletCredit.fromPartnerJson({}, today, defaultMode: 'none');
      expect(o.mode, CreditMode.none);
      expect(o.limit, 0);
      expect(o.blocked, isFalse);
      expect(o.oldestOverdueDays, 0);
    });
    test('exposure defaults to the balance (pdc is informational)', () {
      final o = OutletCredit.fromPartnerJson({
        'credit': {'balance': 100.0, 'pdc_pending': 40.0},
      }, today);
      expect(o.exposure, 100);
    });
  });
}
