import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/core/db/key_value_store.dart';
import 'package:taqnix_van_sales_app/features/sync/data/sync_engine.dart';
import 'package:taqnix_van_sales_app/features/sync/models/outbox_op.dart';

import '../helpers/fake_http.dart';
import '../helpers/sale_helpers.dart';
import '../helpers/test_env.dart';

void main() {
  late TestEnv env;
  setUp(() => env = TestEnv());
  tearDown(() => env.dispose());

  test('first sync asks for the full master data and stores it', () async {
    env.serveSync();
    final report = await env.engine.run();
    expect(report.ok, isTrue);
    final req = env.http.where('POST', '/sync').single.body as Map<String, dynamic>;
    expect(req['include_master'], true);
    expect(req['device_id'], 'device-1');
    expect(req['pricelist_versions'], isEmpty);
    expect(await env.master.partnerCount(), 3);
    expect((await env.master.allProducts()).length, 3);
    expect((await env.master.taxesById()).keys, [3]);
    expect((await env.master.tiersFor(2))[9]!.length, 3);
    expect((await env.master.plan('2026-10-26')).map((e) => e.partner.id), [7, 8, 9]);
    expect(await env.master.vanStockSnapshot(), {9: 240.0, 10: 50.0, 11: 0.0});
    expect(await env.kv.get(KvKeys.cursor), '2026-10-26T09:00:05Z');
  });

  test('second sync is a delta that sends the pricelist versions it holds', () async {
    await env.initialSync();
    env.http.requests.clear();
    await env.engine.run();
    final req = env.http.where('POST', '/sync').single.body as Map<String, dynamic>;
    expect(req['include_master'], false);
    expect(req['cursor'], '2026-10-26T09:00:05Z');
    expect(req['pricelist_versions'], {'2': 'v1'});
  });

  test('operations go out in local_seq order with their sequence number, applied ones leave the outbox', () async {
    await env.initialSync();
    final a = await env.outbox.enqueue(type: OpType.visitStart, payload: {'visit_uuid': 'v1', 'partner_id': 7});
    final b = await env.outbox.enqueue(type: OpType.visitEnd, payload: {'visit_uuid': 'v1', 'outcome': 'no_sale'});
    env.http.requests.clear();
    final report = await env.engine.run();
    expect(report.applied, 2);
    final ops = ((env.http.where('POST', '/sync').first.body as Map)['ops'] as List).cast<Map<String, dynamic>>();
    expect(ops.map((o) => o['local_seq']), [a.localSeq, b.localSeq]);
    expect(ops.map((o) => o['uuid']), [a.uuid, b.uuid]);
    expect(await env.outbox.all(), isEmpty);
  });

  test('a duplicate result counts as applied', () async {
    await env.initialSync();
    await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    env.serveSync(results: (body) => [
          for (final op in (body['ops'] as List)) {'uuid': op['uuid'], 'status': 'duplicate', 'data': {'visit_id': 5}}
        ]);
    final report = await env.engine.run();
    expect(report.applied, 1);
    expect(await env.outbox.all(), isEmpty);
  });

  test('a rejected operation stays as an issue and keeps its message', () async {
    await env.initialSync();
    final op = await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    env.serveSync(results: (body) => [
          for (final o in (body['ops'] as List)) {'uuid': o['uuid'], 'status': 'rejected', 'code': 'not_found', 'message': 'Unknown customer'}
        ]);
    final report = await env.engine.run();
    expect(report.rejected, 1);
    final row = await env.outbox.byUuid(op.uuid);
    expect(row!.status, OutboxStatus.rejected);
    expect(row.lastCode, 'not_found');
    expect(row.lastError, 'Unknown customer');
    // Retry puts it back to pending.
    await env.engine.retry(row);
    expect((await env.outbox.byUuid(op.uuid))!.status, OutboxStatus.pending);
  });

  test('conflict status is kept as conflict', () async {
    await env.initialSync();
    final op = await env.outbox.enqueue(type: OpType.loadAccept, refUuid: '12', payload: {'load_id': 12, 'lines': []});
    env.serveSync(results: (body) => [
          for (final o in (body['ops'] as List)) {'uuid': o['uuid'], 'status': 'conflict', 'code': 'not_allowed', 'message': 'Already accepted'}
        ]);
    await env.engine.run();
    expect((await env.outbox.byUuid(op.uuid))!.status, OutboxStatus.conflict);
  });

  test('offline: nothing is lost, the run reports offline, then the queue flushes when the network is back', () async {
    await env.initialSync();
    await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    await env.outbox.enqueue(type: OpType.visitEnd, payload: {});
    env.http.offline = true;
    var report = await env.engine.run();
    expect(report.offline, isTrue);
    expect((await env.outbox.all()).length, 2);
    expect((await env.outbox.all()).every((o) => o.status == OutboxStatus.pending && o.attempts == 0), isTrue,
        reason: 'a lost connection does not count as an attempt');
    env.http.offline = false;
    report = await env.engine.run();
    expect(report.ok, isTrue);
    expect(await env.outbox.all(), isEmpty);
  });

  test('server error: retry with backoff, then the same uuid is sent again', () async {
    await env.initialSync();
    final op = await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    env.http.on('POST', '/sync', (_) => FakeResponse.error(500, 'error', 'boom'));
    final report = await env.engine.run();
    expect(report.ok, isFalse);
    var row = await env.outbox.byUuid(op.uuid);
    expect(row!.status, OutboxStatus.pending);
    expect(row.attempts, 1);
    expect(row.nextAttemptAt, isNotNull);
    env.serveSync();
    await env.engine.run(ignoreBackoff: true);
    expect(await env.outbox.all(), isEmpty);
  });

  test('130 queued operations go out in two requests of at most 100', () async {
    await env.initialSync();
    for (var i = 0; i < 130; i++) {
      await env.outbox.enqueue(type: OpType.visitStart, payload: {'i': i});
    }
    env.http.requests.clear();
    await env.engine.run();
    final sizes = [for (final r in env.http.where('POST', '/sync')) ((r.body as Map)['ops'] as List).length];
    expect(sizes.first, 100);
    expect(sizes.reduce((a, b) => a + b), 130);
    expect(await env.outbox.all(), isEmpty);
  });

  test('the server answer never overwrites the effect of a pending local sale (stock and balance)', () async {
    await env.initialSync();
    await _saleOf(env, partnerId: 7, productId: 9, qty: 10, cash: 5); // 10 units, part credit
    // Server snapshot is still 240 (it has not seen the sale): effective stock must show 230.
    env.serveSync(results: (b) => [], answer: () => masterAnswer());
    // Offline: the sale stays pending.
    env.http.offline = true;
    await env.engine.run();
    env.http.offline = false;
    expect((await env.ledger.effectiveStock())[9], 230.0);
    final effects = await env.ledger.effectsFor(7);
    expect(effects.balanceDelta, greaterThan(0));
  });

  test('once the sale is applied the snapshot of the same answer takes over (no double deduction)', () async {
    await env.initialSync();
    await _saleOf(env, partnerId: 7, productId: 9, qty: 10, cash: 12.6);
    env.serveSync(
      data: {'van_sale': {'order_id': 1, 'invoice_id': 40, 'invoice_name': 'INV/2026/0040', 'balance': 1250.0, 'verify_url': 'http://x/vs/verify/abc', 'flags': <String>[]}},
      answer: () => masterAnswer(vanStock: [
        {'product_id': 9, 'qty': 230.0},
        {'product_id': 10, 'qty': 50.0},
      ]),
    );
    await env.engine.run();
    expect((await env.ledger.effectiveStock())[9], 230.0);
    final sale = (await env.ledger.history()).single;
    expect(sale.status, 'synced');
    expect(sale.invoiceName, 'INV/2026/0040');
    final bundle = await env.ledger.getSale((await env.db.select(env.db.sales).get()).single.uuid);
    expect(bundle!.sale.verifyUrl, 'http://x/vs/verify/abc');
  });

  test('files in a payload are sent as base64 and a missing file is dropped, not fatal', () async {
    final dir = Directory.systemTemp.createTempSync('vs_files');
    final f = File('${dir.path}/sig.png')..writeAsBytesSync([1, 2, 3]);
    final wire = await SyncEngine.wirePayload({
      'signature_file': f.path,
      'payments': [
        {'pdc': {'photo_file': '${dir.path}/missing.jpg', 'check_no': '1'}}
      ]
    });
    expect(wire['signature_b64'], base64Encode([1, 2, 3]));
    expect(wire.containsKey('signature_file'), isFalse);
    final pdc = ((wire['payments'] as List).single as Map)['pdc'] as Map;
    expect(pdc.containsKey('photo_b64'), isFalse);
    expect(pdc['check_no'], '1');
    dir.deleteSync(recursive: true);
  });

  test('last_local_seq of the answer raises the device counter', () async {
    env.serveSync(answer: () => masterAnswer(lastLocalSeq: 900));
    await env.engine.run();
    final op = await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    expect(op.localSeq, 901);
  });

  test('a customer created offline gets its real id everywhere after customer_create is applied', () async {
    await env.initialSync();
    final p = await env.customers.create(name: 'New Shop', lat: 25.2, lng: 55.3);
    expect(p.id, lessThan(0));
    final visit = await env.visits.start(partner: p, planned: false);
    expect(visit.partnerId, p.id);
    await env.outbox.enqueue(type: OpType.vanSale, partnerId: p.id, payload: {'partner_id': p.id});
    env.http.requests.clear();
    env.serveSync(data: {'customer_create': {'partner_id': 321}});
    await env.engine.run();
    expect(await env.master.getPartner(p.id), isNull);
    expect(await env.master.getPartner(321), isNotNull);
    expect((await env.visits.getVisit(visit.uuid))!.partnerId, 321);
    // Every request up to the customer_create carried the temporary id; the sale that came after carries the real one.
    final bodies = [for (final r in env.http.where('POST', '/sync')) r.body as Map];
    final sale = bodies.expand((b) => (b['ops'] as List)).cast<Map>().firstWhere((o) => o['type'] == OpType.vanSale);
    expect((sale['payload'] as Map)['partner_id'], 321);
  });

  test('sync status moves through syncing and back to idle', () async {
    env.serveSync();
    final seen = <SyncPhase>[];
    final sub = env.engine.statusStream.listen((s) => seen.add(s.phase));
    await env.engine.run();
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();
    expect(seen, containsAllInOrder([SyncPhase.syncing, SyncPhase.idle]));
    expect(env.engine.status.lastSyncAt, isNotNull);
  });
}

/// A sale of [qty] units of [productId] with [cash] paid and the rest on credit.
Future<void> _saleOf(TestEnv env, {required int partnerId, required int productId, required double qty, required double cash}) =>
    makeSale(env, partnerId: partnerId, productId: productId, qty: qty, cash: cash);
