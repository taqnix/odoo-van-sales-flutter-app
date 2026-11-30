import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/l10n.dart';
import '../../core/providers.dart';
import '../loads/providers/load_providers.dart';
import '../visits/data/visit_service.dart';
import '../route/providers/route_providers.dart';

/// The five tabs: Today, Route, Stock, Receipts, Settings.
class MainShell extends ConsumerWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final loads = ref.watch(pendingLoadsProvider).length;
    final stops = ref.watch(routeStopsProvider).value ?? const [];
    final toVisit = stops.where((s) => s.status == VisitStatus.toVisit || s.status == VisitStatus.visiting).length;
    final issues = ref.watch(outboxIssueCountProvider).value ?? 0;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (i) => navigationShell.goBranch(i, initialLocation: i == navigationShell.currentIndex),
        destinations: [
          NavigationDestination(
            icon: Badge(isLabelVisible: loads > 0, label: Text('$loads'), child: const Icon(Icons.space_dashboard_outlined)),
            selectedIcon: Badge(isLabelVisible: loads > 0, label: Text('$loads'), child: const Icon(Icons.space_dashboard)),
            label: l10n.tabToday,
          ),
          NavigationDestination(
            icon: Badge(isLabelVisible: toVisit > 0, label: Text('$toVisit'), child: const Icon(Icons.alt_route_outlined)),
            selectedIcon: Badge(isLabelVisible: toVisit > 0, label: Text('$toVisit'), child: const Icon(Icons.alt_route)),
            label: l10n.tabRoute,
          ),
          NavigationDestination(icon: const Icon(Icons.inventory_2_outlined), selectedIcon: const Icon(Icons.inventory_2), label: l10n.tabStock),
          NavigationDestination(icon: const Icon(Icons.receipt_long_outlined), selectedIcon: const Icon(Icons.receipt_long), label: l10n.tabReceipts),
          NavigationDestination(
            icon: Badge(isLabelVisible: issues > 0, label: Text('$issues'), child: const Icon(Icons.settings_outlined)),
            selectedIcon: Badge(isLabelVisible: issues > 0, label: Text('$issues'), child: const Icon(Icons.settings)),
            label: l10n.settings,
          ),
        ],
      ),
    );
  }
}

/// Pushes [location] and returns its result (a convenience for flows that come back with a value).
Future<T?> pushFor<T>(BuildContext context, String location) => context.push<T>(location);
