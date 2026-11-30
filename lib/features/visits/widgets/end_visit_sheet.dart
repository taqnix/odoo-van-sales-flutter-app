import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/service_providers.dart';
import '../../../core/widgets/big_button.dart';
import '../../session/providers/session_provider.dart';

/// Ends the open visit: with a sale it is a "sale" visit, otherwise the salesman picks no sale (with a reason),
/// closed shop or skipped. Returns true when the visit was ended.
Future<bool?> showEndVisitSheet(BuildContext context, {required VisitRow visit}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _EndVisitSheet(visit: visit),
  );
}

class _EndVisitSheet extends ConsumerStatefulWidget {
  const _EndVisitSheet({required this.visit});
  final VisitRow visit;

  @override
  ConsumerState<_EndVisitSheet> createState() => _EndVisitSheetState();
}

class _EndVisitSheetState extends ConsumerState<_EndVisitSheet> {
  bool? _hasSale;
  String _outcome = 'no_sale';
  int? _reasonId;
  final _note = TextEditingController();
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    ref.read(visitServiceProvider).visitHasSale(widget.visit.uuid).then((v) {
      if (mounted) setState(() => _hasSale = v);
    });
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _end() async {
    setState(() => _busy = true);
    final fix = ref.read(locationSourceProvider).lastFix;
    await ref.read(visitServiceProvider).end(
          widget.visit.uuid,
          outcome: _hasSale == true ? 'sale' : _outcome,
          noSaleReasonId: _hasSale == true || _outcome != 'no_sale' ? null : _reasonId,
          note: _note.text.trim(),
          lat: fix?.lat,
          lng: fix?.lng,
        );
    ref.read(syncControllerProvider).requestSoon();
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final reasons = ref.watch(configProvider).noSaleReasons;
    final hasSale = _hasSale;
    final needReason = hasSale == false && _outcome == 'no_sale' && reasons.isNotEmpty;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 4, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(l10n.endVisit, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(widget.visit.partnerName, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 16),
          if (hasSale == null)
            const Padding(padding: EdgeInsets.all(24), child: Center(child: CircularProgressIndicator()))
          else if (hasSale)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const CircleAvatar(backgroundColor: Color(0xFFDCFCE7), child: Icon(Icons.check, color: Color(0xFF16A34A))),
              title: Text(l10n.visitProductive, style: const TextStyle(fontWeight: FontWeight.w800)),
              subtitle: Text(l10n.visitProductiveMessage),
            )
          else ...[
            SegmentedButton<String>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: 'no_sale', label: Text(l10n.outcomeNoSale)),
                ButtonSegment(value: 'closed', label: Text(l10n.outcomeClosed)),
                ButtonSegment(value: 'skipped', label: Text(l10n.outcomeSkipped)),
              ],
              selected: {_outcome},
              onSelectionChanged: (s) => setState(() => _outcome = s.first),
            ),
            if (_outcome == 'no_sale' && reasons.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(l10n.noSaleReason, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final r in reasons)
                  ChoiceChip(label: Text(r.name), selected: _reasonId == r.id, onSelected: (_) => setState(() => _reasonId = r.id)),
              ]),
            ],
          ],
          const SizedBox(height: 16),
          TextField(controller: _note, textCapitalization: TextCapitalization.sentences, decoration: InputDecoration(labelText: l10n.noteOptional)),
          const SizedBox(height: 16),
          BigButton(label: l10n.endVisit, icon: Icons.check, busy: _busy, onPressed: hasSale == null || (needReason && _reasonId == null) ? null : _end),
        ]),
      ),
    );
  }
}
