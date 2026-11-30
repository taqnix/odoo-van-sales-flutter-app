import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_config.dart';
import '../../../core/providers.dart';
import '../../session/providers/session_provider.dart';
import '../../../core/l10n/locale_provider.dart';
import '../data/printer_repository.dart';
import '../data/receipt_factory.dart';
import '../escpos/paper_width.dart';
import '../layout/print_mode.dart';
import '../transport/bluetooth_thermal_transport.dart';
import '../transport/fake_printer_transport.dart';
import '../transport/print_service.dart';
import '../transport/printer_device.dart';
import '../transport/printer_transport.dart';

/// Routes to the in-memory fake printer (debug builds) or to the Bluetooth plugin, depending on the chosen device. The
/// fake printer is only offered in debug builds, so a release build can never print to it.
class AppPrinterTransport implements PrinterTransport {
  AppPrinterTransport({PrinterTransport? bluetooth, FakePrinterTransport? fake})
      : bluetooth = bluetooth ?? BluetoothThermalTransport(),
        fake = fake ?? FakePrinterTransport(sinkDirectory: _sink());

  final PrinterTransport bluetooth;
  final FakePrinterTransport fake;
  PrinterTransport? _active;

  static Directory? _sink() {
    if (!kDebugMode) return null;
    try {
      final d = Directory('${Directory.systemTemp.path}/vs_fake_printer')..createSync(recursive: true);
      return d;
    } catch (_) {
      return null;
    }
  }

  PrinterTransport get _t => _active ?? bluetooth;

  @override
  PrinterDevice? get current => _t.current;

  @override
  Stream<bool> get connectionChanges => _t.connectionChanges;

  @override
  Future<TransportReadiness> readiness() => _t.readiness();

  @override
  Future<List<PrinterDevice>> scan() async {
    final list = await bluetooth.scan();
    return [...list, if (kDebugMode) fake.fakeDevice];
  }

  @override
  Future<void> connect(PrinterDevice device) async {
    _active = device.isFake ? fake : bluetooth;
    await _active!.connect(device);
  }

  @override
  Future<bool> isConnected() => _t.isConnected();

  @override
  Future<void> write(Uint8List bytes, {int chunkSize = 512, Duration chunkDelay = const Duration(milliseconds: 30)}) =>
      _t.write(bytes, chunkSize: chunkSize, chunkDelay: chunkDelay);

  @override
  Future<void> disconnect() async {
    await _t.disconnect();
  }
}

final printerTransportProvider = Provider<PrinterTransport>((ref) => AppPrinterTransport());

final printServiceProvider = Provider<PrintService>((ref) => PrintService(ref.watch(printerTransportProvider)));

final printerRepositoryProvider = Provider<PrinterRepository>((ref) => PrinterRepository(ref.watch(databaseProvider)));

/// The chosen default printer (null: none yet).
final printerDeviceProvider = StreamProvider<PrinterDevice?>((ref) => ref.watch(printerRepositoryProvider).watchDefault());

/// Printer preferences kept on the phone: paper width, print mode (the server default unless changed), copies, auto
/// print after a sale, cash drawer.
class PrinterPrefs {
  const PrinterPrefs({this.paper = PaperWidth.mm58, this.mode = PrintMode.raster, this.copies = 1, this.autoPrint = true, this.openDrawer = false});

  final PaperWidth paper;
  final PrintMode mode;
  final int copies;
  final bool autoPrint;
  final bool openDrawer;

  PrinterPrefs copyWith({PaperWidth? paper, PrintMode? mode, int? copies, bool? autoPrint, bool? openDrawer}) => PrinterPrefs(
        paper: paper ?? this.paper,
        mode: mode ?? this.mode,
        copies: copies ?? this.copies,
        autoPrint: autoPrint ?? this.autoPrint,
        openDrawer: openDrawer ?? this.openDrawer,
      );
}

class PrinterPrefsNotifier extends Notifier<PrinterPrefs> {
  static const _kPaper = 'printer.paper_mm';
  static const _kMode = 'printer.mode';
  static const _kCopies = 'printer.copies';
  static const _kAuto = 'printer.auto';
  static const _kDrawer = 'printer.drawer';

  @override
  PrinterPrefs build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final receipt = ref.watch(configProvider.select((c) => c.receipt));
    return PrinterPrefs(
      paper: PaperWidth.fromMm(prefs.getInt(_kPaper) ?? receipt.paperMm),
      mode: PrintMode.parse(prefs.getString(_kMode) ?? receipt.printMode),
      copies: prefs.getInt(_kCopies) ?? receipt.copies,
      autoPrint: prefs.getBool(_kAuto) ?? true,
      openDrawer: prefs.getBool(_kDrawer) ?? false,
    );
  }

  Future<void> update(PrinterPrefs next) async {
    final prefs = ref.read(sharedPreferencesProvider);
    state = next;
    await prefs.setInt(_kPaper, next.paper.mm);
    await prefs.setString(_kMode, next.mode.name);
    await prefs.setInt(_kCopies, next.copies);
    await prefs.setBool(_kAuto, next.autoPrint);
    await prefs.setBool(_kDrawer, next.openDrawer);
    unawaited(ref.read(printerRepositoryProvider).setPaper(next.paper.mm));
  }
}

final printerPrefsProvider = NotifierProvider<PrinterPrefsNotifier, PrinterPrefs>(PrinterPrefsNotifier.new);

/// What the print service needs: the chosen device and the preferences.
final printerSettingsProvider = Provider<PrinterSettings>((ref) {
  final prefs = ref.watch(printerPrefsProvider);
  return PrinterSettings(device: ref.watch(printerDeviceProvider).value, paper: prefs.paper, mode: prefs.mode, openDrawer: prefs.openDrawer);
});

/// True when a debug build was started with `--dart-define=DEBUG_FAKE_PRINTER=true`.
bool get fakePrinterByDefault => kDebugMode && AppConfig.debugFakePrinter;

final logoCacheProvider = Provider<LogoCache>((ref) => LogoCache(ref.watch(keyValueStoreProvider)));

/// The cached company logo (PNG bytes), refreshed after every successful sync.
final logoBytesProvider = FutureProvider<Uint8List?>((ref) {
  ref.watch(logoRevisionProvider);
  return ref.watch(logoCacheProvider).read();
});

class _Revision extends Notifier<int> {
  @override
  int build() => 0;
  void bump() => state++;
}

final logoRevisionProvider = NotifierProvider<_Revision, int>(_Revision.new);

/// The factory that turns documents into receipts with the current configuration.
final receiptFactoryProvider = Provider<ReceiptFactory>((ref) {
  final config = ref.watch(configProvider);
  final prefs = ref.watch(printerPrefsProvider);
  final session = ref.watch(sessionProvider);
  return ReceiptFactory(
    config: config,
    salesman: session.user?.name ?? '',
    vanCode: session.van?.code ?? '',
    logoPng: ref.watch(logoBytesProvider).value,
    languageCode: ref.watch(localeProvider).languageCode,
    mode: prefs.mode,
    copies: prefs.copies,
  );
});
