import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/session/models/remote_config.dart';
import 'package:taqnix_van_sales_app/features/tracking/domain/tracking_policy.dart';

import '../helpers/fake_http.dart';
import '../helpers/test_env.dart';

Fix fix(double lat, int secondsAfter, {double? speed, double? accuracy = 10}) =>
    Fix(lat: lat, lng: 55.27, accuracy: accuracy, speed: speed, time: DateTime.utc(2026, 10, 26, 9, 0, 0).add(Duration(seconds: secondsAfter)));

void main() {
  group('tracking policy', () {
    const shift = TrackingConfig(mode: TrackingMode.onShift, workStart: 7, workEnd: 19);
    test('on_shift runs in work hours, during a visit or after the day was opened', () {
      const p = TrackingPolicy(shift);
      expect(p.shouldRun(visiting: false, now: DateTime(2026, 10, 26, 10)), isTrue);
      expect(p.shouldRun(visiting: false, now: DateTime(2026, 10, 26, 21)), isFalse);
      expect(p.shouldRun(visiting: true, now: DateTime(2026, 10, 26, 21)), isTrue);
      expect(p.shouldRun(visiting: false, dayOpen: true, now: DateTime(2026, 10, 26, 21)), isTrue);
    });
    test('on_visit only runs during a visit; off never', () {
      expect(const TrackingPolicy(TrackingConfig(mode: TrackingMode.onJob)).shouldRun(visiting: false, now: DateTime(2026, 10, 26, 10)), isFalse);
      expect(const TrackingPolicy(TrackingConfig(mode: TrackingMode.onJob)).shouldRun(visiting: true, now: DateTime(2026, 10, 26, 10)), isTrue);
      expect(const TrackingPolicy(TrackingConfig()).shouldRun(visiting: true, dayOpen: true, now: DateTime(2026, 10, 26, 10)), isFalse);
    });
    test('adaptive interval: moving 30 s, still 300 s, half the frequency on a low battery', () {
      const p = TrackingPolicy(shift);
      expect(p.intervalFor(moving: true), const Duration(seconds: 30));
      expect(p.intervalFor(moving: false), const Duration(seconds: 300));
      expect(p.intervalFor(moving: true, batteryPercent: 15), const Duration(seconds: 60));
      expect(p.intervalFor(moving: true, batteryPercent: 15, charging: true), const Duration(seconds: 30));
    });
    test('a point is stored once the interval passed', () {
      const p = TrackingPolicy(shift);
      final a = fix(25.2, 0, speed: 5);
      expect(p.shouldRecord(fix: a), isTrue);
      expect(p.shouldRecord(last: a, fix: fix(25.2001, 10, speed: 5)), isFalse);
      expect(p.shouldRecord(last: a, fix: fix(25.2002, 31, speed: 5)), isTrue);
    });
  });

  group('tracking queue and upload', () {
    late TestEnv env;
    setUp(() => env = TestEnv());
    tearDown(() => env.dispose());

    Future<void> add(int n) async {
      for (var i = 0; i < n; i++) {
        await env.tracking.add(lat: 25.2, lng: 55.27, recordedAt: DateTime.utc(2026, 10, 26, 9).add(Duration(seconds: i)));
      }
    }

    test('the queue is capped, oldest points go first', () async {
      for (var i = 0; i < 12; i++) {
        await env.tracking.add(lat: 25.0 + i, lng: 55, recordedAt: DateTime.utc(2026, 10, 26, 9, i), cap: 10);
      }
      expect(await env.tracking.count(), 10);
      expect((await env.tracking.nextBatch(1)).single.lat, 27.0);
    });

    test('points are sent in batches to /tracking/batch and deleted after the answer', () async {
      await add(250);
      env.http.on('POST', '/tracking/batch', (req) => FakeResponse.ok({'accepted': (req.body['points'] as List).length, 'duplicates': 0, 'rejected': 0, 'next_interval_s': 30}));
      final r = await env.uploader.flush(batchSize: 100);
      expect(r.sent, 250);
      expect(await env.tracking.count(), 0);
      expect(env.http.where('POST', '/tracking/batch').map((e) => (e.body['points'] as List).length), [100, 100, 50]);
      final p = (env.http.where('POST', '/tracking/batch').first.body['points'] as List).first as Map;
      expect(p.containsKey('order_id'), isFalse);
      expect(p['uuid'], isNotEmpty);
    });

    test('offline keeps the points', () async {
      await add(5);
      env.http.offline = true;
      final r = await env.uploader.flush();
      expect(r.offline, isTrue);
      expect(await env.tracking.count(), 5);
    });
  });
}
