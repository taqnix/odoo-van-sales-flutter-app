import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/customers/screens/customers_screen.dart';
import '../../features/customers/screens/new_customer_screen.dart';
import '../../features/customers/screens/outlet_screen.dart';
import '../../features/dashboard/screens/dashboard_screen.dart';
import '../../features/history/screens/history_screen.dart';
import '../../features/loads/screens/load_detail_screen.dart';
import '../../features/loads/screens/loads_screen.dart';
import '../../features/payments/screens/collect_screen.dart';
import '../../features/printing/screens/printer_screen.dart';
import '../../features/printing/screens/receipt_screen.dart';
import '../../features/returns/screens/return_screen.dart';
import '../../features/route/screens/route_map_screen.dart';
import '../../features/route/screens/route_screen.dart';
import '../../features/sales/providers/basket_provider.dart';
import '../../features/sales/screens/basket_screen.dart';
import '../../features/sales/screens/catalog_screen.dart';
import '../../features/sales/screens/checkout_screen.dart';
import '../../features/sales/screens/scanner_screen.dart';
import '../../features/session/providers/session_provider.dart';
import '../../features/session/screens/login_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/settlement/screens/settlement_screen.dart';
import '../../features/shell/main_shell.dart';
import '../../features/signature/screens/signature_screen.dart';
import '../../features/stock/screens/stock_screen.dart';
import '../../features/sync/screens/sync_issues_screen.dart';
import '../../features/tracking/screens/location_permission_screen.dart';
import '../../features/tracking/screens/tracking_diagnostics_screen.dart';
import '../../features/visits/screens/visit_check_screen.dart';
import 'nav_helpers.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

/// Routes of the app. Signed-out users are redirected to `/login`.
final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(sessionProvider.select((s) => s.isSignedIn), (_, _) => refresh.value++);
  ref.onDispose(refresh.dispose);

  int id(GoRouterState s) => int.tryParse(s.pathParameters['id'] ?? '') ?? 0;
  String kind(GoRouterState s) => s.pathParameters['kind'] ?? 'sale';

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) {
      final signedIn = ref.read(sessionProvider).isSignedIn;
      final atLogin = state.matchedLocation == '/login';
      if (!signedIn) return atLogin ? null : '/login';
      if (atLogin) return '/';
      return null;
    },
    routes: [
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => MainShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(routes: [GoRoute(path: '/', builder: (_, _) => const DashboardScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/route', builder: (_, _) => const RouteScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/stock', builder: (_, _) => const StockScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/history', builder: (_, _) => const HistoryScreen())]),
          StatefulShellBranch(routes: [GoRoute(path: '/settings', builder: (_, _) => const SettingsScreen())]),
        ],
      ),
      GoRoute(path: '/route/map', parentNavigatorKey: rootNavigatorKey, builder: (_, _) => const RouteMapScreen()),
      GoRoute(path: '/loads', parentNavigatorKey: rootNavigatorKey, builder: (_, _) => const LoadsScreen(), routes: [
        GoRoute(path: ':id', builder: (_, s) => LoadDetailScreen(loadId: id(s))),
      ]),
      GoRoute(path: '/customers', parentNavigatorKey: rootNavigatorKey, builder: (_, _) => const CustomersScreen(), routes: [
        GoRoute(path: 'new', builder: (_, _) => const NewCustomerScreen()),
      ]),
      GoRoute(
        path: '/outlet/:id',
        name: outletRouteName,
        parentNavigatorKey: rootNavigatorKey,
        builder: (_, s) => OutletScreen(partnerId: id(s)),
        routes: [
          GoRoute(path: 'visit', builder: (_, s) => VisitCheckScreen(partnerId: id(s))),
          GoRoute(path: 'catalog/:kind', builder: (_, s) => CatalogScreen(partnerId: id(s), kind: kind(s))),
          GoRoute(path: 'scan/:kind', builder: (_, s) => ScannerScreen(basketKey: BasketKey(id(s), kind(s)))),
          GoRoute(
            path: 'basket/:kind',
            builder: (_, s) => kind(s) == 'return' ? ReturnScreen(partnerId: id(s)) : BasketScreen(partnerId: id(s), kind: kind(s)),
          ),
          GoRoute(path: 'checkout/:kind', builder: (_, s) => CheckoutScreen(partnerId: id(s), kind: kind(s))),
          GoRoute(path: 'collect', builder: (_, s) => CollectScreen(partnerId: id(s))),
        ],
      ),
      GoRoute(
        path: '/receipt/:type/:uuid',
        parentNavigatorKey: rootNavigatorKey,
        builder: (_, s) => ReceiptScreen(type: s.pathParameters['type'] ?? 'sale', uuid: s.pathParameters['uuid'] ?? '', isNew: s.uri.queryParameters['new'] == '1'),
      ),
      GoRoute(path: '/scanner', parentNavigatorKey: rootNavigatorKey, builder: (_, _) => const ScannerScreen()),
      GoRoute(path: '/signature', parentNavigatorKey: rootNavigatorKey, builder: (_, _) => const SignatureScreen()),
      GoRoute(path: '/settlement', parentNavigatorKey: rootNavigatorKey, builder: (_, _) => const SettlementScreen()),
      GoRoute(path: '/settings/sync-issues', parentNavigatorKey: rootNavigatorKey, builder: (_, _) => const SyncIssuesScreen()),
      GoRoute(path: '/settings/tracking', parentNavigatorKey: rootNavigatorKey, builder: (_, _) => const TrackingDiagnosticsScreen()),
      GoRoute(path: '/settings/printer', parentNavigatorKey: rootNavigatorKey, builder: (_, _) => const PrinterScreen()),
      GoRoute(path: '/location-permission', parentNavigatorKey: rootNavigatorKey, builder: (_, _) => const LocationPermissionScreen()),
    ],
  );
});
