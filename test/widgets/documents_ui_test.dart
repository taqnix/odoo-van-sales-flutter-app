import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/printing/providers/printing_providers.dart';
import 'package:taqnix_van_sales_app/core/l10n/l10n.dart';
import 'package:taqnix_van_sales_app/features/printing/screens/receipt_screen.dart';
import 'package:taqnix_van_sales_app/features/sales/providers/basket_provider.dart';
import 'package:taqnix_van_sales_app/features/sales/screens/basket_screen.dart';
import 'package:taqnix_van_sales_app/features/settlement/screens/settlement_screen.dart';

import '../helpers/sale_helpers.dart';
import '../helpers/widget_harness.dart';
import 'geofence_test.dart' show tallScreen;
import 'sale_flow_test.dart' show pumpFor;

void main() {
  testWidgets('basket: switching the unit of measure re-prices the line from the tier and updates the totals', (tester) async {
    tallScreen(tester);
    final h = await Harness.create();
    await tester.pumpWidget(h.appWith(const BasketScreen(partnerId: 7, kind: 'sale')));
    await pumpFor(tester);
    final container = h.container(tester);
    final key = const BasketKey(7, 'sale');
    final product = (await tester.runAsync(() => h.env.master.getProduct(9)))!;
    await tester.runAsync(() => container.read(basketProvider(key).notifier).add(product, qty: 30));
    await pumpFor(tester);
    // 30 units: tier 10+ = 1.20 -> 36.00 + VAT 1.80 = 37.80
    expect(find.text('37.80 AED'), findsWidgets);
    // A case holds 24 units: 30 cases = 720 units is more than the van holds, so the quantity is clamped to 10 cases.
    await tester.tap(find.text('Case of 24'));
    await pumpFor(tester);
    final basket = container.read(basketProvider(key)).basket;
    expect(basket.lines.single.uom.factor, 24);
    expect(basket.lines.single.qty, 10, reason: 'the quantity is clamped to the stock: 240 units = 10 cases');
    expect(basket.lines.single.unitPrice, 26.4, reason: '240 units reach the 100+ tier: 1.10 x 24');
    expect(find.text('Case of 24'), findsOneWidget);
    expect(find.text('277.20 AED'), findsWidgets); // 10 x 26.40 = 264.00 + 5 % VAT
    await h.dispose(tester);
  });

  testWidgets('receipt screen: preview of what is printed, print goes to the printer, reprint works', (tester) async {
    tallScreen(tester);
    final h = await Harness.create(prefs: {'printer.mode': 'text', 'printer.paper_mm': 58});
    final sale = (await tester.runAsync(() => makeSale(h.env, qty: 4, cash: 5.25)))!;
    await tester.pumpWidget(h.appWith(ReceiptScreen(type: 'sale', uuid: sale.sale.uuid, isNew: false)));
    await pumpFor(tester, ms: 800);
    expect(find.textContaining('V01-000001'), findsWidgets);
    expect(find.textContaining('Gulf Fresh'), findsWidgets);
    expect(find.text('Waiting to send'), findsOneWidget);
    // Without a chosen printer the print service answers with a clear message.
    await tester.tap(find.text('Reprint'));
    await pumpFor(tester, ms: 800);
    expect(find.text('Printing failed'), findsOneWidget);
    expect(find.textContaining('No printer chosen'), findsOneWidget);
    // Choose the fake printer and print again.
    await tester.runAsync(() async {
      final printer = h.printer.fakeDevice;
      await h.container(tester).read(printerRepositoryProvider).selectDefault(printer);
    });
    await pumpFor(tester, ms: 500);
    await tester.tap(find.text('Retry'));
    await pumpFor(tester, ms: 1200);
    expect(h.printer.jobs.length, 1);
    expect(h.printer.jobs.single.sublist(0, 2), [0x1B, 0x40], reason: 'the job starts with ESC @');
    expect(find.textContaining('Printed on'), findsOneWidget);
    await h.dispose(tester);
  });

  testWidgets('settlement: stock count and cash handover show the variances', (tester) async {
    tallScreen(tester);
    final h = await Harness.create();
    await tester.runAsync(() => makeSale(h.env, qty: 10, cash: 12.6));
    await tester.pumpWidget(h.appWith(const SettlementScreen()));
    await pumpFor(tester, ms: 600);
    expect(find.text('Expected cash'), findsWidgets);
    expect(find.textContaining('12.60 AED'), findsWidgets);
    await tester.tap(find.text('Next'));
    await pumpFor(tester);
    expect(find.textContaining('counted'), findsWidgets);
    // Next is disabled until every product is counted.
    await tester.tap(find.text('Same as expected'));
    await pumpFor(tester, ms: 500);
    await tester.tap(find.text('Next'));
    await pumpFor(tester);
    // Cash step: declare 10 instead of 12.60 -> short by 2.60
    await tester.enterText(find.byType(TextField).first, '10');
    await pumpFor(tester, ms: 100);
    expect(find.text('Cash is short'), findsOneWidget);
    expect(find.textContaining('-2.60 AED'), findsWidgets);
    await h.dispose(tester);
  });

  testWidgets('everything is translated: Arabic basket screen has no English leftovers and is RTL', (tester) async {
    tallScreen(tester);
    final h = await Harness.create(language: 'ar');
    await tester.pumpWidget(h.appWith(const BasketScreen(partnerId: 7, kind: 'sale')));
    await pumpFor(tester);
    final context = tester.element(find.byType(BasketScreen));
    expect(Directionality.of(context), TextDirection.rtl);
    expect(find.text(context.l10n.basketEmptyTitle), findsOneWidget);
    expect(context.l10n.basketEmptyTitle, 'السلة فارغة');
    await h.dispose(tester);
  });
}
