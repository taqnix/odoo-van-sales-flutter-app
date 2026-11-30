import 'dart:io' show Platform;
import 'dart:typed_data';

import 'package:permission_handler/permission_handler.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';

import 'print_failure.dart';
import 'printer_device.dart';
import 'printer_transport.dart';

/// [PrinterTransport] on the `print_bluetooth_thermal` plugin (transport only; the bytes come from this module).
///
/// Android lists the paired classic (SPP) printers and needs the Bluetooth runtime permissions of Android 12+
/// (requested here with `permission_handler`); iOS lists nearby BLE devices and asks nothing up front.
class BluetoothThermalTransport implements PrinterTransport {
  BluetoothThermalTransport();

  PrinterDevice? _current;

  @override
  PrinterDevice? get current => _current;

  @override
  Stream<bool> get connectionChanges => const Stream<bool>.empty();

  @override
  Future<TransportReadiness> readiness() async {
    if (!Platform.isAndroid && !Platform.isIOS) return TransportReadiness.unsupported;
    if (Platform.isAndroid) {
      final statuses = await [Permission.bluetoothConnect, Permission.bluetoothScan].request();
      final denied = statuses.values.any((s) => !s.isGranted && !s.isLimited);
      if (denied) {
        // Android 11 and older never grant these runtime permissions; the plugin knows whether Bluetooth is usable.
        final pluginOk = await PrintBluetoothThermal.isPermissionBluetoothGranted;
        if (!pluginOk) return TransportReadiness.permissionDenied;
      }
    }
    final on = await PrintBluetoothThermal.bluetoothEnabled;
    return on ? TransportReadiness.ready : TransportReadiness.bluetoothOff;
  }

  @override
  Future<List<PrinterDevice>> scan() async {
    final kind = Platform.isIOS ? PrinterDevice.kindBle : PrinterDevice.kindClassic;
    try {
      final found = await PrintBluetoothThermal.pairedBluetooths;
      return [for (final b in found) PrinterDevice(id: b.macAdress, name: b.name, kind: kind)];
    } catch (e) {
      throw PrintException(PrintErrorCode.unknown, 'scan failed: $e');
    }
  }

  @override
  Future<void> connect(PrinterDevice device) async {
    try {
      if (await PrintBluetoothThermal.connectionStatus) {
        if (_current?.id == device.id) return;
        await PrintBluetoothThermal.disconnect;
      }
      final ok = await PrintBluetoothThermal.connect(macPrinterAddress: device.id);
      if (!ok) throw PrintException(PrintErrorCode.connectFailed, 'could not connect to ${device.name}');
      _current = device;
    } on PrintException {
      rethrow;
    } catch (e) {
      throw PrintException(PrintErrorCode.connectFailed, '$e');
    }
  }

  @override
  Future<bool> isConnected() async {
    try {
      return await PrintBluetoothThermal.connectionStatus;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> write(
    Uint8List bytes, {
    int chunkSize = 512,
    Duration chunkDelay = const Duration(milliseconds: 30),
  }) async {
    if (!await isConnected()) throw const PrintException(PrintErrorCode.notConnected, 'printer is not connected');
    final size = chunkSize < 1 ? 512 : chunkSize;
    for (var offset = 0; offset < bytes.length; offset += size) {
      final end = offset + size < bytes.length ? offset + size : bytes.length;
      bool ok;
      try {
        ok = await PrintBluetoothThermal.writeBytes(bytes.sublist(offset, end));
      } catch (e) {
        throw PrintException(PrintErrorCode.writeFailed, '$e');
      }
      if (!ok) {
        // A failed write on a dropped link means the printer went away (off or out of range).
        final still = await isConnected();
        throw PrintException(still ? PrintErrorCode.writeFailed : PrintErrorCode.notConnected, 'write failed at byte $offset of ${bytes.length}');
      }
      if (end < bytes.length && chunkDelay > Duration.zero) await Future<void>.delayed(chunkDelay);
    }
  }

  @override
  Future<void> disconnect() async {
    try {
      await PrintBluetoothThermal.disconnect;
    } catch (_) {
      // Already gone.
    }
  }
}
