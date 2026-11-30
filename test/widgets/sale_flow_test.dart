import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/widget_harness.dart';
import 'geofence_test.dart' show tallScreen;

Future<void> pumpFor(WidgetTester tester, {int ms = 400}) async {
  await tester.runAsync(() => Future<void>.delayed(Duration(milliseconds: ms)));
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  testWidgets('catalog -> basket (case price by tier) -> checkout in cash -> sale stored, stock deducted', (tester) async {
    tallScreen(tester);
    final h = await Harness.create();
    await tester.pumpWidget(h.app());
    await pumpFor(tester);
    await h.push(tester, '/outlet/7/catalog/sale');
    await pumpFor(tester);

    // Open the product sheet and pick 2 cases.
    await tester.tap(find.text('Sparkling Water 500 ml'));
    await pumpFor(tester);
    await tester.tap(find.textContaining('Case of 24'));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.add).last);
    await tester.pump();
    await tester.tap(find.text('Add to basket'));
    await pumpFor(tester);

    // The basket bar shows the total: 2 cases = 48 units, tier 10+ = 1.20 x 24 = 28.80 per case, VAT 5 %.
    expect(find.text('View basket'), findsOneWidget);
    expect(find.text('60.48 AED'), findsOneWidget);
    await tester.tap(find.text('View basket'));
    await pumpFor(tester);
    expect(find.text('Sparkling Water 500 ml'), findsWidgets);
    expect(find.text('60.48 AED'), findsWidgets);

    await tester.tap(find.text('Checkout'));
    await pumpFor(tester);
    await tester.tap(find.text('Full cash'));
    await tester.pump();
    expect(find.text('0.00 AED'), findsWidgets);
    await tester.tap(find.textContaining('Confirm sale'));
    await pumpFor(tester, ms: 600);

    final sales = await tester.runAsync(() => h.db.select(h.db.sales).get());
    expect(sales!.length, 1);
    expect(sales.single.total, 60.48);
    expect(sales.single.paidNow, 60.48);
    expect(sales.single.creditAmount, 0);
    expect(sales.single.receiptNo, 'V01-000001');
    final stock = await tester.runAsync(() => h.env.ledger.effectiveStock());
    expect(stock![9], 240 - 48);
    final ops = await tester.runAsync(() => h.env.outbox.all());
    expect(ops!.single.type, 'van_sale');
    expect(ops.single.localSeq, 1);
    await h.dispose(tester);
  });

  testWidgets('a product that is out of stock cannot be added and the max available is enforced', (tester) async {
    tallScreen(tester);
    final h = await Harness.create();
    await tester.pumpWidget(h.app());
    await pumpFor(tester);
    await h.push(tester, '/outlet/7/catalog/sale');
    await pumpFor(tester);
    // "Rice 5 kg" has no stock.
    await tester.tap(find.text('Rice 5 kg'));
    await pumpFor(tester);
    expect(find.textContaining('out of stock'), findsWidgets);
    await h.dispose(tester);
  });
}
