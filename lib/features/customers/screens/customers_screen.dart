import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/state_views.dart';
import '../../master/models/partner.dart';
import '../../route/providers/route_providers.dart';
import '../../session/providers/session_provider.dart';

final _queryProvider = NotifierProvider.autoDispose<_Query, String>(_Query.new);

class _Query extends Notifier<String> {
  @override
  String build() => '';
  void set(String v) => state = v;
}

final _resultsProvider = StreamProvider.autoDispose<List<Partner>>((ref) => ref.watch(masterRepositoryProvider).watchSearchPartners(ref.watch(_queryProvider)));

/// Unplanned visits: search any customer in the local database (works offline). Hidden unless the van allows unplanned visits.
class CustomersScreen extends ConsumerWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final results = ref.watch(_resultsProvider);
    final plan = (ref.watch(planProvider).value ?? const []).map((e) => e.partner.id).toSet();
    final allowNew = ref.watch(vanProvider)?.allowNewCustomers == true && ref.watch(configProvider).features.allowNewCustomers;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.customers, style: const TextStyle(fontWeight: FontWeight.w800))),
      floatingActionButton: allowNew ? FloatingActionButton.extended(onPressed: () => context.push('/customers/new'), icon: const Icon(Icons.person_add_alt_1), label: Text(l10n.newCustomer)) : null,
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: TextField(
            autofocus: false,
            onChanged: ref.read(_queryProvider.notifier).set,
            decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l10n.searchCustomers),
          ),
        ),
        Expanded(
          child: results.when(
            loading: () => const LoadingView(),
            error: (e, _) => ErrorView(message: '$e'),
            data: (list) => list.isEmpty
                ? EmptyState(icon: Icons.person_search_outlined, title: l10n.noCustomersFound, message: l10n.noCustomersFoundHint)
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 90),
                    itemCount: list.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, i) {
                      final p = list[i];
                      return Card(
                        clipBehavior: Clip.antiAlias,
                        child: ListTile(
                          onTap: () => context.push('/outlet/${p.id}'),
                          leading: CircleAvatar(backgroundColor: theme.colorScheme.primaryContainer, child: Text(p.name.characters.first.toUpperCase(), style: TextStyle(color: theme.colorScheme.onPrimaryContainer, fontWeight: FontWeight.w800))),
                          title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                          subtitle: Text([p.ref, p.address].where((e) => e.isNotEmpty).join(' · '), maxLines: 1, overflow: TextOverflow.ellipsis),
                          trailing: plan.contains(p.id) ? StatusPill(label: l10n.onTodaysRoute, color: theme.colorScheme.primary) : const Icon(Icons.chevron_right),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ]),
    );
  }
}
