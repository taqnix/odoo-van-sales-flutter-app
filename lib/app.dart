import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/constants/app_config.dart';
import 'core/l10n/l10n.dart';
import 'core/l10n/locale_provider.dart';
import 'core/providers.dart';
import 'core/router/app_router.dart';
import 'core/service_providers.dart';
import 'core/services/background_sync.dart';
import 'core/services/location_service.dart';
import 'core/theme/app_theme.dart';
import 'features/route/providers/route_providers.dart';
import 'features/session/providers/session_provider.dart';
import 'features/sync/data/sync_engine.dart';

/// Root widget: theme, language, routing and the long-lived services (sync, tracking, push).
class VanSalesApp extends ConsumerStatefulWidget {
  const VanSalesApp({super.key});

  @override
  ConsumerState<VanSalesApp> createState() => _VanSalesAppState();
}

class _VanSalesAppState extends ConsumerState<VanSalesApp> with WidgetsBindingObserver {
  bool _started = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onSessionChanged(ref.read(sessionProvider).isSignedIn));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && ref.read(sessionProvider).isSignedIn) {
      ref.read(syncControllerProvider).requestSoon(delay: Duration.zero);
      ref.read(trackingServiceProvider).refreshAccess();
    }
  }

  /// Starts or stops everything that only makes sense while signed in.
  Future<void> _onSessionChanged(bool signedIn) async {
    final sync = ref.read(syncControllerProvider);
    if (signedIn && !_started) {
      _started = true;
      final config = ref.read(configProvider);
      sync.start(pollInterval: Duration(seconds: config.sync.pollIntervalSeconds));
      await ref.read(outboxRepositoryProvider).recoverInterrupted();
      unawaited(sync.syncNow());
      unawaited(BackgroundSync.schedule());
      final notifications = ref.read(notificationServiceProvider);
      final s = ref.read(appStringsProvider);
      await notifications.init(channelName: s.appName);
      unawaited(ref.read(positionProvider.notifier).refresh());
      _maybeAskLocation();
    } else if (!signedIn && _started) {
      _started = false;
      sync.stop();
    }
  }

  /// First time after sign-in: explain and ask for the location permission (visits are geo-verified, tracking needs it).
  Future<void> _maybeAskLocation() async {
    final prefs = ref.read(sharedPreferencesProvider);
    if (prefs.getBool('location_rationale_shown') ?? false) return;
    final access = await ref.read(locationSourceProvider).access();
    if (access != LocationAccess.notDetermined && access != LocationAccess.denied) return;
    await prefs.setBool('location_rationale_shown', true);
    if (!mounted) return;
    ref.read(routerProvider).push('/location-permission');
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);
    final locale = ref.watch(localeProvider);
    final themeMode = ref.watch(themeModeProvider);

    // Long-lived services.
    ref.watch(trackingServiceProvider);
    ref.watch(pushBootstrapProvider);
    ref.watch(notificationTapProvider);

    ref.listen(sessionProvider.select((s) => s.isSignedIn), (_, signedIn) => _onSessionChanged(signedIn));
    ref.listen<AsyncValue<bool>>(onlineProvider, (prev, next) {
      if (next.value == true && prev?.value == false && ref.read(sessionProvider).isSignedIn) {
        ref.read(syncControllerProvider).onOnline();
      }
    });
    ref.listen<AsyncValue<SyncNotice>>(syncNoticeProvider, (_, next) {
      final notice = next.value;
      if (notice == null) return;
      final ctx = rootNavigatorKey.currentContext;
      if (ctx == null) return;
      final l10n = ctx.l10n;
      final text = switch (notice.kind) {
        SyncNoticeKind.issue => l10n.noticeSyncIssue,
        SyncNoticeKind.flagged => l10n.noticeFlagged,
        SyncNoticeKind.loadReady => l10n.noticeLoadReady,
      };
      scaffoldMessengerKey.currentState?.showSnackBar(SnackBar(content: Text(text)));
    });
    ref.listen<String?>(pendingRouteProvider, (_, route) {
      if (route != null && ref.read(sessionProvider).isSignedIn) {
        ref.read(routerProvider).push(route);
        ref.read(pendingRouteProvider.notifier).set(null);
      }
    });

    return MaterialApp.router(
      title: AppConfig.defaultAppName,
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      scaffoldMessengerKey: scaffoldMessengerKey,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      supportedLocales: AppConfig.supportedLanguages.map(Locale.new).toList(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
