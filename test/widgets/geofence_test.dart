import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/visits/screens/visit_check_screen.dart';

import '../helpers/test_env.dart';
import '../helpers/widget_harness.dart';

/// A tall phone so that long screens are fully built.
void tallScreen(WidgetTester tester) {
  tester.view.physicalSize = const Size(1000, 3000);
  tester.view.devicePixelRatio = 2.5;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> settle(WidgetTester tester) async {
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  testWidgets('far from the outlet: the visit is blocked and the distance is shown', (tester) async {
    tallScreen(tester);
    final h = await Harness.create(fix: fixAt(25.30, 55.40));
    await tester.pumpWidget(h.appWith(const VisitCheckScreen(partnerId: 7)));
    await settle(tester);
    expect(find.text('You are not at the customer'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
    expect(find.textContaining(' km'), findsWidgets);
    expect(find.text('Supervisor override'), findsOneWidget);
    // Nothing was recorded.
    expect(await tester.runAsync(() => h.env.visits.openVisit()), isNull);
    await h.dispose(tester);
  });

  testWidgets('inside the geofence the visit starts at once and is queued with the distance', (tester) async {
    tallScreen(tester);
    final h = await Harness.create(fix: fixAt(outletLat + 0.0003, outletLng));
    await tester.pumpWidget(h.appWith(const VisitCheckScreen(partnerId: 7)));
    await settle(tester);
    final visit = await tester.runAsync(() => h.env.visits.openVisit());
    expect(visit, isNotNull);
    expect(visit!.inGeofence, isTrue);
    expect(visit.overrideReason, isNull);
    final ops = await tester.runAsync(() => h.env.outbox.all());
    expect(ops!.single.type, 'visit_start');
    expect(ops.single.payload['in_geofence'], true);
    expect(ops.single.payload['distance_m'], lessThan(100));
    await h.dispose(tester);
  });

  testWidgets('weak GPS accuracy blocks even when the distance is fine', (tester) async {
    tallScreen(tester);
    final h = await Harness.create(fix: fixAt(outletLat, outletLng, accuracy: 120));
    await tester.pumpWidget(h.appWith(const VisitCheckScreen(partnerId: 7)));
    await settle(tester);
    expect(find.text('GPS signal too weak'), findsOneWidget);
    await h.dispose(tester);
  });

  testWidgets('the supervisor override needs a reason and records in_geofence false with the reason', (tester) async {
    tallScreen(tester);
    final h = await Harness.create(fix: fixAt(25.30, 55.40));
    await tester.pumpWidget(h.appWith(const VisitCheckScreen(partnerId: 7)));
    await settle(tester);
    await tester.ensureVisible(find.text('Supervisor override'));
    await tester.tap(find.text('Supervisor override'));
    await tester.pump();
    await tester.ensureVisible(find.text('Start with override'));
    // Without a reason nothing happens.
    await tester.tap(find.text('Start with override'));
    await tester.pump();
    expect(await tester.runAsync(() => h.env.visits.openVisit()), isNull);
    await tester.enterText(find.byType(TextField), 'Shop is in a mall, GPS drifts');
    await tester.tap(find.text('Start with override'));
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    final visit = await tester.runAsync(() => h.env.visits.openVisit());
    expect(visit, isNotNull);
    expect(visit!.inGeofence, isFalse);
    expect(visit.overrideReason, 'Shop is in a mall, GPS drifts');
    final op = (await tester.runAsync(() => h.env.outbox.all()))!.single;
    expect(op.payload['override_reason'], 'Shop is in a mall, GPS drifts');
    expect(op.payload['in_geofence'], false);
    await h.dispose(tester);
  });

  testWidgets('without the override setting the override path is hidden', (tester) async {
    tallScreen(tester);
    final h = await Harness.create(fix: fixAt(25.30, 55.40), config: _noOverride());
    await tester.pumpWidget(h.appWith(const VisitCheckScreen(partnerId: 7)));
    await settle(tester);
    expect(find.text('Supervisor override'), findsNothing);
    expect(find.text('Retry'), findsOneWidget);
    await h.dispose(tester);
  });
}

Map<String, dynamic> _noOverride() => sampleConfigJson(geofence: {'allow_override_reason': false});
