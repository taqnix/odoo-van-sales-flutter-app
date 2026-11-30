import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../features/ledger/data/ledger_repository.dart';
import '../features/master/data/master_repository.dart';
import '../features/session/data/session_store.dart';
import '../features/session/providers/session_provider.dart';
import '../features/settlement/data/day_state.dart';
import '../features/sync/data/outbox_repository.dart';
import '../features/tracking/data/tracking_repository.dart';
import 'api/api_client.dart';
import 'db/app_database.dart';
import 'db/key_value_store.dart';
import 'l10n/locale_provider.dart';
import 'services/connectivity_service.dart';

/// Overridden in `main()` (and in tests) with the real instances.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) => throw UnimplementedError('sharedPreferencesProvider must be overridden'));
final sessionStoreProvider = Provider<SessionStore>((ref) => throw UnimplementedError('sessionStoreProvider must be overridden'));
final databaseProvider = Provider<AppDatabase>((ref) => throw UnimplementedError('databaseProvider must be overridden'));

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  final service = ConnectivityService();
  ref.onDispose(service.dispose);
  return service;
});

final keyValueStoreProvider = Provider<KeyValueStore>((ref) => KeyValueStore(ref.watch(databaseProvider)));

final outboxRepositoryProvider = Provider<OutboxRepository>((ref) => OutboxRepository(ref.watch(databaseProvider)));

final masterRepositoryProvider =
    Provider<MasterRepository>((ref) => MasterRepository(ref.watch(databaseProvider), ref.watch(keyValueStoreProvider)));

final ledgerRepositoryProvider =
    Provider<LedgerRepository>((ref) => LedgerRepository(ref.watch(databaseProvider), ref.watch(masterRepositoryProvider)));

final dayStateRepositoryProvider =
    Provider<DayStateRepository>((ref) => DayStateRepository(ref.watch(databaseProvider), ref.watch(keyValueStoreProvider)));

final trackingRepositoryProvider = Provider<TrackingRepository>((ref) => TrackingRepository(ref.watch(databaseProvider)));

/// The HTTP client. It reads server, token and language lazily, so it never needs to be rebuilt.
final apiClientProvider = Provider<ApiClient>((ref) {
  final store = ref.watch(sessionStoreProvider);
  final connectivity = ref.watch(connectivityServiceProvider);
  return ApiClient(ApiSettings(
    serverUrl: () => store.serverUrl,
    token: () => store.token,
    languageCode: () => ref.read(languageCodeProvider),
    isOfflineSimulated: () => connectivity.simulatedOffline,
    onUnauthorized: () => ref.read(sessionProvider.notifier).expire(),
  ));
});

/// The id of this installation, sent at sign-in and with every sync.
final deviceIdProvider = Provider<String>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  var id = prefs.getString('device_id');
  if (id == null) {
    id = const Uuid().v4();
    unawaited(prefs.setString('device_id', id));
  }
  return id;
});

/// Live data used all over the UI.
final outboxPendingCountProvider = StreamProvider<int>((ref) => ref.watch(outboxRepositoryProvider).watchInFlightCount());
final outboxIssueCountProvider = StreamProvider<int>((ref) => ref.watch(outboxRepositoryProvider).watchIssueCount());
final pendingPartnerIdsProvider = StreamProvider<Set<int>>((ref) => ref.watch(outboxRepositoryProvider).watchPendingPartnerIds());
