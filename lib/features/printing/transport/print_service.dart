import 'dart:typed_data';

import '../domain/receipt_data.dart';
import '../domain/receipt_samples.dart';
import '../escpos/paper_width.dart';
import '../layout/print_mode.dart';
import '../layout/receipt_job_builder.dart';
import 'print_failure.dart';
import 'printer_device.dart';
import 'printer_transport.dart';

/// The printer configuration of this phone.
class PrinterSettings {
  const PrinterSettings({this.device, this.paper = PaperWidth.mm58, this.mode = PrintMode.raster, this.openDrawer = false});

  /// The chosen printer (null: none selected yet).
  final PrinterDevice? device;
  final PaperWidth paper;
  final PrintMode mode;

  /// Pulse the cash drawer connector with every receipt.
  final bool openDrawer;

  PrinterSettings copyWith({PrinterDevice? device, PaperWidth? paper, PrintMode? mode, bool? openDrawer}) => PrinterSettings(
        device: device ?? this.device,
        paper: paper ?? this.paper,
        mode: mode ?? this.mode,
        openDrawer: openDrawer ?? this.openDrawer,
      );
}

/// The result of a print attempt. Never an exception: check [ok] and map [error] to a message.
class PrintOutcome {
  const PrintOutcome.success({required this.bytesSent, required this.milliseconds})
      : ok = true,
        error = null,
        message = '';

  const PrintOutcome.failure(PrintErrorCode this.error, {this.message = '', this.bytesSent = 0, this.milliseconds = 0}) : ok = false;

  final bool ok;
  final PrintErrorCode? error;

  /// Technical detail for logs.
  final String message;
  final int bytesSent;
  final int milliseconds;

  PrintFailure? get failure => error == null ? null : PrintFailure(error!, message);

  @override
  String toString() => ok ? 'PrintOutcome(ok, $bytesSent bytes, $milliseconds ms)' : 'PrintOutcome(${error!.name}: $message)';
}

/// Prints receipts: checks Bluetooth, connects (3 tries with a short back-off), builds the job with
/// [ReceiptJobBuilder], sends it and, when the link broke while sending, reconnects once and sends it again.
/// Every problem is returned as a [PrintOutcome]; nothing is thrown to the UI.
class PrintService {
  PrintService(
    this.transport, {
    this.connectAttempts = 3,
    this.backoff = const [Duration(milliseconds: 300), Duration(milliseconds: 800)],
    this.chunkSize = 512,
    this.chunkDelay = const Duration(milliseconds: 30),
    Future<void> Function(Duration)? delay,
  }) : _delay = delay ?? Future<void>.delayed;

  final PrinterTransport transport;

  /// Connection tries before giving up.
  final int connectAttempts;

  /// Pause before try 2, 3, ... (the last value repeats).
  final List<Duration> backoff;
  final int chunkSize;
  final Duration chunkDelay;
  final Future<void> Function(Duration) _delay;

  /// Prints [data] with [settings].
  Future<PrintOutcome> printReceipt(ReceiptData data, PrinterSettings settings) => _run(
        settings,
        () => ReceiptJobBuilder.build(data, mode: settings.mode, paper: settings.paper, openDrawer: settings.openDrawer),
      );

  /// Prints the sample page of the printer settings.
  Future<PrintOutcome> testPrint(
    PrinterSettings settings, {
    ReceiptLabels labels = ReceiptLabels.english,
    String languageCode = 'en',
  }) {
    final data = ReceiptSamples.testPage(labels: labels, languageCode: languageCode, printerName: settings.device?.name ?? '');
    return printReceipt(data, settings);
  }

  /// Sends ready-made ESC/POS bytes (for example a job built elsewhere).
  Future<PrintOutcome> printBytes(Uint8List bytes, PrinterSettings settings) => _run(settings, () async => bytes);

  Future<PrintOutcome> _run(PrinterSettings settings, Future<Uint8List> Function() build) async {
    final clock = Stopwatch()..start();
    PrintOutcome failure(PrintErrorCode code, [String message = '']) =>
        PrintOutcome.failure(code, message: message, milliseconds: clock.elapsedMilliseconds);

    final device = settings.device;
    if (device == null) return failure(PrintErrorCode.noPrinterSelected, 'no printer selected');
    try {
      switch (await transport.readiness()) {
        case TransportReadiness.ready:
          break;
        case TransportReadiness.bluetoothOff:
          return failure(PrintErrorCode.bluetoothOff);
        case TransportReadiness.permissionDenied:
          return failure(PrintErrorCode.permissionDenied);
        case TransportReadiness.unsupported:
          return failure(PrintErrorCode.unsupported);
      }

      final Uint8List job;
      try {
        job = await build();
      } catch (e) {
        return failure(PrintErrorCode.unknown, 'could not build the receipt: $e');
      }

      if (!await _isReadyFor(device)) await _connect(device, PrintErrorCode.connectFailed);
      try {
        await transport.write(job, chunkSize: chunkSize, chunkDelay: chunkDelay);
      } on PrintException catch (e) {
        if (!_retryable(e.code)) rethrow;
        // The link broke while sending (printer off, out of range, Bluetooth hiccup): reconnect once and resend.
        await transport.disconnect();
        await _connect(device, PrintErrorCode.notConnected);
        await transport.write(job, chunkSize: chunkSize, chunkDelay: chunkDelay);
      }
      return PrintOutcome.success(bytesSent: job.length, milliseconds: clock.elapsedMilliseconds);
    } on PrintException catch (e) {
      return failure(e.code, e.message);
    } catch (e) {
      return failure(PrintErrorCode.unknown, '$e');
    }
  }

  bool _retryable(PrintErrorCode code) => code == PrintErrorCode.notConnected || code == PrintErrorCode.writeFailed;

  Future<bool> _isReadyFor(PrinterDevice device) async {
    if (!await transport.isConnected()) return false;
    final current = transport.current;
    return current == null || current.id == device.id;
  }

  /// Connects with up to [connectAttempts] tries; throws [PrintException] with [code] when all of them fail.
  Future<void> _connect(PrinterDevice device, PrintErrorCode code) async {
    var last = '';
    for (var attempt = 1; attempt <= connectAttempts; attempt++) {
      try {
        await transport.connect(device);
        return;
      } on PrintException catch (e) {
        last = e.message;
        if (e.code == PrintErrorCode.permissionDenied || e.code == PrintErrorCode.bluetoothOff) rethrow;
      }
      if (attempt < connectAttempts) {
        final wait = backoff.isEmpty ? Duration.zero : backoff[(attempt - 1).clamp(0, backoff.length - 1)];
        await _delay(wait);
      }
    }
    throw PrintException(code, last.isEmpty ? 'could not connect after $connectAttempts tries' : last);
  }
}
