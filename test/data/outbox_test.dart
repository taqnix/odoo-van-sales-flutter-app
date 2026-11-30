import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/sync/data/outbox_repository.dart';
import 'package:taqnix_van_sales_app/features/sync/models/outbox_op.dart';

import '../helpers/test_env.dart';

void main() {
  late TestEnv env;
  setUp(() => env = TestEnv());
  tearDown(() => env.dispose());

  test('local_seq starts at 1, grows by one and is stored with the row', () async {
    final a = await env.outbox.enqueue(type: OpType.visitStart, payload: {'x': 1});
    final b = await env.outbox.enqueue(type: OpType.visitEnd, payload: {'x': 2});
    expect([a.localSeq, b.localSeq], [1, 2]);
    expect(await env.outbox.currentSeq(), 2);
  });

  test('a number is never reused after the row left the outbox', () async {
    final a = await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    await env.outbox.remove(a.uuid);
    final b = await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    expect(b.localSeq, 2);
  });

  test('the counter continues after the highest number the server saw (login answer)', () async {
    await env.outbox.raiseSeqTo(500);
    final a = await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    expect(a.localSeq, 501);
    await env.outbox.raiseSeqTo(10); // never goes back
    expect(await env.outbox.currentSeq(), 501);
  });

  test('clearing the local data keeps the counter', () async {
    await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    await env.db.clearAll();
    expect(await env.outbox.all(), isEmpty);
    final c = await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    expect(c.localSeq, 3);
  });

  test('a rolled back transaction does not consume a number', () async {
    try {
      await env.db.transaction(() async {
        await env.outbox.enqueue(type: OpType.visitStart, payload: {});
        throw StateError('boom');
      });
    } catch (_) {}
    expect(await env.outbox.currentSeq(), 0);
    expect(await env.outbox.all(), isEmpty);
  });

  test('operations are sent in local_seq order, at most 100 per batch', () async {
    for (var i = 0; i < 130; i++) {
      await env.outbox.enqueue(type: OpType.visitStart, payload: {'i': i});
    }
    final first = await env.outbox.nextBatch();
    expect(first.length, 100);
    expect(first.map((e) => e.localSeq).toList(), List.generate(100, (i) => i + 1));
    await env.outbox.markSending(first.map((e) => e.uuid));
    final second = await env.outbox.nextBatch();
    expect(second.length, 30);
    expect(second.first.localSeq, 101);
  });

  test('the batch stops after customer_create so later operations get the real id first', () async {
    await env.outbox.enqueue(type: OpType.visitStart, payload: {});
    await env.outbox.enqueue(type: OpType.customerCreate, payload: {});
    await env.outbox.enqueue(type: OpType.vanSale, payload: {});
    final batch = await env.outbox.nextBatch();
    expect(batch.map((e) => e.type), [OpType.visitStart, OpType.customerCreate]);
  });

  test('backoff: an operation that failed waits, order is strict', () async {
    final a = await env.outbox.enqueue(type: OpType.vanSale, payload: {});
    await env.outbox.enqueue(type: OpType.payment, payload: {});
    await env.outbox.markSending([a.uuid]);
    await env.outbox.markRetryLater([a.uuid], error: 'boom');
    expect(await env.outbox.nextBatch(), isEmpty, reason: 'the second op must not jump ahead of the waiting first one');
    await env.outbox.clearBackoff();
    expect((await env.outbox.nextBatch()).length, 2);
  });

  test('12 failed attempts park the operation as rejected', () async {
    final a = await env.outbox.enqueue(type: OpType.vanSale, payload: {});
    for (var i = 0; i < 12; i++) {
      await env.outbox.markRetryLater([a.uuid], error: 'boom');
    }
    final row = await env.outbox.byUuid(a.uuid);
    expect(row!.status, OutboxStatus.rejected);
    expect(row.lastCode, 'too_many_attempts');
  });

  test('backoff grows and is capped', () {
    final d1 = OutboxRepository.backoff(1);
    final d6 = OutboxRepository.backoff(6);
    final d30 = OutboxRepository.backoff(30);
    expect(d1.inSeconds, inInclusiveRange(2, 5));
    expect(d6.inSeconds, greaterThan(d1.inSeconds));
    expect(d30.inMinutes, lessThanOrEqualTo(10));
  });

  test('customer remapping rewrites the column and the payload', () async {
    await env.outbox.enqueue(type: OpType.vanSale, partnerId: -5, payload: {'partner_id': -5, 'x': 1});
    await env.outbox.remapPartnerId(-5, 77);
    final op = (await env.outbox.all()).single;
    expect(op.partnerId, 77);
    expect(op.payload['partner_id'], 77);
  });
}
