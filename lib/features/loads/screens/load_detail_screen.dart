import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/service_providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/product_image.dart';
import '../../../core/widgets/snack.dart';
import '../../../core/widgets/state_views.dart';
import '../../master/data/master_repository.dart';
import '../../master/models/product.dart';
import '../../session/providers/session_provider.dart';
import '../data/load_service.dart';
import '../providers/load_providers.dart';

/// Review of a load: expected against received quantity for every line (per unit of measure), differences are marked,
/// signature on the screen, then accept. A difference makes the load "disputed" for the supervisor.
class LoadDetailScreen extends ConsumerStatefulWidget {
  const LoadDetailScreen({super.key, required this.loadId});

  final int loadId;

  @override
  ConsumerState<LoadDetailScreen> createState() => _LoadDetailScreenState();
}

class _LoadDetailScreenState extends ConsumerState<LoadDetailScreen> {
  final Map<int, double> _received = {};
  Map<int, Product> _products = {};
  String? _signature;
  final _note = TextEditingController();
  bool _busy = false;
  bool _init = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _prepare(VanLoad load) async {
    _init = true;
    final products = await ref.read(masterRepositoryProvider).productsByIds(load.lines.map((l) => l.productId));
    if (!mounted) return;
    setState(() {
      _products = {for (final p in products) p.id: p};
      for (var i = 0; i < load.lines.length; i++) {
        _received[i] = load.lines[i].qty;
      }
    });
  }

  Future<void> _accept(VanLoad load) async {
    final l10n = context.l10n;
    final config = ref.read(configProvider);
    if (config.features.requireSignatureOnLoad && _signature == null) {
      // The company wants a signature: open the pad straight away instead of just complaining.
      final path = await context.push<String>('/signature');
      if (path == null || !mounted) {
        if (mounted) showSnack(context, l10n.loadSignatureRequired, error: true);
        return;
      }
      setState(() => _signature = path);
    }
    setState(() => _busy = true);
    final lines = [
      for (var i = 0; i < load.lines.length; i++)
        ReceivedLine(productId: load.lines[i].productId, uomId: load.lines[i].uomId, expected: load.lines[i].qty, received: _received[i] ?? load.lines[i].qty),
    ];
    final state = await ref.read(loadServiceProvider).accept(load, lines, signaturePath: _signature, note: _note.text.trim());
    ref.read(syncControllerProvider).requestSoon();
    if (!mounted) return;
    showSnack(context, state == 'disputed' ? l10n.loadAcceptedDisputed : l10n.loadAcceptedOk);
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final async = ref.watch(loadProvider(widget.loadId));
    return async.when(
      loading: () => Scaffold(appBar: AppBar(), body: const LoadingView()),
      error: (e, _) => Scaffold(appBar: AppBar(), body: ErrorView(message: '$e')),
      data: (load) {
        if (load == null) return Scaffold(appBar: AppBar(), body: EmptyState(icon: Icons.search_off, title: l10n.documentNotFound));
        if (!_init) WidgetsBinding.instance.addPostFrameCallback((_) => _prepare(load));
        final editable = load.isPending;
        final diffs = [for (var i = 0; i < load.lines.length; i++) if (((_received[i] ?? load.lines[i].qty) - load.lines[i].qty).abs() > 1e-9) i];
        final receivedByLine = {for (final r in load.received) '${r.productId}:${r.uomId}': r.qtyReceived};
        return Scaffold(
          appBar: AppBar(title: Text(load.name, style: const TextStyle(fontWeight: FontWeight.w800))),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 140),
            children: [
              if (!editable)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: NoticeBanner(
                    kind: load.effectiveState == 'disputed' ? NoticeKind.warning : NoticeKind.success,
                    icon: load.effectiveState == 'disputed' ? Icons.report_gmailerrorred : Icons.check_circle_outline,
                    message: load.effectiveState == 'disputed' ? l10n.loadAcceptedDisputed : l10n.loadAcceptedOk,
                  ),
                ),
              if (editable) Padding(padding: const EdgeInsets.only(bottom: 12), child: Text(l10n.loadReviewHint, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant))),
              if (editable)
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton.icon(
                    onPressed: () => setState(() {
                      for (var i = 0; i < load.lines.length; i++) {
                        _received[i] = load.lines[i].qty;
                      }
                    }),
                    icon: const Icon(Icons.done_all),
                    label: Text(l10n.markAllCorrect),
                  ),
                ),
              for (var i = 0; i < load.lines.length; i++) ...[
                _LineCard(
                  product: _products[load.lines[i].productId],
                  line: load.lines[i],
                  received: editable ? (_received[i] ?? load.lines[i].qty) : (receivedByLine['${load.lines[i].productId}:${load.lines[i].uomId}'] ?? load.lines[i].qty),
                  editable: editable,
                  onChanged: (v) => setState(() => _received[i] = v < 0 ? 0 : v),
                ),
                const SizedBox(height: 8),
              ],
              if (editable) ...[
                const SizedBox(height: 8),
                if (diffs.isNotEmpty) NoticeBanner(kind: NoticeKind.warning, icon: Icons.report_gmailerrorred, title: l10n.loadDifferences(diffs.length.toString()), message: l10n.loadDifferencesHint),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    leading: Icon(_signature == null ? Icons.draw_outlined : Icons.check_circle, color: _signature == null ? theme.colorScheme.primary : StatusColors.ok),
                    title: Text(_signature == null ? l10n.signToAccept : l10n.signatureSaved),
                    subtitle: ref.watch(configProvider).features.requireSignatureOnLoad ? Text(l10n.required) : Text(l10n.optional),
                    trailing: FilledButton.tonal(
                      onPressed: () async {
                        final path = await context.push<String>('/signature');
                        if (path != null) setState(() => _signature = path);
                      },
                      child: Text(_signature == null ? l10n.sign : l10n.redo),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(controller: _note, maxLines: 2, textCapitalization: TextCapitalization.sentences, decoration: InputDecoration(labelText: l10n.noteOptional)),
              ],
            ],
          ),
          bottomNavigationBar: editable
              ? SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                    child: BigButton(label: diffs.isEmpty ? l10n.acceptLoad : l10n.acceptWithDifferences, icon: Icons.check_circle_outline, busy: _busy, color: diffs.isEmpty ? null : const Color(0xFFD97706), onPressed: () => _accept(load)),
                  ),
                )
              : null,
        );
      },
    );
  }
}

class _LineCard extends StatelessWidget {
  const _LineCard({required this.product, required this.line, required this.received, required this.editable, required this.onChanged});

  final Product? product;
  final LoadLine line;
  final double received;
  final bool editable;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final uom = product?.uomById(line.uomId)?.name ?? '';
    final diff = received - line.qty;
    final differs = diff.abs() > 1e-9;
    final color = differs ? theme.colorScheme.error : StatusColors.ok;
    return Card(
      shape: differs ? RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: color, width: 1.5)) : null,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(children: [
          ProductImage(url: product?.imageUrl ?? '', name: product?.name ?? '?', size: 46),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(product?.name ?? '#${line.productId}', maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text(l10n.expectedQty('${Fmt.qty(line.qty)} $uom'), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              if (differs) Padding(padding: const EdgeInsets.only(top: 4), child: StatusPill(label: l10n.differenceQty('${diff > 0 ? '+' : ''}${Fmt.qty(diff)}'), color: color, icon: Icons.warning_amber_rounded)),
            ]),
          ),
          if (editable)
            Container(
              decoration: BoxDecoration(color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.6), borderRadius: BorderRadius.circular(14)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(onPressed: () => onChanged(received - 1), icon: const Icon(Icons.remove)),
                SizedBox(width: 44, child: Text(Fmt.qty(received), textAlign: TextAlign.center, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900))),
                IconButton(onPressed: () => onChanged(received + 1), icon: const Icon(Icons.add)),
              ]),
            )
          else
            Text(Fmt.qty(received), style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900, color: color)),
        ]),
      ),
    );
  }
}
