import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taqnix_van_sales_app/core/constants/app_config.dart';
import 'package:taqnix_van_sales_app/core/db/app_database.dart';
import 'package:taqnix_van_sales_app/core/utils/dates.dart';
import 'package:taqnix_van_sales_app/core/l10n/l10n.dart';
import 'package:taqnix_van_sales_app/core/widgets/product_image.dart';
import 'package:taqnix_van_sales_app/core/providers.dart';
import 'package:taqnix_van_sales_app/core/router/app_router.dart';
import 'package:taqnix_van_sales_app/core/service_providers.dart';
import 'package:taqnix_van_sales_app/core/services/attachment_store.dart';
import 'package:taqnix_van_sales_app/core/services/image_picker_service.dart';
import 'package:taqnix_van_sales_app/core/services/location_service.dart';
import 'package:taqnix_van_sales_app/core/theme/app_theme.dart';
import 'package:taqnix_van_sales_app/features/route/providers/route_providers.dart';
import 'package:taqnix_van_sales_app/features/session/data/session_store.dart';
import 'package:taqnix_van_sales_app/features/printing/providers/printing_providers.dart';
import 'package:taqnix_van_sales_app/features/printing/transport/fake_printer_transport.dart';
import 'package:taqnix_van_sales_app/features/sync/models/sync_models.dart';
import 'package:taqnix_van_sales_app/features/tracking/domain/tracking_policy.dart';

import 'test_env.dart';

class MemoryTokenStorage implements TokenStorage {
  String? token;
  @override
  Future<void> delete() async => token = null;
  @override
  Future<String?> read() async => token;
  @override
  Future<void> write(String t) async => token = t;
}

/// A GPS that never moves.
class FakeLocation implements LocationSource {
  FakeLocation({this.fix, this.accessValue = LocationAccess.whileInUse});
  Fix? fix;
  LocationAccess accessValue;
  @override
  Future<LocationAccess> access() async => accessValue;
  @override
  Future<Fix?> currentFix({Duration timeout = AppConfig.gpsFixTimeout}) async => fix;
  @override
  Fix? get lastFix => fix;
  @override
  Future<void> openSettings() async {}
  @override
  Stream<Fix> positionStream(LocationStreamConfig config) => const Stream.empty();
  @override
  Future<LocationAccess> requestAlways() async => accessValue;
  @override
  Future<LocationAccess> requestWhenInUse() async => accessValue;
}

class FakePicker implements ImagePickerService {
  Uint8List? bytes;
  @override
  Future<Uint8List?> pick(PickSource source) async => bytes;
}

const sampleUser = {'id': 6, 'name': 'Ahmed Khan', 'email': 'ahmed@vanco.example'};

/// Outlet 7 of the test data (see `partnerJson`) is at this position.
const outletLat = 25.2048;
const outletLng = 55.2708;

Fix fixAt(double lat, double lng, {double accuracy = 10}) => Fix(lat: lat, lng: lng, accuracy: accuracy, time: DateTime.now().toUtc());

/// A running app on an in-memory database, signed in as a salesman, with the master data of `masterAnswer` loaded.
class Harness {
  Harness._(this.db, this.overrides, this.dir, this.location, this.printer);

  final AppDatabase db;
  final List<dynamic> overrides;
  final Directory dir;
  final FakeLocation location;
  final FakePrinterTransport printer;
  late final TestEnv env = TestEnv.on(db, config: config);
  Map<String, dynamic>? config;

  static Future<Harness> create({
    String language = 'en',
    Map<String, dynamic>? config,
    Fix? fix,
    FakePicker? picker,
    LocationAccess access = LocationAccess.whileInUse,
    bool seed = true,
    Map<String, Object> prefs = const {},
  }) async {
    await initializeDateFormatting();
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    SharedPreferences.setMockInitialValues({
      'session_user': jsonEncode(sampleUser),
      'session_user_id': 6,
      'session_van': jsonEncode(testVan),
      'session_config': jsonEncode(config ?? sampleConfigJson()),
      'language': language,
      'location_rationale_shown': true,
      ...prefs,
    });
    final sharedPrefs = await SharedPreferences.getInstance();
    final tokens = MemoryTokenStorage()..token = 'tok';
    final store = SessionStore(sharedPrefs, tokens);
    await store.load();
    final db = AppDatabase(NativeDatabase.memory());
    final dir = Directory.systemTemp.createTempSync('vs_widget');
    final location = FakeLocation(fix: fix ?? fixAt(outletLat, outletLng), accessValue: access);
    final printer = FakePrinterTransport(connected: true);
    final overrides = [
      sharedPreferencesProvider.overrideWithValue(sharedPrefs),
      sessionStoreProvider.overrideWithValue(store),
      databaseProvider.overrideWithValue(db),
      locationSourceProvider.overrideWithValue(location),
      attachmentStoreProvider.overrideWithValue(AttachmentStore(rootProvider: () async => dir)),
      imagePickerServiceProvider.overrideWithValue(picker ?? FakePicker()),
      printerTransportProvider.overrideWithValue(printer),
      productImagesEnabledProvider.overrideWithValue(false),
      // No periodic timer in tests: the day never rolls over.
      todayProvider.overrideWith((ref) => Stream.value(dateKey(DateTime.now()))),
    ];
    final h = Harness._(db, overrides, dir, location, printer)..config = config;
    if (seed) await h.seedMaster();
    return h;
  }

  /// Loads the test master data and the stock like a first sync would.
  Future<void> seedMaster({Map<String, dynamic>? answer}) async {
    final response = SyncResponse.fromJson(answer ?? masterAnswer(planDate: dateKey(DateTime.now())));
    await env.master.applySync(response, fullRefresh: true);
  }

  Widget app() => ProviderScope(
        retry: (_, _) => null,
        overrides: [for (final o in overrides) o as dynamic],
        child: const _TestApp(),
      );

  /// One screen without the router (for screens that need constructor flags).
  Widget appWith(Widget home) => ProviderScope(
        retry: (_, _) => null,
        overrides: [for (final o in overrides) o as dynamic],
        child: Consumer(
          builder: (context, ref, _) => MaterialApp(
            debugShowCheckedModeBanner: false,
            home: home,
            theme: AppTheme.light(),
            locale: Locale(ref.watch(sessionStoreProvider).language),
            supportedLocales: const [Locale('en'), Locale('ar')],
            localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
          ),
        ),
      );

  ProviderContainer container(WidgetTester tester) => ProviderScope.containerOf(tester.element(find.byType(MaterialApp)));

  Future<void> goTo(WidgetTester tester, String location) async {
    container(tester).read(routerProvider).go(location);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  Future<void> push(WidgetTester tester, String location) async {
    container(tester).read(routerProvider).push(location);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  Future<void> dispose(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    // Let Riverpod and Drift cancel their streams (they use timers).
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));
    if (dir.existsSync()) dir.deleteSync(recursive: true);
    // The in-memory database is dropped with the test; closing it here would wait for fake-async timers.
  }
}

class _TestApp extends ConsumerWidget {
  const _TestApp();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: ref.watch(routerProvider),
      theme: AppTheme.light(),
      locale: Locale(ref.watch(sessionStoreProvider).language),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
    );
  }
}
