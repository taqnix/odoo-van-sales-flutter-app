import 'dart:io';
import 'dart:typed_data';

import 'print_failure.dart';
import 'printer_device.dart';
import 'printer_transport.dart';

/// An in-memory printer for tests, debug builds and the simulator. Every written job is kept in [jobs] (and
/// optionally saved as `.bin` files), and failures can be switched on to exercise the error handling.
class FakePrinterTransport implements PrinterTransport {
  FakePrinterTransport({
    this.sinkDirectory,
    PrinterDevice? device,
    this.readinessValue = TransportReadiness.ready,
    this.connected = false,
  }) : fakeDevice = device ?? const PrinterDevice(id: 'FA:KE:00:00:00:01', name: 'Fake Printer', kind: PrinterDevice.kindFake, paperMm: 80);

  /// When set, each job is also saved there as `job_001.bin`, `job_002.bin`, ...
  final Directory? sinkDirectory;

  /// The printer [scan] returns.
  final PrinterDevice fakeDevice;

  /// What [readiness] reports (set to [TransportReadiness.bluetoothOff] to simulate switched-off Bluetooth).
  TransportReadiness readinessValue;

  /// Connection state; starts disconnected so the first print exercises the connect path.
  bool connected;

  /// Out of range / switched off: [connect] fails and a connected link drops on the next write.
  bool outOfRange = false;

  /// The next N [connect] calls fail with [PrintErrorCode.connectFailed].
  int failNextConnects = 0;

  /// The next N [write] calls fail with [PrintErrorCode.writeFailed] and drop the connection.
  int failNextWrites = 0;

  /// Every job written, in order.
  final List<Uint8List> jobs = [];

  int connectCalls = 0;
  int writeCalls = 0;
  int disconnectCalls = 0;
  PrinterDevice? _current;

  /// The bytes of the last job (empty before the first).
  Uint8List get lastJob => jobs.isEmpty ? Uint8List(0) : jobs.last;

  @override
  PrinterDevice? get current => _current;

  @override
  Stream<bool> get connectionChanges => const Stream<bool>.empty();

  @override
  Future<TransportReadiness> readiness() async => readinessValue;

  @override
  Future<List<PrinterDevice>> scan() async => [fakeDevice];

  @override
  Future<void> connect(PrinterDevice device) async {
    connectCalls++;
    if (outOfRange) throw const PrintException(PrintErrorCode.connectFailed, 'fake printer out of range');
    if (failNextConnects > 0) {
      failNextConnects--;
      throw const PrintException(PrintErrorCode.connectFailed, 'fake connect failure');
    }
    connected = true;
    _current = device;
  }

  @override
  Future<bool> isConnected() async => connected;

  @override
  Future<void> write(
    Uint8List bytes, {
    int chunkSize = 512,
    Duration chunkDelay = const Duration(milliseconds: 30),
  }) async {
    writeCalls++;
    if (!connected) throw const PrintException(PrintErrorCode.notConnected, 'fake printer not connected');
    if (outOfRange) {
      connected = false;
      throw const PrintException(PrintErrorCode.notConnected, 'fake printer went out of range');
    }
    if (failNextWrites > 0) {
      failNextWrites--;
      connected = false;
      throw const PrintException(PrintErrorCode.writeFailed, 'fake write failure');
    }
    jobs.add(Uint8List.fromList(bytes));
    final dir = sinkDirectory;
    if (dir != null) {
      await dir.create(recursive: true);
      final name = 'job_${jobs.length.toString().padLeft(3, '0')}.bin';
      await File('${dir.path}/$name').writeAsBytes(bytes);
    }
  }

  @override
  Future<void> disconnect() async {
    disconnectCalls++;
    connected = false;
  }
}
