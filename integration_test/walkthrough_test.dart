// DEVELOPMENT HELPER, not part of the app: a scripted walk-through of the whole product on a simulator or phone against a
// running Odoo (or `tool/fake_vs_server.dart`): sign in, accept the load, the route, the geofence, sales in two UoMs,
// cash + credit, PDC, collection, returns, printing, offline mode, sync issues, settlement. It drives the real app (real
// database, real HTTP, real GPS) and checks the server side afterwards.
//
//   flutter test integration_test/walkthrough_test.dart -d <simulator id> \
//     --dart-define=SITE_URL=http://localhost:8197 --dart-define=DEBUG_LOGIN=ahmed@vanco.example \
//     --dart-define=DEBUG_PASSWORD=ahmed-pass-1
//
// Optional host helper: when `/tmp/vs_walk/` exists, the test asks the host (see `HostBridge`) to move the simulated GPS
// (`xcrun simctl location`) and to take screenshots (`xcrun simctl io screenshot`).

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:integration_test/integration_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taqnix_van_sales_app/app.dart';
import 'package:taqnix_van_sales_app/core/constants/app_config.dart';
import 'package:taqnix_van_sales_app/core/db/app_database.dart';
import 'package:taqnix_van_sales_app/core/l10n/locale_provider.dart';
import 'package:taqnix_van_sales_app/core/providers.dart';
import 'package:taqnix_van_sales_app/core/router/app_router.dart';
import 'package:taqnix_van_sales_app/core/service_providers.dart';
import 'package:taqnix_van_sales_app/core/services/image_picker_service.dart';
import 'package:taqnix_van_sales_app/features/master/models/product.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/paper_width.dart';
import 'package:taqnix_van_sales_app/features/printing/providers/printing_providers.dart';
import 'package:taqnix_van_sales_app/features/printing/transport/fake_printer_transport.dart';
import 'package:taqnix_van_sales_app/features/sales/providers/basket_provider.dart';
import 'package:taqnix_van_sales_app/features/session/data/session_store.dart';
import 'package:taqnix_van_sales_app/features/session/providers/session_provider.dart';
import 'package:taqnix_van_sales_app/features/sync/models/outbox_op.dart';

/// Talks to the host through files in /tmp/vs_walk (the simulator shares the Mac's file system).
class HostBridge {
  static final _dir = Directory('/tmp/vs_walk');
  static bool get available => _dir.existsSync();

  static Future<void> run(String line) async {
    if (!available) return;
    final done = File('${_dir.path}/done');
    if (done.existsSync()) done.deleteSync();
    File('${_dir.path}/req').writeAsStringSync(line);
    final end = DateTime.now().add(const Duration(seconds: 25));
    while (!done.existsSync() && DateTime.now().isBefore(end)) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
  }
}

class _FakePicker implements ImagePickerService {
  _FakePicker(this.bytes);
  final Uint8List bytes;
  @override
  Future<Uint8List?> pick(PickSource source) async => bytes;
}

/// A believable photo of a check (a light sheet with some lines) for the PDC and damage photos.
Uint8List _checkPhoto() {
  final image = img.Image(width: 900, height: 420);
  img.fill(image, color: img.ColorRgb8(236, 240, 230));
  img.drawRect(image, x1: 20, y1: 20, x2: 880, y2: 400, color: img.ColorRgb8(60, 90, 70), thickness: 4);
  for (var i = 0; i < 6; i++) {
    img.drawLine(image, x1: 60, y1: 110 + i * 45, x2: 840 - (i == 5 ? 400 : 0), y2: 110 + i * 45, color: img.ColorRgb8(120, 140, 130), thickness: 2);
  }
  img.fillRect(image, x1: 60, y1: 40, x2: 300, y2: 80, color: img.ColorRgb8(60, 90, 70));
  return Uint8List.fromList(img.encodeJpg(image, quality: 85));
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('full van sales walk-through', (tester) async {
    await initializeDateFormatting();
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    final store = SessionStore(prefs, SecureTokenStorage());
    await SecureTokenStorage().delete();
    await store.load();
    final db = AppDatabase.open();
    await db.clearAll();
    final printer = FakePrinterTransport(connected: false);
    final walk = _Walk(tester, db);

    await tester.pumpWidget(ProviderScope(
      retry: (_, _) => null,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        sessionStoreProvider.overrideWithValue(store),
        databaseProvider.overrideWithValue(db),
        imagePickerServiceProvider.overrideWithValue(_FakePicker(_checkPhoto())),
        printerTransportProvider.overrideWithValue(printer),
      ],
      child: const VanSalesApp(),
    ));
    walk.container = ProviderScope.containerOf(tester.element(find.byType(VanSalesApp)));
    walk.printer = printer;
    await walk.run();
  }, timeout: const Timeout(Duration(minutes: 25)));
}

class _Walk {
  _Walk(this.tester, this.db);

  final WidgetTester tester;
  final AppDatabase db;
  late ProviderContainer container;
  late FakePrinterTransport printer;
  final List<String> log = [];

  // ------------------------------------------------------------------ helpers

  void say(String m) {
    log.add(m);
    debugPrint('WALK $m');
  }

  Future<void> settle([int ms = 700]) async {
    final end = DateTime.now().add(Duration(milliseconds: ms));
    while (DateTime.now().isBefore(end)) {
      await tester.pump(const Duration(milliseconds: 80));
    }
  }

  Future<void> waitFor(Finder f, {int seconds = 40, String? why}) async {
    final end = DateTime.now().add(Duration(seconds: seconds));
    while (DateTime.now().isBefore(end)) {
      await tester.pump(const Duration(milliseconds: 100));
      if (f.evaluate().isNotEmpty) return;
    }
    await HostBridge.run('shot FAIL');
    throw TestFailure('Timed out waiting for ${why ?? f.toString()}');
  }

  Future<void> tapText(String text, {int index = 0, bool last = false, int seconds = 40}) async {
    final f = find.text(text);
    await waitFor(f, seconds: seconds);
    final target = last ? f.last : f.at(index);
    await tester.ensureVisible(target);
    await tester.tap(target, warnIfMissed: false);
    await settle(500);
  }

  Future<void> tap(Finder f, {int seconds = 40}) async {
    await waitFor(f, seconds: seconds);
    await tester.ensureVisible(f.first);
    await tester.tap(f.first, warnIfMissed: false);
    await settle(500);
  }

  Future<void> scrollTo(Finder f) async {
    if (f.evaluate().isNotEmpty) {
      await tester.ensureVisible(f.first);
      await settle(200);
      return;
    }
    final scrollable = find.byType(Scrollable).last;
    await tester.scrollUntilVisible(f, 250, scrollable: scrollable, maxScrolls: 40);
    await settle(200);
  }

  Future<void> scrollTop() async {
    final lists = find.byType(Scrollable);
    if (lists.evaluate().isEmpty) return;
    for (var i = 0; i < 4; i++) {
      await tester.drag(lists.first, const Offset(0, 900), warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 150));
    }
    await settle(300);
  }

  Future<void> shot(String name) async {
    await settle(900);
    await HostBridge.run('shot $name');
    say('screenshot $name');
  }

  Future<void> goto(String route) async {
    container.read(routerProvider).push(route);
    await settle(900);
  }

  /// Pops every pushed page and selects a tab.
  Future<void> tab(String label) async {
    final router = container.read(routerProvider);
    var guard = 0;
    while (router.canPop() && guard++ < 10) {
      router.pop();
      await settle(300);
    }
    final f = find.descendant(of: find.byType(NavigationBar), matching: find.text(label));
    await tap(f);
    await settle(600);
  }

  Finder get hint0 => find.byWidgetPredicate((w) => w is TextField && w.decoration?.hintText == '0');

  Future<void> enter(Finder f, String text) async {
    await waitFor(f);
    await tester.ensureVisible(f.first);
    await tester.enterText(f.first, text);
    await settle(300);
  }

  /// Sets a text field's text through its editable state (works when the platform keyboard is not attached).
  Future<void> setText(Finder f, String text) async {
    await waitFor(f);
    final editable = find.descendant(of: f.first, matching: find.byType(EditableText));
    final st = tester.state<EditableTextState>(editable.first);
    st.userUpdateTextEditingValue(TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length)), SelectionChangedCause.keyboard);
    await settle(500);
  }

  Future<void> hideKeyboard() async {
    FocusManager.instance.primaryFocus?.unfocus();
    await settle(300);
  }

  Future<void> draw() async {
    final pad = find.byKey(const ValueKey('signature-pad'));
    await waitFor(pad);
    final c = tester.getCenter(pad);
    final g = await tester.startGesture(c + const Offset(-110, 10));
    for (final d in const [Offset(30, -50), Offset(30, 60), Offset(30, -60), Offset(30, 50), Offset(40, -30), Offset(40, 20)]) {
      await g.moveBy(d);
      await tester.pump(const Duration(milliseconds: 40));
    }
    await g.up();
    await settle(300);
    await tapText('Save signature');
    await settle(900);
  }

  Future<void> syncNow() async {
    final r = await container.read(syncControllerProvider).syncNow(force: true);
    say('sync ok=${r.ok} offline=${r.offline} pushed=${r.pushed} applied=${r.applied} rejected=${r.rejected} ${r.error ?? ''}');
    await settle(800);
  }

  // ------------------------------------------------------------------ the walk

  Future<void> run() async {
    final site = AppConfig.siteUrl;
    say('server $site');
    await _login();
    await _loadAndDay();
    await _routeAndGeofence();
    await _sales();
    await _collections();
    await _returns();
    await _printing();
    await _stockAndHistory();
    await _offline();
    await _syncIssues();
    await _arabic();
    await _server();
    await _settlement();
    say('DONE');
  }

  Future<void> _login() async {
    await waitFor(find.text('Sign in'), why: 'login screen');
    await shot('app-login');
    if (AppConfig.debugLogin.isEmpty) {
      await enter(find.byType(TextFormField).first, 'ahmed@vanco.example');
      await enter(find.byType(TextFormField).last, 'ahmed-pass-1');
    }
    await hideKeyboard();
    await tapText('Sign in');
    await waitFor(find.textContaining('Hello,'), why: 'dashboard after sign-in');
    say('signed in as ${container.read(sessionProvider).user?.name}');
  }

  Future<void> _loadAndDay() async {
    final until = DateTime.now().add(const Duration(seconds: 25));
    while (find.textContaining('Loads waiting').evaluate().isEmpty && DateTime.now().isBefore(until)) {
      await settle(1000);
    }
    if (find.textContaining('Loads waiting').evaluate().isNotEmpty) {
      await tapText('Review loads');
      await waitFor(find.text('Waiting'));
      await tapText('Waiting');
      await waitFor(find.text('All correct'));
      await shot('app-load');
      // Sign and accept.
      final accept = find.text('Accept load');
      await scrollTo(accept);
      await tester.tap(accept.first, warnIfMissed: false);
      await settle(800);
      if (find.byKey(const ValueKey('signature-pad')).evaluate().isNotEmpty) await draw();
      await waitFor(find.textContaining('Load accepted'), why: 'load accepted message');
      await settle(1200);
      await syncNow();
    } else {
      say('no load waiting (accepted in an earlier run)');
    }
    await tab('Today');
    await scrollTop();
    await tapText('Start the day');
    await settle(800);
    say('load accepted, day started');
  }

  Future<void> _routeAndGeofence() async {
    // The phone is far south of the whole route (in the desert south of Dubai).
    await HostBridge.run('loc 24.85,55.15');
    await settle(1500);
    await tab('Route');
    await settle(2500);
    await shot('app-route');
    await goto('/route/map');
    await settle(6000);
    await shot('app-route-map');
    container.read(routerProvider).pop();
    await settle(600);

    final stops = (await container.read(masterRepositoryProvider).plan(_today())).where((e) => e.partner.hasLocation).toList();
    // The nearest stop to the phone is not the one we visit: take the first of the plan.
    final first = stops.first;
    say('first stop ${first.partner.name} at ${first.partner.latitude},${first.partner.longitude}');
    await tapText(first.partner.name);
    await waitFor(find.text('Start visit'));
    await shot('app-outlet');
    await tapText('Start visit');
    await waitFor(find.text('Retry'), why: 'geofence blocked screen');
    await shot('app-geofence-blocked');
    // Walk to the shop.
    await HostBridge.run('loc ${first.partner.latitude! + 0.0002},${first.partner.longitude}');
    await settle(2500);
    await tapText('Retry');
    await waitFor(find.text('End visit'), why: 'visit started');
    await settle(800);
    await shot('app-visit');
    say('visit started at ${first.partner.name}');
    _stop = first.partner.id;
    _stopName = first.partner.name;
  }

  int _stop = 0;
  String _stopName = '';
  late Product _p1;
  late Product _p2;
  final List<String> _saleUuids = [];

  String _today() {
    final n = DateTime.now();
    String two(int v) => v.toString().padLeft(2, '0');
    return '${n.year}-${two(n.month)}-${two(n.day)}';
  }

  Future<void> _sales() async {
    final master = container.read(masterRepositoryProvider);
    final stock = await container.read(ledgerRepositoryProvider).effectiveStock();
    final all = await master.allProducts();
    // A product with at least two cases in the van (scanned twice) and another one with some units (scanned once).
    final caseProduct = all.firstWhere((p) => p.uoms.any((u) => u.factor > 1 && (u.barcode ?? '').isNotEmpty && (stock[p.id] ?? 0) >= u.factor));
    final caseUom = caseProduct.uoms.firstWhere((u) => u.factor > 1 && (u.barcode ?? '').isNotEmpty);
    final unitProduct = all.firstWhere((p) => p.id != caseProduct.id && p.barcode.isNotEmpty && (stock[p.id] ?? 0) >= 6);
    _p1 = unitProduct;
    _p2 = caseProduct;
    await container.read(printerRepositoryProvider).selectDefault(printer.fakeDevice, paperMm: 58);
    say('products ${unitProduct.name} (unit scan) and ${caseProduct.name} (${caseUom.name} scan)');

    await tapText('New sale');
    await waitFor(find.textContaining('in van'));
    if (const bool.fromEnvironment('NO_SUBMIT')) {
      // The demo data has several out-of-stock products: search for products that are all in the van.
      await setText(find.byType(TextField).first, 'Sunny');
      await settle(1500);
    }
    await shot('app-catalog');
    if (const bool.fromEnvironment('NO_SUBMIT')) {
      await setText(find.byType(TextField).first, '');
      await settle(800);
    }

    // Scan: the unit barcode adds one unit, the packaging barcode adds a case.
    await tap(find.byIcon(Icons.qr_code_scanner));
    await waitFor(find.byType(TextField));
    await enter(find.byType(TextField).last, unitProduct.barcode);
    await tapText('Add');
    await settle(1200);
    await enter(find.byType(TextField).last, caseUom.barcode!);
    await tapText('Add');
    await settle(1200);
    await enter(find.byType(TextField).last, unitProduct.barcode);
    await tapText('Add');
    await settle(1500);
    await hideKeyboard();
    await settle(800);
    await shot('app-scanner');
    final router = container.read(routerProvider);
    router.pop();
    await settle(800);
    await tap(find.text('View basket'));
    await waitFor(find.text('Checkout'));
    // A discount on the first line, when the company allows one.
    final discount = find.text('Add discount');
    if (discount.evaluate().isNotEmpty) {
      await tester.tap(discount.first);
      await settle(600);
      await enter(find.byType(TextField).last, '3');
      await tapText('OK');
      await settle(600);
    }
    // One more unit of the first product with the stepper.
    await shot('app-basket');
    await tapText('Checkout');
    await waitFor(find.text('Full cash'));
    // Pay part in cash: half of the total, the rest stays on credit.
    final cashField = hint0.first;
    await enter(cashField, '10');
    await hideKeyboard();
    await scrollTop();
    await shot('app-checkout');
    await tapText(_confirmLabel());
    await _afterConfirm(receiptShot: 'app-receipt');
    say('sale 1 done, printed jobs ${printer.jobs.length}');

    // A second, booking-free sale paid with cash + PDC to capture the PDC sheet.
    await tapText('New sale');
    await waitFor(find.textContaining('in van'));
    await scrollTo(find.text(unitProduct.name));
    await tapText(unitProduct.name);
    await waitFor(find.text('Add to basket'));
    await tapText('Add to basket');
    await settle(900);
    await tap(find.text('View basket'));
    await tapText('Checkout');
    await waitFor(find.text('Full cash'));
    await tapText('Check details');
    await waitFor(find.text('Post-dated check'));
    final sheetFields = find.descendant(of: find.byType(BottomSheet), matching: find.byType(TextField));
    await enter(sheetFields.first, '778123');
    await enter(sheetFields.at(1), 'Emirates NBD');
    await hideKeyboard();
    await tester.tap(find.descendant(of: find.byType(BottomSheet), matching: find.text('Take photo')), warnIfMissed: false);
    await settle(2500);
    await shot('app-pdc');
    await tapText('Save');
    await settle(800);
    await enter(hint0.last, '1');
    await hideKeyboard();
    await tapText(_confirmLabel());
    await _afterConfirm();
    say('sale 2 (PDC) done');
    // End the first visit, walk to the next customer (the one with the highest balance) and start its visit.
    await tapText('End visit');
    await settle(900);
    await tapText('End visit', last: true);
    await settle(1200);
    final plan = await master.plan(_today());
    final next = (plan.where((e) => e.partner.id != _stop && e.partner.hasLocation && !e.partner.blocked).toList()
          ..sort((a, b) => b.partner.credit.balance.compareTo(a.partner.credit.balance)))
        .first;
    await HostBridge.run('loc ${next.partner.latitude! + 0.0002},${next.partner.longitude}');
    await settle(2500);
    await tab('Route');
    await scrollTo(find.text(next.partner.name));
    await tapText(next.partner.name);
    await waitFor(find.text('Start visit'));
    await tapText('Start visit');
    await waitFor(find.text('End visit'), why: 'second visit started');
    _stop = next.partner.id;
    _stopName = next.partner.name;
    say('second visit at $_stopName');
  }

  String _confirmLabel() {
    for (final e in find.byType(Text).evaluate()) {
      final w = e.widget as Text;
      final d = w.data ?? '';
      if (d.startsWith('Confirm sale')) return d;
    }
    return 'Confirm sale';
  }

  Future<void> _afterConfirm({String? receiptShot}) async {
    // Credit warning dialog (soft limit) or the receipt.
    await settle(1200);
    if (find.text('Continue anyway').evaluate().isNotEmpty) {
      await tapText('Continue anyway');
      await settle(1200);
    }
    await waitFor(find.byIcon(Icons.print_outlined), why: 'receipt screen');
    await waitFor(find.textContaining('Printed on'), why: 'automatic print to the printer', seconds: 30);
    await settle(1500);
    if (receiptShot != null) {
      // 58 mm: the bottom of the receipt (items, totals, payments, balance, QR); 80 mm: the middle (items and totals).
      await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -4000), warnIfMissed: false);
      await settle(900);
      await shot('$receiptShot-58');
      final prefs = container.read(printerPrefsProvider);
      await container.read(printerPrefsProvider.notifier).update(prefs.copyWith(paper: PaperWidth.mm80));
      await settle(3500);
      await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, 380), warnIfMissed: false);
      await settle(900);
      await shot('$receiptShot-80');
      await container.read(printerPrefsProvider.notifier).update(prefs.copyWith(paper: PaperWidth.mm58));
      await settle(2500);
    }
    final sales = await db.select(db.sales).get();
    if (sales.isNotEmpty) _saleUuids.add(sales.last.uuid);
    await tapText('Done');
    await settle(800);
  }

  Future<void> _collections() async {
    await tapText('Collect payment');
    await waitFor(find.textContaining('Record payment'));
    await settle(800);
    await enter(find.byType(TextField).first, '100');
    await hideKeyboard();
    await scrollTop();
    await shot('app-collect');
    await tap(find.textContaining('Record payment'));
    await _afterConfirm();
    say('collection done');
  }

  Future<void> _returns() async {
    final cfg = container.read(configProvider);
    final good = cfg.returnReasons.firstWhere((r) => r.condition == 'resellable');
    final bad = cfg.returnReasons.firstWhere((r) => r.condition == 'damaged');
    await tapText('Return');
    await waitFor(find.byType(TextField));
    await settle(1500);
    for (final p in [_p1, _p2]) {
      await setText(find.byType(TextField).first, p.name);
      await tapText(p.name, last: true);
      await waitFor(find.text('Add to basket'));
      await tapText('Add to basket');
      await settle(700);
    }
    await tap(find.text('View return'));
    await waitFor(find.text('Reason *'), why: 'return screen');
    final chips = find.text(good.name);
    await scrollTop();
    await scrollTo(chips.first);
    await tester.tap(chips.first, warnIfMissed: false);
    await settle(500);
    say('return reasons: ${good.name} / ${bad.name}');
    await scrollTo(find.text(bad.name).last);
    await tester.tap(find.text(bad.name).last, warnIfMissed: false);
    await settle(600);
    await scrollTo(find.text('Take photo').last);
    await tester.tap(find.text('Take photo').last, warnIfMissed: false);
    await settle(2500);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -820), warnIfMissed: false);
    await settle(700);
    await shot('app-return');
    await tap(find.textContaining('Confirm return'));
    await _afterConfirm();
    say('return done');
  }

  Future<void> _printing() async {
    // The offline sale, the end of the visit and the printer screen.
    await goto('/settings/printer');
    await settle(1500);
    await tapText('Test print');
    await settle(2500);
    await scrollTop();
    await shot('app-printer');
    say('test print jobs ${printer.jobs.length}');
    container.read(routerProvider).pop();
    await settle(600);
  }

  Future<void> _stockAndHistory() async {
    await tab('Stock');
    await settle(1500);
    await shot('app-stock');
    await tab('Receipts');
    await settle(1500);
    await shot('app-history');
    await tab('Settings');
    await settle(1000);
    await shot('app-settings');
  }

  Future<void> _offline() async {
    // A whole sale while the network is down: the visit, the sale and the receipt work, the chip says offline.
    final connectivity = container.read(connectivityServiceProvider);
    connectivity.setSimulatedOffline(true);
    await settle(800);
    await tab('Route');
    await tapText(_stopName);
    await waitFor(find.text('End visit'), why: 'the open visit');
    await tapText('New sale');
    await waitFor(find.textContaining('in van'));
    await setText(find.byType(TextField).first, _p1.name);
    await tapText(_p1.name, last: true);
    await waitFor(find.text('Add to basket'));
    await tapText('Add to basket');
    await settle(700);
    await tap(find.text('View basket'));
    await tapText('Checkout');
    await tapText('Full cash');
    await tap(find.textContaining('Confirm sale'));
    await _afterConfirm();
    await tapText('End visit');
    await settle(900);
    await tapText('End visit', last: true);
    await settle(1200);
    await tab('Today');
    await scrollTop();
    await settle(900);
    await shot('app-offline');
    final pending = await container.read(outboxRepositoryProvider).inFlightCount();
    say('offline: $pending operations waiting');
    expect(pending, greaterThanOrEqualTo(2));
    connectivity.setSimulatedOffline(false);
    container.read(syncControllerProvider).onOnline();
    final end = DateTime.now().add(const Duration(seconds: 60));
    while (DateTime.now().isBefore(end) && await container.read(outboxRepositoryProvider).inFlightCount() > 0) {
      await settle(1000);
    }
    final left = await container.read(outboxRepositoryProvider).inFlightCount();
    say('after reconnect: $left operations waiting');
    expect(left, 0, reason: 'the outbox flushed when the network came back');
  }

  Future<void> _syncIssues() async {
    final outbox = container.read(outboxRepositoryProvider);
    await outbox.enqueue(
      type: OpType.payment,
      partnerId: 99999999,
      payload: {'payment_uuid': 'walk-issue-${DateTime.now().millisecondsSinceEpoch}', 'partner_id': 99999999, 'mode_id': 1, 'amount': 10.0, 'receipt_no': 'V01-ISSUE'},
    );
    await syncNow();
    await goto('/settings/sync-issues');
    await waitFor(find.text('Rejected'));
    await shot('app-sync-issues');
    await tapText('Discard');
    await settle(700);
    await tap(find.byType(Checkbox));
    await tester.tap(find.text('Discard').last, warnIfMissed: false);
    await settle(1000);
    say('sync issue shown and discarded: ${await outbox.all()}');
    container.read(routerProvider).pop();
    await settle(600);
  }

  Future<void> _arabic() async {
    await container.read(localeSettingProvider.notifier).setLanguage('ar');
    await settle(1500);
    await tab('المسار');
    await settle(1500);
    await shot('app-ar-route');
    final notifier = container.read(basketProvider(BasketKey(_stop, 'sale')).notifier);
    await notifier.add(_p1, qty: 3);
    await notifier.add(_p2, uom: _p2.uoms.firstWhere((u) => u.factor > 1), qty: 1);
    await goto('/outlet/$_stop/basket/sale');
    await settle(1500);
    await shot('app-ar-basket');
    notifier.clear();
    container.read(routerProvider).pop();
    await settle(500);
    await goto('/receipt/sale/${_saleUuids.first}');
    await settle(4000);
    await shot('app-ar-receipt');
    container.read(routerProvider).pop();
    await settle(1500);
    await container.read(localeSettingProvider.notifier).setLanguage('en');
    await settle(1200);
  }

  Future<void> _server() async {
    await syncNow();
    final api = container.read(apiClientProvider);
    final sales = await db.select(db.sales).get();
    for (final s in sales) {
      expect(s.status, 'synced', reason: 'sale ${s.receiptNo} reached Odoo');
      expect(s.invoiceName, isNotEmpty);
      final r = await api.orderReceipt(s.serverOrderId!);
      say('server receipt ${s.receiptNo}: ${r['invoice_name']} total=${(r['totals'] as Map)['total']} verify=${r['verify_url']}');
      expect(((r['totals'] as Map)['total'] as num).toDouble(), closeTo(s.total, 0.011));
    }
    final rets = await db.select(db.returns).get();
    for (final r in rets) {
      expect(r.status, 'synced');
      say('return ${r.receiptNo}: ${r.creditNoteName}');
    }
    final cols = await db.select(db.collections).get();
    for (final c in cols) {
      expect(c.status, 'synced');
    }
    await tab('Today');
    await scrollTop();
    await settle(900);
    await shot('app-dashboard');
  }

  Future<void> _settlement() async {
    await goto('/settlement');
    await waitFor(find.text('Expected cash'));
    await tapText('Next');
    await waitFor(find.text('Same as expected'));
    await tapText('Same as expected');
    await settle(2500);
    // One product is short by two units.
    final entries = (await container.read(settlementServiceProvider).plan()).entries;
    var at = entries.indexWhere((e) => e.expectedBase >= 4);
    if (at < 0) at = 0;
    final lastNegative = entries.lastIndexWhere((e) => e.expectedBase < 0);
    if (const bool.fromEnvironment('NO_SUBMIT') && lastNegative >= 0) {
      // Show the part of the list below the rows the demo server reports with negative stock.
      // The longest run of rows with non-negative expected stock; the difference goes on its first row with stock.
      var bestStart = 0, bestLen = 0, runStart = 0;
      for (var i = 0; i <= entries.length; i++) {
        if (i == entries.length || entries[i].expectedBase < 0) {
          if (i - runStart > bestLen) {
            bestLen = i - runStart;
            bestStart = runStart;
          }
          runStart = i + 1;
        }
      }
      final target = entries.indexWhere((e) => entries.indexOf(e) >= bestStart && e.expectedBase >= 4);
      if (target >= 0) at = target;
      final name = entries[at].product.name;
      await scrollTo(find.text(name));
      final y0 = tester.getCenter(find.text(name).first).dy;
      if (y0 > 330) {
        await tester.drag(find.byType(Scrollable).last, Offset(0, -(y0 - 330)), warnIfMissed: false);
        await settle(600);
      }
      final y = tester.getCenter(find.text(name).first).dy;
      final fields = find.byType(TextField).evaluate().toList();
      fields.sort((a, b) => (tester.getCenter(find.byElementPredicate((e) => e == a)).dy - y).abs().compareTo((tester.getCenter(find.byElementPredicate((e) => e == b)).dy - y).abs()));
      await enter(find.byElementPredicate((e) => e == fields.first), '${(entries[at].expectedBase - 2).round()}');
      await hideKeyboard();
    } else {
      await enter(find.byType(TextField).at(at), '${(entries[at].expectedBase - 2).round()}');
    }
    await hideKeyboard();
    await settle(900);
    await shot('app-settlement-count');
    if (const bool.fromEnvironment('NO_SUBMIT')) {
      say('stopped before the cash step (NO_SUBMIT): nothing was submitted');
      return;
    }
    await tapText('Next');
    await waitFor(find.text('Cash handed over'));
    final summary = await container.read(settlementServiceProvider).plan();
    final declared = summary.money.expectedCash - 12.5;
    await enter(find.byType(TextField).first, declared.toStringAsFixed(2));
    await hideKeyboard();
    await settle(900);
    await shot('app-settlement-cash');
    await tapText('Next');
    await waitFor(find.text('Submit settlement'));
    await tap(find.widgetWithText(FilledButton, 'Sign'));
    await draw();
    await tapText('Submit settlement');
    await waitFor(find.text('Submit'), why: 'confirm dialog');
    await tapText('Submit', last: true);
    await settle(3000);
    await syncNow();
    await waitFor(find.textContaining('Submitted'), why: 'settlement state', seconds: 30);
    await shot('app-settlement-status');
    say('settlement submitted');
  }
}
