import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/providers.dart';
import '../../../core/router/nav_helpers.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/snack.dart';
import '../../../core/widgets/state_views.dart';
import '../../session/providers/session_provider.dart';
import '../decoder/decoded_receipt.dart';
import '../decoder/escpos_decoder.dart';
import '../domain/receipt_data.dart';
import '../escpos/paper_width.dart';
import '../export/receipt_export.dart';
import '../layout/receipt_job_builder.dart';
import '../providers/printing_providers.dart';
import '../transport/print_service.dart';
import '../widgets/print_messages.dart';
import '../widgets/receipt_paper_view.dart';

/// A receipt: the exact preview of what the thermal printer prints (decoded from the real ESC/POS job, so it works
/// without a printer), Print / Reprint, Share as image or PDF, and "Done".
class ReceiptScreen extends ConsumerStatefulWidget {
  const ReceiptScreen({super.key, required this.type, required this.uuid, this.isNew = false});

  /// `sale`, `booking`, `returnNote` or `collection` (the `DocKind` names).
  final String type;
  final String uuid;

  /// Just created: print automatically (when a printer is set up) and leave to the outlet with "Done".
  final bool isNew;

  @override
  ConsumerState<ReceiptScreen> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends ConsumerState<ReceiptScreen> {
  ReceiptData? _data;
  DecodedReceipt? _decoded;
  Object? _error;
  bool _printing = false;
  PrintOutcome? _outcome;
  bool _autoDone = false;
  String _renderKey = '';
  int _renderTicket = 0;

  Future<ReceiptData?> _load() async {
    final ledger = ref.read(ledgerRepositoryProvider);
    final factory = ref.read(receiptFactoryProvider);
    final reprint = !widget.isNew;
    switch (widget.type) {
      case 'returnNote':
        final b = await ledger.getReturn(widget.uuid);
        return b == null ? null : factory.returnNote(b, reprint: reprint);
      case 'collection':
        final c = await ledger.getCollection(widget.uuid);
        return c == null ? null : factory.collection(c, reprint: reprint);
      default:
        final b = await ledger.getSale(widget.uuid);
        return b == null ? null : factory.sale(b, reprint: reprint);
    }
  }

  /// Rebuilds the preview when the document, the configuration or the printer preferences changed.
  Future<void> _render() async {
    final ticket = ++_renderTicket;
    try {
      final data = await _load();
      if (data == null) {
        if (mounted && ticket == _renderTicket) setState(() => _error = 'not_found');
        return;
      }
      final prefs = ref.read(printerPrefsProvider);
      final bytes = await ReceiptJobBuilder.build(data.copyWith(copies: 1), mode: prefs.mode, paper: prefs.paper);
      final decoded = EscPosDecoder.decode(bytes, prefs.paper);
      // A newer render started meanwhile: let it finish (it will print).
      if (!mounted || ticket != _renderTicket) return;
      setState(() {
        _data = data;
        _decoded = decoded;
        _error = null;
      });
      if (widget.isNew && !_autoDone) {
        _autoDone = true;
        // Read the chosen printer from the database (the stream provider may not have emitted yet).
        final device = await ref.read(printerRepositoryProvider).getDefault();
        if (prefs.autoPrint && device != null && mounted) unawaited(_print());
      }
    } catch (e) {
      if (mounted && ticket == _renderTicket) setState(() => _error = e);
    }
  }

  Future<void> _print() async {
    final data = _data;
    if (data == null || _printing) return;
    setState(() {
      _printing = true;
      _outcome = null;
    });
    final device = await ref.read(printerRepositoryProvider).getDefault();
    final settings = ref.read(printerSettingsProvider).copyWith(device: device);
    final outcome = await ref.read(printServiceProvider).printReceipt(data.copyWith(copies: ref.read(printerPrefsProvider).copies), settings);
    if (outcome.ok && settings.device != null) unawaited(ref.read(printerRepositoryProvider).markConnected(settings.device!.id));
    if (mounted) {
      setState(() {
        _printing = false;
        _outcome = outcome;
      });
    }
  }

  Future<void> _share(bool pdf) async {
    final data = _data;
    if (data == null) return;
    final paper = ref.read(printerPrefsProvider).paper;
    try {
      final Uint8List bytes = pdf ? await ReceiptExport.pdf(data, paper) : await ReceiptExport.png(data, paper);
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/receipt-${data.number}.${pdf ? 'pdf' : 'png'}');
      await file.writeAsBytes(bytes, flush: true);
      await SharePlus.instance.share(ShareParams(files: [XFile(file.path, mimeType: pdf ? 'application/pdf' : 'image/png')], subject: data.number));
    } catch (_) {
      if (mounted) showSnack(context, context.l10n.somethingWentWrong, error: true);
    }
  }

  void _askShare() {
    final l10n = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          ListTile(leading: const Icon(Icons.image_outlined), title: Text(l10n.shareAsImage), onTap: () { Navigator.pop(ctx); _share(false); }),
          ListTile(leading: const Icon(Icons.picture_as_pdf_outlined), title: Text(l10n.shareAsPdf), onTap: () { Navigator.pop(ctx); _share(true); }),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = ref.watch(localeProvider).languageCode;
    final prefs = ref.watch(printerPrefsProvider);
    final config = ref.watch(configProvider);
    final device = ref.watch(printerDeviceProvider).value;
    // Watch what the preview depends on and rebuild it when it changes.
    final sale = widget.type == 'sale' || widget.type == 'booking' ? ref.watch(_saleStatusProvider(widget.uuid)).value : null;
    final key = '${prefs.paper.mm}|${prefs.mode.name}|$locale|${config.receipt.language}|$sale|${ref.watch(logoRevisionProvider)}';
    if (key != _renderKey) {
      _renderKey = key;
      WidgetsBinding.instance.addPostFrameCallback((_) => _render());
    }
    final data = _data;
    final decoded = _decoded;
    final synced = data?.synced ?? false;
    return PopScope(
      canPop: !widget.isNew,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && widget.isNew) popToOutlet(context);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(data?.number ?? l10n.receipt, style: const TextStyle(fontWeight: FontWeight.w800)),
          leading: widget.isNew ? IconButton(icon: const Icon(Icons.close), onPressed: () => popToOutlet(context)) : null,
          actions: [
            if (data != null) Padding(padding: const EdgeInsetsDirectional.only(end: 12), child: StatusPill(label: synced ? l10n.statusSynced : l10n.statusWaitingToSync, color: synced ? const Color(0xFF16A34A) : theme.colorScheme.tertiary, icon: synced ? Icons.cloud_done_outlined : Icons.cloud_upload_outlined)),
          ],
        ),
        body: _error != null
            ? (_error == 'not_found' ? EmptyState(icon: Icons.search_off, title: l10n.documentNotFound) : ErrorView(message: '$_error', onRetry: _render))
            : decoded == null || data == null
                ? const LoadingView()
                : Column(children: [
                    if (_outcome != null || _printing)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                        child: _PrintBanner(printing: _printing, outcome: _outcome, deviceName: device?.name ?? '', onRetry: _print, onSettings: () => context.push('/settings/printer')),
                      ),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, c) => SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                          child: Center(child: ReceiptPaperView(decoded, prefs.paper, width: _width(c.maxWidth - 32, prefs.paper))),
                        ),
                      ),
                    ),
                    if (data.invoiceName.isNotEmpty)
                      Padding(padding: const EdgeInsets.only(bottom: 4), child: Text(l10n.invoiceNumberValue(data.invoiceName), style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant))),
                    SafeArea(
                      top: false,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          Row(children: [
                            Expanded(flex: 3, child: BigButton(label: widget.isNew ? l10n.print : l10n.reprint, icon: Icons.print_outlined, busy: _printing, height: 58, onPressed: _print)),
                            const SizedBox(width: 10),
                            Expanded(flex: 2, child: BigButton(label: l10n.share, icon: Icons.ios_share, outlined: true, height: 58, onPressed: _askShare)),
                          ]),
                          if (widget.isNew) ...[
                            const SizedBox(height: 10),
                            BigButton(label: l10n.done, icon: Icons.check, outlined: true, height: 54, onPressed: () => popToOutlet(context)),
                          ],
                        ]),
                      ),
                    ),
                  ]),
      ),
    );
  }

  static double _width(double available, PaperWidth paper) {
    final wanted = paper.dots * 0.85;
    return wanted > available ? available : wanted;
  }
}

/// Re-renders the receipt when the sale's status changes (invoice number and verification link arrive after sync).
final _saleStatusProvider = StreamProvider.family<String, String>((ref, uuid) {
  return ref.watch(ledgerRepositoryProvider).watchSale(uuid).map((b) => b == null ? '' : '${b.sale.status}|${b.sale.invoiceName}|${b.sale.verifyUrl}');
});

class _PrintBanner extends StatelessWidget {
  const _PrintBanner({required this.printing, required this.outcome, required this.deviceName, required this.onRetry, required this.onSettings});

  final bool printing;
  final PrintOutcome? outcome;
  final String deviceName;
  final VoidCallback onRetry;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (printing) return NoticeBanner(icon: Icons.print_outlined, message: l10n.printing(deviceName));
    final o = outcome!;
    if (o.ok) return NoticeBanner(kind: NoticeKind.success, icon: Icons.check_circle_outline, message: l10n.printedOk(deviceName));
    return NoticeBanner(
      kind: NoticeKind.error,
      icon: Icons.print_disabled_outlined,
      title: l10n.printFailed,
      message: printErrorText(l10n, o.error!),
      action: Wrap(spacing: 8, children: [
        FilledButton.tonal(onPressed: onRetry, child: Text(l10n.retry)),
        OutlinedButton(onPressed: onSettings, child: Text(l10n.printerSettings)),
      ]),
    );
  }
}
