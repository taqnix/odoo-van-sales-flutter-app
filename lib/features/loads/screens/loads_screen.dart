import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/state_views.dart';
import '../providers/load_providers.dart';

/// Loading documents of the van: waiting for acceptance first, then the accepted ones.
class LoadsScreen extends ConsumerWidget {
  const LoadsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = ref.watch(localeProvider).languageCode;
    final loads = ref.watch(loadsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.loads, style: const TextStyle(fontWeight: FontWeight.w800))),
      body: loads.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(message: '$e'),
        data: (list) {
          if (list.isEmpty) return EmptyState(icon: Icons.local_shipping_outlined, title: l10n.noLoadsTitle, message: l10n.noLoadsMessage);
          final sorted = [...list]..sort((a, b) => (b.isPending ? 1 : 0).compareTo(a.isPending ? 1 : 0));
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            itemCount: sorted.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, i) {
              final l = sorted[i];
              final (color, label) = switch (l.effectiveState) {
                'pending' => (const Color(0xFFD97706), l10n.loadPending),
                'disputed' => (theme.colorScheme.error, l10n.loadDisputed),
                _ => (StatusColors.ok, l10n.loadAccepted),
              };
              return Card(
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  contentPadding: const EdgeInsets.fromLTRB(16, 8, 12, 8),
                  onTap: () => context.push('/loads/${l.id}'),
                  leading: CircleAvatar(backgroundColor: color.withValues(alpha: 0.15), child: Icon(Icons.local_shipping_outlined, color: color)),
                  title: Text(l.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                  subtitle: Text('${l.date == null ? '' : Fmt.dateTime(l.date!, locale)} · ${l10n.loadLines(l.lines.length.toString())}'),
                  trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    StatusPill(label: label, color: color),
                    if (l.localState != null) Padding(padding: const EdgeInsets.only(top: 4), child: Icon(Icons.cloud_upload_outlined, size: 16, color: theme.colorScheme.tertiary)),
                  ]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

