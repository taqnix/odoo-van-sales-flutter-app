import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/core/l10n/l10n.dart';
import 'package:taqnix_van_sales_app/features/route/screens/route_screen.dart';

import '../helpers/widget_harness.dart';

void main() {
  testWidgets('the route lists today\'s outlets in sequence with status, balance and distance (English)', (tester) async {
    final h = await Harness.create();
    await tester.pumpWidget(h.appWith(const RouteScreen()));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Al Noor Mini Market'), findsOneWidget);
    expect(find.text('Palm Convenience'), findsOneWidget);
    expect(find.text('Marina Fresh Mart'), findsOneWidget);
    expect(find.text('To visit'), findsNWidgets(3));
    expect(find.textContaining('Balance'), findsWidgets);
    expect(find.text('0 of 3 visits'), findsOneWidget);
    await h.dispose(tester);
  });

  testWidgets('the route is mirrored and translated in Arabic', (tester) async {
    final h = await Harness.create(language: 'ar');
    await tester.pumpWidget(h.appWith(const RouteScreen()));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
    await tester.pump(const Duration(milliseconds: 400));
    final context = tester.element(find.byType(RouteScreen));
    expect(context.l10n.statusToVisit, 'للزيارة');
    expect(find.text('للزيارة'), findsNWidgets(3));
    expect(Directionality.of(context), TextDirection.rtl);
    await h.dispose(tester);
  });

  testWidgets('a started and a finished visit change the status of the stops', (tester) async {
    final h = await Harness.create();
    final p7 = (await tester.runAsync(() => h.env.master.getPartner(7)))!;
    final p8 = (await tester.runAsync(() => h.env.master.getPartner(8)))!;
    await tester.runAsync(() async {
      final v = await h.env.visits.start(partner: p7, planned: true, lat: outletLat, lng: outletLng);
      await h.env.visits.end(v.uuid, outcome: 'no_sale', noSaleReasonId: 1);
      await h.env.visits.start(partner: p8, planned: true);
    });
    await tester.pumpWidget(h.appWith(const RouteScreen()));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('No sale'), findsOneWidget);
    expect(find.text('Visiting'), findsOneWidget);
    expect(find.text('To visit'), findsOneWidget);
    expect(find.text('1 of 3 visits'), findsOneWidget);
    await h.dispose(tester);
  });
}
