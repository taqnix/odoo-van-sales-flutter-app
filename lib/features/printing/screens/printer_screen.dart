import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/section_card.dart';
import '../domain/receipt_data.dart';
import '../escpos/paper_width.dart';
import '../layout/print_mode.dart';
import '../providers/printing_providers.dart';
import '../transport/print_failure.dart';
import '../transport/print_service.dart';
import '../transport/printer_device.dart';
import '../transport/printer_transport.dart';
import '../widgets/print_messages.dart';

/// Pairing / selection of the Bluetooth receipt printer: scan, choose, remember, paper width, print mode, copies,
/// test print and the connection status with clear errors.
class PrinterScreen extends ConsumerStatefulWidget {
  const PrinterScreen({super.key});

  @override
  ConsumerState<PrinterScreen> createState() => _PrinterScreenState();
}

class _PrinterScreenState extends ConsumerState<PrinterScreen> {
  List<PrinterDevice> _found = const [];
  bool _scanning = false;
  bool _scanned = false;
  TransportReadiness _readiness = TransportReadiness.ready;
  bool _connected = false;
  bool _busy = false;
  PrintOutcome? _outcome;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshStatus();
      _scan();
    });
    _timer = Timer.periodic(const Duration(seconds: 4), (_) => _refreshStatus());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _refreshStatus() async {
    final t = ref.read(printerTransportProvider);
    final r = await t.readiness();
    final c = await t.isConnected();
    if (mounted) {
      setState(() {
        _readiness = r;
        _connected = c;
      });
    }
  }

  Future<void> _scan() async {
    setState(() => _scanning = true);
    try {
      final list = await ref.read(printerTransportProvider).scan();
      if (mounted) setState(() => _found = list);
    } catch (_) {}
    await _refreshStatus();
    if (mounted) {
      setState(() {
        _scanning = false;
        _scanned = true;
      });
    }
  }

  Future<void> _select(PrinterDevice d) async {
    setState(() {
      _busy = true;
      _outcome = null;
    });
    final prefs = ref.read(printerPrefsProvider);
    await ref.read(printerRepositoryProvider).selectDefault(d, paperMm: prefs.paper.mm);
    try {
      await ref.read(printerTransportProvider).connect(d);
      if (mounted) setState(() => _outcome = const PrintOutcome.success(bytesSent: 0, milliseconds: 0));
    } on PrintException catch (e) {
      if (mounted) setState(() => _outcome = PrintOutcome.failure(e.code, message: e.message));
    } catch (_) {
      if (mounted) setState(() => _outcome = const PrintOutcome.failure(PrintErrorCode.connectFailed));
    }
    await _refreshStatus();
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _test() async {
    final l10n = context.l10n;
    setState(() {
      _busy = true;
      _outcome = null;
    });
    final lang = ref.read(languageCodeProvider);
    final labels = lang == 'ar' && ref.read(printerPrefsProvider).mode == PrintMode.raster ? ReceiptLabels.arabic : ReceiptLabels.english;
    final outcome = await ref.read(printServiceProvider).testPrint(ref.read(printerSettingsProvider), labels: labels, languageCode: labels == ReceiptLabels.arabic ? 'ar' : 'en');
    await _refreshStatus();
    if (mounted) {
      setState(() {
        _busy = false;
        _outcome = outcome;
      });
      if (outcome.ok) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.testPrintSent)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final prefs = ref.watch(printerPrefsProvider);
    final device = ref.watch(printerDeviceProvider).value;
    final notifier = ref.read(printerPrefsProvider.notifier);
    final ios = defaultTargetPlatform == TargetPlatform.iOS;

    final readinessMessage = switch (_readiness) {
      TransportReadiness.ready => null,
      TransportReadiness.bluetoothOff => l10n.printErrBluetoothOff,
      TransportReadiness.permissionDenied => l10n.printErrPermission,
      TransportReadiness.unsupported => l10n.printErrUnsupported,
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.printerSettings, style: const TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
        children: [
          // Status.
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: (device == null ? theme.colorScheme.surfaceContainerHighest : (_connected ? const Color(0xFFDCFCE7) : theme.colorScheme.errorContainer)),
                    child: Icon(Icons.print_outlined, color: device == null ? theme.colorScheme.onSurfaceVariant : (_connected ? const Color(0xFF16A34A) : theme.colorScheme.error)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(device?.name.isNotEmpty == true ? device!.name : l10n.noPrinterChosen, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                      if (device != null) Text(device.id, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
                    ]),
                  ),
                  if (device != null) StatusPill(label: _connected ? l10n.printerConnected : l10n.printerNotConnected, color: _connected ? const Color(0xFF16A34A) : theme.colorScheme.error),
                ]),
                if (readinessMessage != null) ...[
                  const SizedBox(height: 12),
                  NoticeBanner(
                    kind: NoticeKind.error,
                    icon: Icons.bluetooth_disabled,
                    message: readinessMessage,
                    action: _readiness == TransportReadiness.permissionDenied ? OutlinedButton(onPressed: openAppSettings, child: Text(l10n.openSettings)) : null,
                  ),
                ],
                if (_outcome != null) ...[
                  const SizedBox(height: 12),
                  _outcome!.ok
                      ? NoticeBanner(kind: NoticeKind.success, icon: Icons.check_circle_outline, message: l10n.printerReady)
                      : NoticeBanner(kind: NoticeKind.error, icon: Icons.error_outline, message: printErrorText(l10n, _outcome!.error!)),
                ],
                const SizedBox(height: 14),
                Row(children: [
                  Expanded(child: BigButton(label: l10n.testPrint, icon: Icons.receipt_long_outlined, height: 54, busy: _busy, onPressed: device == null ? null : _test)),
                  if (device != null) ...[
                    const SizedBox(width: 10),
                    IconButton.outlined(
                      tooltip: l10n.removePrinter,
                      style: IconButton.styleFrom(minimumSize: const Size(54, 54)),
                      onPressed: () async {
                        await ref.read(printerTransportProvider).disconnect();
                        await ref.read(printerRepositoryProvider).forgetAll();
                        await _refreshStatus();
                      },
                      icon: const Icon(Icons.link_off),
                    ),
                  ],
                ]),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: l10n.paperWidth,
            icon: Icons.straighten,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SegmentedButton<PaperWidth>(
                showSelectedIcon: false,
                style: const ButtonStyle(minimumSize: WidgetStatePropertyAll(Size(0, 52))),
                segments: [
                  ButtonSegment(value: PaperWidth.mm58, label: Text(l10n.paper58)),
                  ButtonSegment(value: PaperWidth.mm80, label: Text(l10n.paper80)),
                ],
                selected: {prefs.paper},
                onSelectionChanged: (s) => notifier.update(prefs.copyWith(paper: s.first)),
              ),
              const SizedBox(height: 16),
              Text(l10n.printMode, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              SegmentedButton<PrintMode>(
                showSelectedIcon: false,
                style: const ButtonStyle(minimumSize: WidgetStatePropertyAll(Size(0, 52))),
                segments: [
                  ButtonSegment(value: PrintMode.raster, label: Text(l10n.printModeRaster)),
                  ButtonSegment(value: PrintMode.text, label: Text(l10n.printModeText)),
                ],
                selected: {prefs.mode},
                onSelectionChanged: (s) => notifier.update(prefs.copyWith(mode: s.first)),
              ),
              const SizedBox(height: 8),
              Text(prefs.mode == PrintMode.raster ? l10n.printModeRasterHint : l10n.printModeTextHint, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
            ]),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(children: [
              ListTile(
                title: Text(l10n.copies, style: const TextStyle(fontWeight: FontWeight.w700)),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  IconButton(onPressed: prefs.copies > 1 ? () => notifier.update(prefs.copyWith(copies: prefs.copies - 1)) : null, icon: const Icon(Icons.remove_circle_outline)),
                  Text('${prefs.copies}', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
                  IconButton(onPressed: prefs.copies < 5 ? () => notifier.update(prefs.copyWith(copies: prefs.copies + 1)) : null, icon: const Icon(Icons.add_circle_outline)),
                ]),
              ),
              SwitchListTile(title: Text(l10n.autoPrintAfterSale), subtitle: Text(l10n.autoPrintHint), value: prefs.autoPrint, onChanged: (v) => notifier.update(prefs.copyWith(autoPrint: v))),
              SwitchListTile(title: Text(l10n.openCashDrawer), value: prefs.openDrawer, onChanged: (v) => notifier.update(prefs.copyWith(openDrawer: v))),
            ]),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: l10n.availablePrinters,
            icon: Icons.bluetooth_searching,
            action: _scanning
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2.5))
                : TextButton.icon(onPressed: _scan, icon: const Icon(Icons.refresh), label: Text(l10n.scanForPrinters)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(ios ? l10n.printerHintIos : l10n.printerHintAndroid, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              const SizedBox(height: 8),
              if (_found.isEmpty && _scanned && !_scanning)
                Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: Text(l10n.noPrintersFound, style: theme.textTheme.bodyMedium)),
              for (final d in _found)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(d.isFake ? Icons.bug_report_outlined : Icons.print_outlined),
                  title: Text(d.isFake ? l10n.fakePrinter : d.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(d.id),
                  trailing: device?.id == d.id ? const Icon(Icons.check_circle, color: Color(0xFF16A34A)) : FilledButton.tonal(onPressed: _busy ? null : () => _select(d), child: Text(l10n.choose)),
                  onTap: _busy ? null : () => _select(d),
                ),
            ]),
          ),
        ],
      ),
    );
  }
}
