import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/ledger/models/exceptions.dart';
import 'package:taqnix_van_sales_app/features/payments/data/collection_service.dart';
import 'package:taqnix_van_sales_app/features/payments/domain/credit_policy.dart';
import 'package:taqnix_van_sales_app/features/sales/data/pricing_context.dart';
import 'package:taqnix_van_sales_app/features/sales/data/sales_service.dart';
import 'package:taqnix_van_sales_app/features/sync/models/outbox_op.dart';

import '../helpers/sale_helpers.dart';
import '../helpers/test_env.dart';

void main() {
  late TestEnv env;
  setUp(() async {
    env = TestEnv();
    await env.initialSync();
    env.http.requests.clear();
  });
  tearDown(() => env.dispose());

  group('a van sale', () {
    test('is stored with receipt number = prefix + local_seq and queued with the same number', () async {
      final b = await makeSale(env, qty: 4, cash: 5.25); // 4 x 1.25 = 5.00 + 5 % = 5.25
      expect(b.sale.receiptNo, 'V01-000001');
      expect(b.sale.localSeq, 1);
      expect(b.sale.total, 5.25);
      final op = (await env.outbox.all()).single;
      expect(op.type, OpType.vanSale);
      expect(op.localSeq, 1);
      expect(op.payload['receipt_no'], 'V01-000001');
      expect(op.payload['totals'], {'untaxed': 5.0, 'tax': 0.25, 'total': 5.25});
      final line = (op.payload['lines'] as List).single as Map;
      expect(line['tax_ids'], [3]);
      expect(line['unit_price'], 1.25);
      expect(op.refUuid, b.sale.uuid);
    });

    test('numbers continue: the second document gets the next local_seq even after a visit op in between', () async {
      await makeSale(env, qty: 1, cash: 1.31);
      final p = (await env.master.getPartner(7))!;
      await env.visits.start(partner: p, planned: true);
      final b2 = await makeSale(env, qty: 1, cash: 1.31);
      expect(b2.sale.receiptNo, 'V01-000003');
    });

    test('cannot take more than the live van stock, and the stock counts earlier unsynced sales', () async {
      await makeSale(env, productId: 10, qty: 30, cash: 94.5); // stock 50 -> 20 left
      await expectLater(makeSale(env, productId: 10, qty: 21, cash: 1), throwsA(isA<StockShortageException>()));
      // exactly the rest is fine
      await makeSale(env, productId: 10, qty: 20, cash: 63);
      expect((await env.ledger.effectiveStock())[10], 0);
      await expectLater(makeSale(env, productId: 10, qty: 1), throwsA(isA<StockShortageException>()));
      // nothing extra was queued by the refused sales
      expect((await env.outbox.all()).length, 2);
    });

    test('a case takes 24 units from the van', () async {
      await makeSale(env, productId: 9, qty: 2, uomId: 5, cash: 60.48); // tier(48 units)=1.20 x 24 = 28.80 per case
      expect((await env.ledger.effectiveStock())[9], 240 - 48);
      final line = (await env.db.select(env.db.saleLines).get()).single;
      expect(line.qtyBase, 48);
      expect(line.unitPrice, 28.8);
    });

    test('booking takes nothing from the van and has no payments', () async {
      await makeSale(env, productId: 11, qty: 5, kind: 'booking'); // Rice has no stock at all
      expect((await env.ledger.effectiveStock())[11], 0);
      expect((await env.outbox.all()).single.type, OpType.orderBooking);
    });

    test('a rejected sale keeps its effect on stock until it is discarded on purpose', () async {
      final b = await makeSale(env, qty: 10, cash: 12.6);
      final op = (await env.outbox.all()).single;
      await env.outbox.markRejected(op.uuid, code: 'not_found', message: 'x');
      await env.ledger.onRejected(op, 'not_found', 'x');
      expect((await env.ledger.effectiveStock())[9], 230);
      await env.engine.discard((await env.outbox.byUuid(op.uuid))!);
      expect((await env.ledger.effectiveStock())[9], 240);
      expect((await env.ledger.getSale(b.sale.uuid))!.sale.status, 'discarded');
      expect(await env.outbox.all(), isEmpty);
    });

    test('discount above features.max_discount_pct and edited prices are refused', () async {
      final partner = (await env.master.getPartner(7))!;
      final product = (await env.master.getProduct(9))!;
      final pricing = await PricingContext.load(env.master, partner, decimals: 2);
      final line = pricing.newLine(product, qty: 1).copyWith(discountPct: 6);
      await expectLater(env.sales.create(SaleRequest(partner: partner, lines: [line])), throwsA(isA<ValidationException>()));
      final edited = pricing.newLine(product, qty: 1).withPrice(0.5);
      await expectLater(env.sales.create(SaleRequest(partner: partner, lines: [edited])), throwsA(isA<ValidationException>()));
      // 5 % is allowed
      final ok = pricing.newLine(product, qty: 10).copyWith(discountPct: 5);
      final b = await env.sales.create(SaleRequest(partner: partner, lines: [ok], creditWarningAcknowledged: true));
      expect(b.sale.untaxed, 11.4); // 10 x 1.20 less 5 %
    });

    test('payments cannot exceed the total; digital needs a reference; a PDC needs its details', () async {
      final partner = (await env.master.getPartner(7))!;
      final product = (await env.master.getProduct(9))!;
      final pricing = await PricingContext.load(env.master, partner, decimals: 2);
      final line = pricing.newLine(product, qty: 4);
      final cash = env.config.modeOfType('cash')!;
      final digital = env.config.modeOfType('digital')!;
      final pdc = env.config.modeOfType('pdc')!;
      expectLater(env.sales.create(SaleRequest(partner: partner, lines: [line], payments: [PaymentInput(mode: cash, amount: 99)])), throwsA(isA<ValidationException>()));
      expectLater(env.sales.create(SaleRequest(partner: partner, lines: [line], payments: [PaymentInput(mode: digital, amount: 1)])), throwsA(isA<ValidationException>()));
      expectLater(env.sales.create(SaleRequest(partner: partner, lines: [line], payments: [PaymentInput(mode: pdc, amount: 1)])), throwsA(isA<ValidationException>()));
    });
  });

  group('credit rules on the device', () {
    Future<void> setCredit(int id, {required String mode, double limit = 5000, double balance = 1250, double exposure = 1250, bool blocked = false, String reason = ''}) async {
      final answer = masterAnswer(partners: [
        partnerJson(id, extra: {
          'blocked': blocked,
          'blocked_reason': reason,
          'credit': {'limit': limit, 'mode': mode, 'balance': balance, 'overdue': 0.0, 'pdc_pending': 500.0, 'exposure': exposure},
          'open_invoices': <dynamic>[],
        })
      ]);
      env.serveSync(answer: () => answer);
      await env.engine.run();
    }

    test('hard limit: a credit sale that would exceed it is blocked, a cash sale never is', () async {
      await setCredit(7, mode: 'hard', limit: 1300, exposure: 1250);
      // 4 units x 1.25 + 5 % = 5.25 on credit: 1250 + 5.25 <= 1300 allowed
      await makeSale(env, qty: 4);
      // another 50 on credit would pass the limit (1250 + 5.25 + big)
      await expectLater(makeSale(env, productId: 10, qty: 20), throwsA(isA<CreditBlockedException>()));
      // the same goods paid in cash are fine
      final b = await makeSale(env, productId: 10, qty: 20, cash: 63);
      expect(b.sale.creditAmount, 0);
    });

    test('the exposure includes the not yet synced local sales', () async {
      await setCredit(7, mode: 'hard', limit: 1260, exposure: 1250);
      await makeSale(env, qty: 6); // 7.875 -> 7.88 unpaid, exposure 1257.88
      await expectLater(makeSale(env, qty: 3), throwsA(isA<CreditBlockedException>()));
    });

    test('a pending collection frees credit room', () async {
      await setCredit(7, mode: 'hard', limit: 1260, exposure: 1250);
      await makeSale(env, qty: 6);
      final partner = (await env.master.getPartner(7))!;
      await env.collections.create(CollectionRequest(partner: partner, mode: env.config.modeOfType('cash')!, amount: 400));
      await makeSale(env, qty: 3); // allowed again
    });

    test('soft limit warns: refused without the acknowledgement, accepted with it', () async {
      await setCredit(7, mode: 'soft', limit: 1000, exposure: 1250);
      await expectLater(makeSale(env, qty: 4, acknowledgeCredit: false), throwsA(isA<CreditBlockedException>()));
      final b = await makeSale(env, qty: 4, acknowledgeCredit: true);
      expect(b.sale.creditAmount, 5.25);
    });

    test('cash-only customer and blocked customer cannot buy on credit', () async {
      await setCredit(7, mode: 'none');
      await expectLater(makeSale(env, qty: 4), throwsA(isA<CreditBlockedException>()));
      await setCredit(7, mode: 'soft', blocked: true, reason: 'Legal');
      await expectLater(makeSale(env, qty: 4), throwsA(isA<CreditBlockedException>()));
      await makeSale(env, qty: 4, cash: 5.25);
    });

    test('credit sales switched off in the config', () async {
      final cfg = TestEnv(config: sampleConfigJson(features: {'allow_credit_sales': false}));
      await cfg.initialSync();
      final partner = (await cfg.master.getPartner(7))!;
      final pricing = await PricingContext.load(cfg.master, partner, decimals: 2);
      final line = pricing.newLine((await cfg.master.getProduct(9))!, qty: 2);
      final d = await cfg.sales.creditDecision(partner: partner, total: 3, payments: const []);
      expect(d.status, CreditStatus.blocked);
      expect(d.reasons, contains(CreditReason.creditDisabled));
      await expectLater(cfg.sales.create(SaleRequest(partner: partner, lines: [line])), throwsA(isA<CreditBlockedException>()));
      await cfg.dispose();
    });

    test('a PDC does not reduce the balance and is part of the unpaid amount', () async {
      final b = await makeSale(env, qty: 20, pdc: 10, cash: 5); // 20 x 1.20 (tier 10+) = 24 + 5 % = 25.20
      expect(b.sale.pdcAmount, 10);
      expect(b.sale.paidNow, 5);
      expect(b.sale.creditAmount, 10.2);
      final effects = await env.ledger.effectsFor(7);
      expect(effects.balanceDelta, 20.2); // pdc + credit stay on the invoice
      expect(effects.pdcDelta, 10);
    });
  });

  group('balances = server balance + pending credit sales - pending payments', () {
    test('printed balance after the sale', () async {
      final b = await makeSale(env, qty: 4, cash: 1); // 5.25 total, 1 paid
      expect(b.sale.balanceAfter, 1250 + 4.25);
      final c = await env.collections.create(CollectionRequest(partner: (await env.master.getPartner(7))!, mode: env.config.modeOfType('cash')!, amount: 100));
      expect(c.balanceAfter, 1250 + 4.25 - 100);
    });
  });
}
