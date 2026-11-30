import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/dates.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../../ledger/models/documents.dart';
import '../../session/providers/session_provider.dart';
import '../../sync/widgets/sync_status_chip.dart';

final _historyQueryProvider = NotifierProvider.autoDispose<_Q, String>(_Q.new);

class _Q extends Notifier<String> {
  @override
  String build() => '';
  void set(String v) => state = v;
}

final _historyProvider = StreamProvider.autoDispose<List<HistoryItem>>((ref) => ref.watch(ledgerRepositoryProvider).watchHistory(query: ref.watch(_historyQueryProvider)));

enum _Kind { all, sales, returns, collections, unsynced }

/// Receipts of the last days (sales, bookings, returns, collections): search, reprint and share.
class HistoryScreen extends ConsumerStatefulWidget {
  const HistoryScreen({super.key});

  @override
  ConsumerState<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends ConsumerState<HistoryScreen> {
  _Kind _kind = _Kind.all;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final money = ref.watch(configProvider).currency;
    final locale = ref.watch(localeProvider).languageCode;
    final async = ref.watch(_historyProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.receipts, style: const TextStyle(fontWeight: FontWeight.w800)), actions: const [SyncStatusChip(compact: true), SizedBox(width: 12)]),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: TextField(onChanged: ref.read(_historyQueryProvider.notifier).set, decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l10n.searchReceipts)),
        ),
        SizedBox(
          height: 44,
          child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), children: [
            for (final (k, label) in [(_Kind.all, l10n.chipAll), (_Kind.sales, l10n.filterSales), (_Kind.returns, l10n.filterReturns), (_Kind.collections, l10n.filterCollections), (_Kind.unsynced, l10n.filterUnsynced)])
              Padding(padding: const EdgeInsetsDirectional.only(end: 8), child: ChoiceChip(label: Text(label), selected: _kind == k, onSelected: (_) => setState(() => _kind = k))),
          ]),
        ),
        Expanded(
          child: async.when(
            loading: () => const LoadingView(),
            error: (e, _) => ErrorView(message: '$e'),
            data: (all) {
              final list = all.where((h) {
                return switch (_kind) {
                  _Kind.all => true,
                  _Kind.sales => h.kind == DocKind.sale || h.kind == DocKind.booking,
                  _Kind.returns => h.kind == DocKind.returnNote,
                  _Kind.collections => h.kind == DocKind.collection,
                  _Kind.unsynced => !h.isSynced,
                };
              }).toList();
              if (list.isEmpty) return EmptyState(icon: Icons.receipt_long_outlined, title: l10n.noReceiptsTitle, message: l10n.noReceiptsMessage);
              final rows = <Object>[];
              String? last;
              for (final h in list) {
                final day = dateKey(h.createdAt);
                if (day != last) {
                  rows.add(h.createdAt);
                  last = day;
                }
                rows.add(h);
              }
              return ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                itemCount: rows.length,
                itemBuilder: (context, i) {
                  final row = rows[i];
                  if (row is DateTime) {
                    return Padding(padding: const EdgeInsets.fromLTRB(4, 14, 4, 6), child: Text(Fmt.dayLabel(row, l10n, locale), style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800, color: theme.colorScheme.primary)));
                  }
                  final h = row as HistoryItem;
                  final (icon, color, label) = switch (h.kind) {
                    DocKind.sale => (Icons.point_of_sale, theme.colorScheme.primary, l10n.docSale),
                    DocKind.booking => (Icons.event_note_outlined, const Color(0xFF7C3AED), l10n.docBooking),
                    DocKind.returnNote => (Icons.assignment_return_outlined, const Color(0xFFD97706), l10n.docReturn),
                    DocKind.collection => (Icons.payments_outlined, const Color(0xFF2563EB), l10n.docCollection),
                  };
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      onTap: () => context.push('/receipt/${h.kind.name}/${h.uuid}'),
                      leading: CircleAvatar(backgroundColor: color.withValues(alpha: 0.14), child: Icon(icon, color: color)),
                      title: Text(h.customerName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800)),
                      subtitle: Text('$label · ${h.receiptNo} · ${Fmt.time(h.createdAt, locale)}${h.invoiceName.isEmpty ? '' : ' · ${h.invoiceName}'}'),
                      trailing: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
                        Text(Fmt.money(h.kind == DocKind.returnNote ? -h.total : h.total, money), style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w900)),
                        const SizedBox(height: 2),
                        h.lastError != null && !h.isSynced
                            ? Icon(Icons.error_outline, size: 16, color: theme.colorScheme.error)
                            : Icon(h.isSynced ? Icons.cloud_done_outlined : Icons.cloud_upload_outlined, size: 16, color: h.isSynced ? StatusColors.ok : theme.colorScheme.tertiary),
                      ]),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ]),
    );
  }
}

