import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/core/utils/dates.dart';
import 'package:taqnix_van_sales_app/features/ledger/models/exceptions.dart';
import 'package:taqnix_van_sales_app/features/loads/data/load_service.dart';
import 'package:taqnix_van_sales_app/features/payments/data/collection_service.dart';
import 'package:taqnix_van_sales_app/features/printing/data/receipt_factory.dart';
import 'package:taqnix_van_sales_app/features/printing/domain/receipt_data.dart';
import 'package:taqnix_van_sales_app/features/returns/data/returns_service.dart';
import 'package:taqnix_van_sales_app/features/sales/data/pricing_context.dart';
import 'package:taqnix_van_sales_app/features/session/models/remote_config.dart';
import 'package:taqnix_van_sales_app/features/settlement/domain/settlement_math.dart';
import 'package:taqnix_van_sales_app/features/sync/models/outbox_op.dart';
import 'package:taqnix_van_sales_app/features/visits/data/visit_service.dart';

import '../helpers/sale_helpers.dart';
import '../helpers/test_env.dart';

void main() {
  late TestEnv env;
  setUp(() async {
    env = TestEnv();
    await env.initialSync();
  });
  tearDown(() => env.dispose());

  ReturnReason reason(int id) => env.config.returnReason(id)!;

  Future<ReturnDraftLine> returnLine(int productId, double qty, ReturnReason r, {String? photo}) async {
    final partner = (await env.master.getPartner(7))!;
    final pricing = await PricingContext.load(env.master, partner, decimals: 2);
    final line = pricing.newLine((await env.master.getProduct(productId))!, qty: qty);
    return ReturnDraftLine(line: line, reason: r, photoPath: photo);
  }

  group('returns', () {
    test('resellable goods go back to the van stock at once, damaged and expired goods do not', () async {
      final partner = (await env.master.getPartner(7))!;
      await env.returns.create(ReturnRequest(partner: partner, lines: [await returnLine(9, 10, reason(3))]));
      expect((await env.ledger.effectiveStock())[9], 250);
      await env.returns.create(ReturnRequest(partner: partner, lines: [
        await returnLine(9, 4, reason(1), photo: '/tmp/a.jpg'),
        await returnLine(10, 2, reason(2)),
      ]));
      final stock = await env.ledger.effectiveStock();
      expect(stock[9], 250, reason: 'damaged units are quarantined on the server');
      expect(stock[10], 50, reason: 'expired units are quarantined too');
    });

    test('a damaged return needs a photo when the company asks for it', () async {
      final partner = (await env.master.getPartner(7))!;
      await expectLater(env.returns.create(ReturnRequest(partner: partner, lines: [await returnLine(9, 1, reason(1))])), throwsA(isA<ValidationException>()));
    });

    test('credit note lowers the balance, cash refund does not and is subtracted from the expected cash', () async {
      final partner = (await env.master.getPartner(7))!;
      final r1 = await env.returns.create(ReturnRequest(partner: partner, lines: [await returnLine(9, 10, reason(3))]));
      expect(r1.ret.total, 12.6);
      expect((await env.ledger.effectsFor(7)).balanceDelta, -12.6);
      final r2 = await env.returns.create(ReturnRequest(
          partner: partner, lines: [await returnLine(9, 10, reason(3))], settle: 'cash_refund', refundMode: env.config.modeOfType('cash')));
      expect((await env.ledger.effectsFor(7)).balanceDelta, -12.6, reason: 'a cash refund pays out money, the balance stays');
      final entries = await env.ledger.moneyEntries(dateKey(env.clock()));
      expect(SettlementMath.summarize(entries).expectedCash, -r2.ret.total);
      final op = (await env.outbox.all()).last;
      expect(op.type, OpType.returnGoods);
      expect(op.payload['settle'], 'cash_refund');
      expect(op.payload['refund_mode_id'], 1);
    });
  });

  group('collections', () {
    test('auto allocation is oldest first and partial payments leave a residual', () async {
      final partner = (await env.master.getPartner(7))!;
      final cash = env.config.modeOfType('cash')!;
      final preview = await env.collections.preview(partner, 600);
      expect(preview.allocations.map((a) => (a.invoiceId, a.amount)), [(31, 450.0), (32, 150.0)]);
      final row = await env.collections.create(CollectionRequest(partner: partner, mode: cash, amount: 600));
      expect(row.balanceAfter, 1250 - 600);
      // The next collection sees the open invoices reduced by the pending allocations.
      final invoices = await env.collections.openInvoices(partner);
      expect(invoices.map((i) => (i.id, i.residual)), [(32, 650.0)]);
    });

    test('a PDC is not cash: balance unchanged, not in the expected cash', () async {
      final partner = (await env.master.getPartner(7))!;
      final pdc = env.config.modeOfType('pdc')!;
      final row = await env.collections.create(CollectionRequest(partner: partner, mode: pdc, amount: 300, checkNo: '5001', bank: 'ENBD', checkDate: '2026-12-01', photoPath: '/tmp/c.jpg'));
      expect(row.balanceAfter, 1250);
      final effects = await env.ledger.effectsFor(7);
      expect(effects.balanceDelta, 0);
      expect(effects.pdcDelta, 300);
      final summary = SettlementMath.summarize(await env.ledger.moneyEntries(dateKey(env.clock())));
      expect(summary.pdc, 300);
      expect(summary.expectedCash, 0);
      final op = (await env.outbox.all()).single;
      expect((op.payload['pdc'] as Map)['check_no'], '5001');
    });

    test('chosen invoices are sent as allocate', () async {
      final partner = (await env.master.getPartner(7))!;
      await env.collections.create(CollectionRequest(partner: partner, mode: env.config.modeOfType('cash')!, amount: 100, chosen: const {32: 100}));
      final op = (await env.outbox.all()).single;
      expect(op.payload['allocate'], [
        {'invoice_id': 32, 'amount': 100.0}
      ]);
    });
  });

  group('loads', () {
    test('accepting shows the received quantity in the van stock at once; a difference makes it disputed', () async {
      final answer = masterAnswer(loads: [
        {
          'id': 12,
          'name': 'WH/INT/0045',
          'date': '2026-10-26T06:30:00Z',
          'state': 'pending',
          'note': '',
          'lines': [
            {'product_id': 9, 'uom_id': 5, 'qty': 10.0},
            {'product_id': 10, 'uom_id': 1, 'qty': 20.0}
          ]
        }
      ]);
      env.serveSync(answer: () => answer);
      await env.engine.run();
      final load = (await env.master.getLoad(12))!;
      expect(load.isPending, isTrue);
      final state = await env.loads.accept(load, [
        const ReceivedLine(productId: 9, uomId: 5, expected: 10, received: 9),
        const ReceivedLine(productId: 10, uomId: 1, expected: 20, received: 20),
      ]);
      expect(state, 'disputed');
      final stock = await env.ledger.effectiveStock();
      expect(stock[9], 240 + 9 * 24);
      expect(stock[10], 70);
      final op = (await env.outbox.all()).single;
      expect(op.type, OpType.loadAccept);
      expect((op.payload['lines'] as List).first, {'product_id': 9, 'uom_id': 5, 'qty_received': 9.0});
      // The next sync: the server now reports the load as disputed and its own snapshot, which includes the load.
      env.serveSync(
        data: {'load_accept': {'state': 'disputed'}},
        answer: () => masterAnswer(
          loads: [
            {'id': 12, 'name': 'WH/INT/0045', 'date': '2026-10-26T06:30:00Z', 'state': 'disputed', 'note': '', 'lines': <dynamic>[]}
          ],
          vanStock: [
            {'product_id': 9, 'qty': 240.0 + 216},
            {'product_id': 10, 'qty': 70.0}
          ],
        ),
      );
      await env.engine.run();
      final after = await env.ledger.effectiveStock();
      expect(after[9], 456, reason: 'no double counting once the server includes the load');
      expect((await env.master.getLoad(12))!.localState, isNull);
    });
  });

  group('visits', () {
    test('status of the stops from the local visits', () async {
      final p = (await env.master.getPartner(7))!;
      final v = await env.visits.start(partner: p, planned: true, lat: 25.2, lng: 55.27, distanceM: 20);
      var visits = await env.visits.watchVisitsOn(dateKey(env.clock())).first;
      expect(VisitService.statusOf(partnerId: 7, visitsToday: visits), VisitStatus.visiting);
      expect(VisitService.statusOf(partnerId: 8, visitsToday: visits), VisitStatus.toVisit);
      expect(VisitService.statusOf(partnerId: 8, visitsToday: visits, serverDone: true), VisitStatus.visited);
      await env.visits.end(v.uuid, outcome: 'skipped');
      visits = await env.visits.watchVisitsOn(dateKey(env.clock())).first;
      expect(VisitService.statusOf(partnerId: 7, visitsToday: visits), VisitStatus.skipped);
      final ops = await env.outbox.all();
      expect(ops.map((o) => o.type), [OpType.visitStart, OpType.visitEnd]);
      expect(ops.first.payload['planned'], true);
      expect(ops.last.payload['outcome'], 'skipped');
    });

    test('a visit with a sale is productive', () async {
      final p = (await env.master.getPartner(7))!;
      final v = await env.visits.start(partner: p, planned: true);
      expect(await env.visits.visitHasSale(v.uuid), isFalse);
      await makeSale(env, qty: 2, cash: 2.63, visitUuid: v.uuid);
      expect(await env.visits.visitHasSale(v.uuid), isTrue);
    });
  });

  group('end of day', () {
    test('expected cash = cash sales + cash collections - cash refunds; digital, PDC and credit are not cash', () async {
      await makeSale(env, qty: 10, cash: 10); // 12.60 total: 10 cash, 2.60 credit
      final partner = (await env.master.getPartner(7))!;
      await env.collections.create(CollectionRequest(partner: partner, mode: env.config.modeOfType('cash')!, amount: 100));
      await env.collections.create(CollectionRequest(partner: partner, mode: env.config.modeOfType('digital')!, amount: 50, reference: 'UPI-1'));
      await env.collections.create(CollectionRequest(partner: partner, mode: env.config.modeOfType('pdc')!, amount: 70, checkNo: '1', checkDate: '2026-12-01', photoPath: '/tmp/x'));
      await env.returns.create(ReturnRequest(partner: partner, lines: [await returnLine(9, 4, reason(3))], settle: 'cash_refund', refundMode: env.config.modeOfType('cash')));
      final s = SettlementMath.summarize(await env.ledger.moneyEntries(dateKey(env.clock())));
      expect(s.cash, 110);
      expect(s.digital, 50);
      expect(s.pdc, 70);
      expect(s.credit, 2.6);
      expect(s.cashRefunds, 5.25);
      expect(s.expectedCash, 104.75);
    });

    test('submitting needs a full count, queues the settlement and locks the day; the server can open it again', () async {
      await makeSale(env, qty: 10, cash: 12.6);
      var plan = await env.settlement.plan();
      expect(plan.entries.map((e) => e.product.id), containsAll([9, 10]));
      await expectLater(env.settlement.submit(handoverAmount: 12.6), throwsA(isA<ValidationException>()));
      await env.settlement.fillExpected(plan.entries);
      await env.settlement.setCount(9, 228); // 2 short
      plan = await env.settlement.plan();
      expect(plan.allCounted, isTrue);
      expect(plan.variance.shortValue, 2.5); // 2 x 1.25
      await env.settlement.submit(handoverAmount: 12.0, note: 'tip');
      final op = (await env.outbox.all()).last;
      expect(op.type, OpType.settlementSubmit);
      expect(op.payload['cash'], {'handover_amount': 12.0});
      final counts = (op.payload['counts'] as List).cast<Map>();
      expect(counts.firstWhere((c) => c['product_id'] == 9)['qty'], 228);
      // Locked: no more sales, returns or collections today.
      await expectLater(makeSale(env, qty: 1, cash: 1.31), throwsA(isA<DayClosedException>()));
      final partner = (await env.master.getPartner(7))!;
      await expectLater(env.collections.create(CollectionRequest(partner: partner, mode: env.config.modeOfType('cash')!, amount: 1)), throwsA(isA<DayClosedException>()));
      await expectLater(env.returns.create(ReturnRequest(partner: partner, lines: [await returnLine(9, 1, reason(3))])), throwsA(isA<DayClosedException>()));
      expect((await env.dayState.lockFor(dateKey(env.clock()))).locked, isTrue);
      // The server rejects the settlement: the day is open again.
      env.serveSync(answer: () => masterAnswer(settlement: {'state': 'rejected', 'date': dateKey(env.clock()), 'name': 'S/1', 'note': 'recount', 'expected_cash': 12.6, 'variance_cash': -0.6, 'lines': <dynamic>[]}), results: (b) => [
            for (final o in (b['ops'] as List)) {'uuid': o['uuid'], 'status': 'applied', 'data': {}}
          ]);
      await env.engine.run();
      final lock = await env.dayState.lockFor(dateKey(env.clock()));
      expect(lock.locked, isFalse);
      expect(lock.isRejected, isTrue);
      await makeSale(env, qty: 1, cash: 1.31);
    });

    test('a settlement the server approved keeps the day locked', () async {
      env.serveSync(answer: () => masterAnswer(settlement: {'state': 'approved', 'date': dateKey(env.clock()), 'name': 'S/2', 'note': '', 'expected_cash': 0.0, 'variance_cash': 0.0, 'lines': <dynamic>[]}));
      await env.engine.run();
      expect((await env.dayState.lockFor(dateKey(env.clock()))).locked, isTrue);
    });
  });

  group('receipt', () {
    test('before sync the QR carries the local verification payload, after sync the server verify_url', () async {
      final b = await makeSale(env, qty: 4, cash: 5.25);
      final factory = ReceiptFactory(config: env.config, salesman: 'Ahmed', vanCode: 'VAN-01');
      final before = factory.sale(b);
      expect(before.number, 'V01-000001');
      expect(before.invoiceName, isEmpty);
      expect(before.synced, isFalse);
      expect(before.qrPayload, startsWith('VS1|100234567800003|V01-000001|5.25|'));
      expect(before.kind, ReceiptKind.sale);
      expect(before.total, 5.25);
      expect(before.balanceAfter, 1250);
      env.serveSync(data: {'van_sale': {'order_id': 4, 'invoice_id': 41, 'invoice_name': 'INV/2026/0041', 'verify_url': 'http://odoo.test/vs/verify/tok', 'balance': 1250.0, 'flags': <String>[]}});
      await env.engine.run();
      final synced = (await env.ledger.getSale(b.sale.uuid))!;
      final after = factory.sale(synced, reprint: true);
      expect(after.invoiceName, 'INV/2026/0041');
      expect(after.qrPayload, 'http://odoo.test/vs/verify/tok');
      expect(after.isReprint, isTrue);
    });

    test('no QR when the company switched it off; payments, credit and PDC lines are listed', () async {
      final off = RemoteConfig.fromJson(sampleConfigJson()..['receipt'] = {'qr': 'none', 'paper_mm': 80});
      final b = await makeSale(env, qty: 20, pdc: 10, cash: 5);
      final data = ReceiptFactory(config: off, salesman: 'Ahmed').sale(b);
      expect(data.qrPayload, isNull);
      expect(data.payments.map((p) => p.type), ['cash', 'pdc', 'credit']);
      expect(data.payments[1].checkNo, '1001');
      expect(data.paid, 15);
      expect(data.unpaid, closeTo(10.2, 0.001));
    });
  });

  group('customers created on the street', () {
    test('a local customer is cash only and can be visited at once', () async {
      final p = await env.customers.create(name: 'Corner Shop', lat: 25.2, lng: 55.3, phone: '0500');
      expect(p.id, lessThan(0));
      expect(p.credit.mode, 'none');
      final found = await env.master.searchPartners('corner');
      expect(found.map((e) => e.id), [p.id]);
      final sale = await makeSale(env, partnerId: p.id, qty: 1, cash: 1.31);
      expect(sale.sale.partnerId, p.id);
    });
  });

  group('master data', () {
    test('barcodes of the base unit and of the packaging find the product and the UoM', () async {
      final base = await env.master.lookupBarcode('629100300009');
      expect(base!.product.id, 9);
      expect(base.uom, isNull);
      final box = await env.master.lookupBarcode('16291003009');
      expect(box!.product.id, 9);
      expect(box.uom!.factor, 24);
      expect(await env.master.lookupBarcode('nope'), isNull);
      expect((await env.master.lookupBarcode('P-10'))!.product.id, 10, reason: 'internal reference as fallback');
    });

    test('removed customers and deleted products disappear on a delta sync; the pricelist version is kept', () async {
      final answer = masterAnswer(partners: <Map<String, dynamic>>[], products: <Map<String, dynamic>>[]);
      answer['removed_partner_ids'] = [8];
      answer['deleted_product_ids'] = [11];
      env.serveSync(answer: () => answer);
      await env.engine.run();
      expect(await env.master.getPartner(8), isNull);
      expect(await env.master.getProduct(11), isNull);
      expect(await env.master.lookupBarcode('629100300011'), isNull);
      expect(await env.master.getPartner(7), isNotNull);
    });

    test('a full refresh drops customers the server no longer knows but keeps the local ones', () async {
      final local = await env.customers.create(name: 'Local', lat: 1, lng: 1);
      env.serveSync(answer: () => masterAnswer(partners: [partnerJson(7)]));
      await env.engine.run(fullRefresh: true);
      expect(await env.master.getPartner(8), isNull);
      expect(await env.master.getPartner(local.id), isNotNull);
    });
  });
}
