import 'dart:typed_data';

import 'printer_device.dart';

/// Whether printing can start on this phone right now.
enum TransportReadiness {
  /// Bluetooth is on and permitted.
  ready,

  /// Bluetooth is switched off.
  bluetoothOff,

  /// The Bluetooth permission was denied.
  permissionDenied,

  /// This platform cannot print over Bluetooth.
  unsupported,
}

/// The link to one printer at a time. Implementations throw [PrintException] for expected failures.
abstract class PrinterTransport {
  /// Checks (and, on Android 12+, requests) permissions and the Bluetooth state.
  Future<TransportReadiness> readiness();

  /// Printers to choose from: paired classic printers on Android, nearby BLE devices on iOS.
  Future<List<PrinterDevice>> scan();

  /// Opens the connection to [device]. Throws [PrintException] ([PrintErrorCode.connectFailed]) on failure.
  Future<void> connect(PrinterDevice device);

  /// True while the connection is open.
  Future<bool> isConnected();

  /// The device the transport is connected to (or last connected to), if any.
  PrinterDevice? get current;

  /// Sends [bytes] in pieces of [chunkSize] bytes with [chunkDelay] between them so the printer buffer never
  /// overflows. Throws [PrintException] ([PrintErrorCode.notConnected] / [PrintErrorCode.writeFailed]).
  Future<void> write(
    Uint8List bytes, {
    int chunkSize = 512,
    Duration chunkDelay = const Duration(milliseconds: 30),
  });

  /// Closes the connection (never throws).
  Future<void> disconnect();

  /// Connection state changes, when the transport can observe them (default: none).
  Stream<bool> get connectionChanges => const Stream<bool>.empty();
}
