import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/providers.dart';
import '../../../core/service_providers.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/state_views.dart';
import '../models/outbox_op.dart';

/// Operations the server refused (rejected) or that clash with the server state (conflict): retry or discard.
class SyncIssuesScreen extends ConsumerWidget {
  const SyncIssuesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final issues = ref.watch(_issuesProvider);
    final pending = ref.watch(outboxPendingCountProvider).value ?? 0;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.syncIssues, style: const TextStyle(fontWeight: FontWeight.w800))),
      body: issues.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(message: '$e'),
        data: (list) => list.isEmpty
            ? EmptyState(icon: Icons.verified_outlined, title: l10n.noSyncIssues, message: pending > 0 ? l10n.waitingChanges(pending) : l10n.noSyncIssuesMessage)
            : ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                itemCount: list.length + 1,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  if (i == 0) {
                    return Text(l10n.syncIssuesIntro, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant));
                  }
                  return _IssueCard(op: list[i - 1]);
                },
              ),
      ),
    );
  }
}

final _issuesProvider = StreamProvider.autoDispose<List<OutboxOp>>((ref) => ref.watch(outboxRepositoryProvider).watchIssues());

String opTypeLabel(AppLocalizations l10n, String type) => switch (type) {
      OpType.visitStart => l10n.opVisitStart,
      OpType.visitEnd => l10n.opVisitEnd,
      OpType.vanSale => l10n.opVanSale,
      OpType.orderBooking => l10n.opBooking,
      OpType.returnGoods => l10n.opReturn,
      OpType.payment => l10n.opPayment,
      OpType.loadAccept => l10n.opLoadAccept,
      OpType.settlementSubmit => l10n.opSettlement,
      OpType.customerCreate => l10n.opCustomerCreate,
      _ => type,
    };

String syncCodeLabel(AppLocalizations l10n, String? code) => switch (code) {
      'not_allowed' => l10n.codeNotAllowed,
      'not_found' => l10n.codeNotFound,
      'invalid_payload' => l10n.codeInvalidPayload,
      'period_closed' => l10n.codePeriodClosed,
      'settlement_closed' => l10n.codeSettlementClosed,
      'too_many_attempts' => l10n.codeTooManyAttempts,
      _ => code ?? '',
    };

/// Operations that describe something that already happened on the street: discarding them needs a deliberate confirmation.
bool isMoneyOrStockOp(String type) => const {OpType.vanSale, OpType.returnGoods, OpType.payment, OpType.orderBooking, OpType.settlementSubmit, OpType.loadAccept}.contains(type);

class _IssueCard extends ConsumerWidget {
  const _IssueCard({required this.op});
  final OutboxOp op;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = ref.watch(localeProvider).languageCode;
    final engine = ref.read(syncEngineProvider);
    final conflict = op.status == OutboxStatus.conflict;
    final title = syncCodeLabel(l10n, op.lastCode);
    final receipt = op.payload['receipt_no'];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(conflict ? Icons.compare_arrows : Icons.error_outline, color: theme.colorScheme.error),
            const SizedBox(width: 8),
            Expanded(child: Text(opTypeLabel(l10n, op.type), style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800))),
            Chip(label: Text(conflict ? l10n.statusConflict : l10n.statusRejected), visualDensity: VisualDensity.compact),
          ]),
          if (receipt is String && receipt.isNotEmpty) Text(receipt, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
          Text('#${op.localSeq}', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 6),
          if (title.isNotEmpty) Text(title, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.error, fontWeight: FontWeight.w700)),
          if ((op.lastError ?? '').isNotEmpty) Padding(padding: const EdgeInsets.only(top: 2), child: Text(op.lastError!, style: theme.textTheme.bodyMedium)),
          const SizedBox(height: 4),
          Text(l10n.issueRecorded(Fmt.dateTime(op.deviceTime, locale)), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _discard(context, engine),
                icon: const Icon(Icons.delete_outline),
                label: Text(l10n.discard),
                style: OutlinedButton.styleFrom(foregroundColor: theme.colorScheme.error),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton.icon(
                onPressed: () async {
                  await engine.retry(op);
                  ref.read(syncControllerProvider).syncNow(force: true);
                },
                icon: const Icon(Icons.refresh),
                label: Text(l10n.retry),
              ),
            ),
          ]),
        ]),
      ),
    );
  }

  Future<void> _discard(BuildContext context, dynamic engine) async {
    final l10n = context.l10n;
    final serious = isMoneyOrStockOp(op.type);
    var understood = !serious;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          icon: Icon(Icons.warning_amber_rounded, color: Theme.of(ctx).colorScheme.error, size: 36),
          title: Text(serious ? l10n.discardHappenedTitle : l10n.discard),
          content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(serious ? l10n.discardHappenedMessage : l10n.discardConfirm),
            if (serious) ...[
              const SizedBox(height: 12),
              CheckboxListTile(contentPadding: EdgeInsets.zero, controlAffinity: ListTileControlAffinity.leading, value: understood, onChanged: (v) => setState(() => understood = v ?? false), title: Text(l10n.discardUnderstand)),
            ],
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.cancel)),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Theme.of(ctx).colorScheme.error),
              onPressed: understood ? () => Navigator.pop(ctx, true) : null,
              child: Text(l10n.discard),
            ),
          ],
        ),
      ),
    );
    if (ok == true) await engine.discard(op);
  }
}
