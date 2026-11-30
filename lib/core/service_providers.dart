import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/customers/data/customer_service.dart';
import '../features/loads/data/load_service.dart';
import '../features/printing/providers/printing_providers.dart';
import '../features/payments/data/collection_service.dart';
import '../features/returns/data/returns_service.dart';
import '../features/sales/data/sales_service.dart';
import '../features/session/providers/session_provider.dart';
import '../features/settings/data/data_management.dart';
import '../features/settlement/data/settlement_service.dart';
import '../features/sync/data/sync_controller.dart';
import '../features/sync/data/sync_engine.dart';
import '../features/tracking/data/tracking_service.dart';
import '../features/tracking/data/tracking_uploader.dart';
import '../features/visits/data/visit_service.dart';
import '../l10n/app_localizations.dart';
import 'db/key_value_store.dart';
import 'l10n/locale_provider.dart';
import 'providers.dart';
import 'services/attachment_store.dart';
import 'services/image_picker_service.dart';
import 'services/location_service.dart';
import 'services/notification_service.dart';
import 'services/push_service.dart';

/// Strings for code that runs outside the widget tree (notifications).
final appStringsProvider = Provider<AppLocalizations>((ref) => lookupAppLocalizations(ref.watch(localeProvider)));

final locationSourceProvider = Provider<LocationSource>((ref) => GeolocatorLocationSource());

final imagePickerServiceProvider = Provider<ImagePickerService>((ref) => PluginImagePickerService());

final attachmentStoreProvider = Provider<AttachmentStore>((ref) => AttachmentStore());

final notificationServiceProvider = Provider<NotificationService>((ref) {
  final service = NotificationService();
  ref.onDispose(service.dispose);
  return service;
});

// ---------------------------------------------------------------- sync

final syncEngineProvider = Provider<SyncEngine>((ref) {
  final connectivity = ref.watch(connectivityServiceProvider);
  final kv = ref.watch(keyValueStoreProvider);
  final location = ref.watch(locationSourceProvider);
  final engine = SyncEngine(
    api: ref.watch(apiClientProvider),
    db: ref.watch(databaseProvider),
    outbox: ref.watch(outboxRepositoryProvider),
    master: ref.watch(masterRepositoryProvider),
    ledger: ref.watch(ledgerRepositoryProvider),
    kv: kv,
    deviceId: () => ref.read(deviceIdProvider),
    isOnline: () => connectivity.isOnline,
    location: () async {
      final fix = location.lastFix;
      if (fix != null) return (lat: fix.lat, lng: fix.lng);
      final raw = await kv.get(KvKeys.lastPosition);
      final parts = raw?.split(',');
      if (parts == null || parts.length < 2) return null;
      final lat = double.tryParse(parts[0]);
      final lng = double.tryParse(parts[1]);
      return lat == null || lng == null ? null : (lat: lat, lng: lng);
    },
  );
  ref.onDispose(engine.dispose);
  return engine;
});

final syncControllerProvider = Provider<SyncController>((ref) {
  final controller = SyncController(
    engine: ref.watch(syncEngineProvider),
    afterSync: (report) async {
      if (report.ok) {
        await ref.read(sessionProvider.notifier).refreshConfig();
        await ref.read(ledgerRepositoryProvider).purgeOld(const Duration(days: 60));
        final logoUrl = ref.read(configProvider).company.logoUrl;
        await ref.read(logoCacheProvider).refresh(ref.read(apiClientProvider), logoUrl);
        ref.read(logoRevisionProvider.notifier).bump();
      }
    },
  );
  ref.onDispose(controller.dispose);
  return controller;
});

/// Live sync status for the app bar chip.
final syncStatusProvider = StreamProvider<SyncStatus>((ref) async* {
  final engine = ref.watch(syncEngineProvider);
  await engine.restoreStatus();
  yield engine.status;
  yield* engine.statusStream;
});

/// One-off messages from the sync engine (shown as snackbars).
final syncNoticeProvider = StreamProvider<SyncNotice>((ref) => ref.watch(syncEngineProvider).notices);

/// True when requests can work (network present and not simulated offline).
final onlineProvider = StreamProvider<bool>((ref) async* {
  final c = ref.watch(connectivityServiceProvider);
  yield c.isOnline;
  yield* c.onlineChanges;
});

/// Asks for a sync soon after a local action.
void requestSync(Ref ref) => ref.read(syncControllerProvider).requestSoon();

// ---------------------------------------------------------------- services (use cases)

final visitServiceProvider = Provider<VisitService>((ref) => VisitService(ref.watch(databaseProvider), ref.watch(outboxRepositoryProvider)));

final salesServiceProvider = Provider<SalesService>((ref) => SalesService(
      db: ref.watch(databaseProvider),
      outbox: ref.watch(outboxRepositoryProvider),
      ledger: ref.watch(ledgerRepositoryProvider),
      dayState: ref.watch(dayStateRepositoryProvider),
      config: () => ref.read(configProvider),
      devicePrefix: () => ref.read(vanProvider)?.devicePrefix ?? '',
    ));

final returnsServiceProvider = Provider<ReturnsService>((ref) => ReturnsService(
      db: ref.watch(databaseProvider),
      outbox: ref.watch(outboxRepositoryProvider),
      ledger: ref.watch(ledgerRepositoryProvider),
      dayState: ref.watch(dayStateRepositoryProvider),
      config: () => ref.read(configProvider),
      devicePrefix: () => ref.read(vanProvider)?.devicePrefix ?? '',
    ));

final collectionServiceProvider = Provider<CollectionService>((ref) => CollectionService(
      db: ref.watch(databaseProvider),
      outbox: ref.watch(outboxRepositoryProvider),
      ledger: ref.watch(ledgerRepositoryProvider),
      dayState: ref.watch(dayStateRepositoryProvider),
      config: () => ref.read(configProvider),
      devicePrefix: () => ref.read(vanProvider)?.devicePrefix ?? '',
    ));

final loadServiceProvider = Provider<LoadService>((ref) => LoadService(
      db: ref.watch(databaseProvider),
      outbox: ref.watch(outboxRepositoryProvider),
      master: ref.watch(masterRepositoryProvider),
    ));

final settlementServiceProvider = Provider<SettlementService>((ref) => SettlementService(
      db: ref.watch(databaseProvider),
      outbox: ref.watch(outboxRepositoryProvider),
      ledger: ref.watch(ledgerRepositoryProvider),
      master: ref.watch(masterRepositoryProvider),
      dayState: ref.watch(dayStateRepositoryProvider),
      config: () => ref.read(configProvider),
    ));

final customerServiceProvider = Provider<CustomerService>((ref) => CustomerService(
      db: ref.watch(databaseProvider),
      outbox: ref.watch(outboxRepositoryProvider),
      master: ref.watch(masterRepositoryProvider),
    ));

final dataManagementProvider = Provider<DataManagement>((ref) => DataManagement(
      db: ref.watch(databaseProvider),
      outbox: ref.watch(outboxRepositoryProvider),
      attachments: ref.watch(attachmentStoreProvider),
    ));

// ---------------------------------------------------------------- tracking

final trackingUploaderProvider = Provider<TrackingUploader>((ref) => TrackingUploader(
      api: ref.watch(apiClientProvider),
      repo: ref.watch(trackingRepositoryProvider),
      kv: ref.watch(keyValueStoreProvider),
    ));

/// The visit that is open right now (null when none).
final openVisitProvider = StreamProvider((ref) => ref.watch(visitServiceProvider).watchOpenVisit());

final trackingServiceProvider = Provider<TrackingService>((ref) {
  final kv = ref.watch(keyValueStoreProvider);
  final location = ref.watch(locationSourceProvider);
  DateTime? lastSaved;
  final service = TrackingService(
    location: location,
    repo: ref.watch(trackingRepositoryProvider),
    uploader: ref.watch(trackingUploaderProvider),
    connectivity: ref.watch(connectivityServiceProvider),
    notificationTitle: () => ref.read(appStringsProvider).trackingNotificationTitle,
    notificationText: () => ref.read(appStringsProvider).trackingNotificationText,
    onFix: (fix) {
      // Keep the last position for the background sync task.
      final now = DateTime.now();
      if (lastSaved == null || now.difference(lastSaved!) > const Duration(seconds: 30)) {
        lastSaved = now;
        unawaited(kv.set(KvKeys.lastPosition, '${fix.lat},${fix.lng}'));
      }
    },
  );
  ref.onDispose(() => unawaited(service.dispose()));

  void apply() {
    final session = ref.read(sessionProvider);
    unawaited(service.update(
      signedIn: session.isSignedIn,
      tracking: session.config.tracking,
      visiting: ref.read(openVisitProvider).value != null,
      dayOpen: ref.read(dayOpenProvider).value ?? false,
    ));
  }

  ref.listen(openVisitProvider, (_, _) => apply());
  ref.listen(dayOpenProvider, (_, _) => apply());
  ref.listen(sessionProvider, (_, _) => apply());
  apply();
  return service;
});

/// True when the salesman opened his day today (the "Start day" button of the dashboard).
final dayOpenProvider = StreamProvider<bool>((ref) {
  final kv = ref.watch(keyValueStoreProvider);
  final key = KvKeys.dayOpened(_today());
  return kv.watch(key).map((v) => v != null);
});

String _today() {
  final n = DateTime.now();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${n.year}-${two(n.month)}-${two(n.day)}';
}

final trackingStateProvider = StreamProvider<TrackingState>((ref) async* {
  final service = ref.watch(trackingServiceProvider);
  yield service.state;
  yield* service.states;
});

final trackingQueueSizeProvider = StreamProvider<int>((ref) => ref.watch(trackingRepositoryProvider).watchCount());

// ---------------------------------------------------------------- push

final pushServiceProvider = Provider<PushService>((ref) {
  final service = PushService(ref.watch(apiClientProvider));
  ref.onDispose(service.dispose);
  return service;
});

String get currentPlatformName => defaultTargetPlatform == TargetPlatform.iOS ? 'ios' : 'android';

/// Starts Firebase push from the server config once signed in, and reacts to messages.
final pushBootstrapProvider = Provider<void>((ref) {
  final push = ref.watch(pushServiceProvider);
  final notifications = ref.watch(notificationServiceProvider);
  final sub = push.events.listen((event) async {
    final strings = ref.read(appStringsProvider);
    // Every push is answered by syncing.
    unawaited(ref.read(syncControllerProvider).syncNow());
    final route = switch (event.type) {
      'load_ready' => '/loads',
      'settlement_decision' => '/settlement',
      _ => null,
    };
    if (!event.opened && (event.title != null || event.body != null)) {
      await notifications.show(
        id: event.hashCode & 0xffff,
        title: event.title ?? strings.appName,
        body: event.body ?? '',
        payload: route == null ? null : 'route:$route',
      );
    }
    if (event.opened && route != null) ref.read(pendingRouteProvider.notifier).set(route);
  });
  ref.onDispose(sub.cancel);

  void start() {
    final session = ref.read(sessionProvider);
    if (!session.isSignedIn) return;
    unawaited(push.init(session.config.firebase, platform: currentPlatformName));
  }

  ref.listen(sessionProvider, (_, _) => start());
  start();
});

/// A route requested from outside the widget tree (notification tap, push).
class PendingRouteNotifier extends Notifier<String?> {
  @override
  String? build() => null;
  void set(String? route) => state = route;
}

final pendingRouteProvider = NotifierProvider<PendingRouteNotifier, String?>(PendingRouteNotifier.new);

/// Opens the right screen when a local notification is tapped.
final notificationTapProvider = Provider<void>((ref) {
  final notifications = ref.watch(notificationServiceProvider);
  final sub = notifications.taps.listen((payload) {
    if (payload.startsWith('route:')) ref.read(pendingRouteProvider.notifier).set(payload.substring(6));
  });
  ref.onDispose(sub.cancel);
});

/// Global debug helpers.
void debugLog(String message) {
  if (kDebugMode) debugPrint(message);
}

/// Shows an app-wide message from outside widgets.
final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
