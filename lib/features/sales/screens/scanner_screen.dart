import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/constants/app_config.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/utils/formatters.dart';
import '../providers/basket_provider.dart';

/// Barcode scanner with torch and a manual entry fallback.
///
/// * Basket mode ([basketKey] set): every scan adds the product (or increments its line) in the unit of measure the
///   scanned packaging barcode stands for, and stays open for the next scan.
/// * Pick mode: the first scan closes the screen and returns the code (stock search).
class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key, this.basketKey, this.enableCamera = true});

  final BasketKey? basketKey;

  /// False in tests (no camera plugin).
  final bool enableCamera;

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen> {
  MobileScannerController? _scanner;
  final _manual = TextEditingController();
  String? _lastCode;
  DateTime _lastAt = DateTime.fromMillisecondsSinceEpoch(0);
  bool _busy = false;
  bool _torch = false;
  bool _cameraFailed = false;
  _Feedback? _feedback;

  @override
  void initState() {
    super.initState();
    if (widget.enableCamera) {
      _scanner = MobileScannerController(formats: const [BarcodeFormat.all], detectionSpeed: DetectionSpeed.noDuplicates, autoStart: true);
    }
    // Development helper: `--dart-define=DEBUG_SCAN_CODE=...` plays scans after a moment (simulators have no camera).
    // Several codes can be given, separated by commas.
    if (kDebugMode && AppConfig.debugScanCode.isNotEmpty) {
      final codes = AppConfig.debugScanCode.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
      for (var i = 0; i < codes.length; i++) {
        Future<void>.delayed(Duration(milliseconds: 1500 + i * 1800), () {
          if (mounted) _onCode(codes[i], force: true);
        });
      }
    }
  }

  @override
  void dispose() {
    _scanner?.dispose();
    _manual.dispose();
    super.dispose();
  }

  Future<void> _onCode(String raw, {bool force = false}) async {
    final code = raw.trim();
    if (code.isEmpty) return;
    final now = DateTime.now();
    if (!force && (_busy || (code == _lastCode && now.difference(_lastAt) < const Duration(seconds: 2)))) return;
    _lastCode = code;
    _lastAt = now;
    final key = widget.basketKey;
    if (key == null) {
      if (mounted) context.pop(code);
      return;
    }
    setState(() => _busy = true);
    final l10n = context.l10n;
    final hit = await ref.read(masterRepositoryProvider).lookupBarcode(code);
    if (!mounted) return;
    if (hit == null) {
      setState(() {
        _busy = false;
        _feedback = _Feedback(ok: false, text: l10n.unknownBarcode(code));
      });
      return;
    }
    final notifier = ref.read(basketProvider(key).notifier);
    final sold = key.kind == 'return' ? (await ref.read(ledgerRepositoryProvider).soldTo(key.partnerId)).where((s) => s.productId == hit.product.id && s.uomId == (hit.uom ?? hit.product.baseUom).id).firstOrNull : null;
    final outcome = await notifier.add(hit.product, uom: hit.uom, price: sold?.unitPrice);
    if (!mounted) return;
    final uomName = (hit.uom ?? hit.product.baseUom).name;
    setState(() {
      _busy = false;
      _feedback = outcome.blocked
          ? _Feedback(ok: false, text: l10n.stockBlocked(Fmt.qty(outcome.available < 0 ? 0 : outcome.available)))
          : _Feedback(ok: true, text: l10n.scanAdded(hit.product.name, uomName, Fmt.qty(outcome.line?.qty ?? 1)));
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final key = widget.basketKey;
    final basket = key == null ? null : ref.watch(basketProvider(key)).basket;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.scanProduct, style: const TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          if (_scanner != null)
            IconButton(
              tooltip: l10n.torch,
              icon: Icon(_torch ? Icons.flash_on : Icons.flash_off),
              onPressed: () async {
                await _scanner?.toggleTorch();
                if (mounted) setState(() => _torch = !_torch);
              },
            ),
        ],
      ),
      body: Column(children: [
        Expanded(
          child: Stack(fit: StackFit.expand, children: [
            Container(color: Colors.black),
            if (_scanner != null)
              MobileScanner(
                controller: _scanner,
                onDetect: (capture) {
                  final code = capture.barcodes.map((b) => b.rawValue).whereType<String>().firstOrNull;
                  if (code != null) _onCode(code);
                },
                errorBuilder: (context, error) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted && !_cameraFailed) setState(() => _cameraFailed = true);
                  });
                  return _CameraUnavailable(message: l10n.cameraUnavailable);
                },
              )
            else
              _CameraUnavailable(message: l10n.cameraUnavailable),
            if (!_cameraFailed && _scanner != null)
              IgnorePointer(
                child: Center(
                  child: Container(
                    width: 280,
                    height: 180,
                    decoration: BoxDecoration(border: Border.all(color: Colors.white.withValues(alpha: 0.9), width: 3), borderRadius: BorderRadius.circular(18)),
                  ),
                ),
              ),
            if (_feedback != null)
              Positioned(
                left: 16,
                right: 16,
                top: 16,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: _feedback!.ok ? const Color(0xFF16A34A) : theme.colorScheme.error, borderRadius: BorderRadius.circular(14)),
                  child: Row(children: [
                    Icon(_feedback!.ok ? Icons.check_circle : Icons.error_outline, color: Colors.white),
                    const SizedBox(width: 10),
                    Expanded(child: Text(_feedback!.text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700))),
                  ]),
                ),
              ),
          ]),
        ),
        Material(
          color: theme.colorScheme.surface,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Row(children: [
                  Expanded(
                    child: TextField(
                      controller: _manual,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (v) {
                        _onCode(v, force: true);
                        _manual.clear();
                      },
                      decoration: InputDecoration(labelText: l10n.enterCodeManually, prefixIcon: const Icon(Icons.keyboard_outlined)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    height: 56,
                    child: FilledButton.tonal(
                      onPressed: _busy
                          ? null
                          : () {
                              _onCode(_manual.text, force: true);
                              _manual.clear();
                            },
                      child: Text(l10n.add),
                    ),
                  ),
                ]),
                if (basket != null && !basket.isEmpty) ...[
                  const SizedBox(height: 10),
                  FilledButton(
                    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                    onPressed: () => context.pop(),
                    child: Text(l10n.scanDone(Fmt.qty(basket.itemCount))),
                  ),
                ],
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}

class _Feedback {
  const _Feedback({required this.ok, required this.text});
  final bool ok;
  final String text;
}

class _CameraUnavailable extends StatelessWidget {
  const _CameraUnavailable({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF111827),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(32),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.qr_code_scanner, size: 64, color: Colors.white54),
        const SizedBox(height: 16),
        Text(message, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 15)),
      ]),
    );
  }
}
