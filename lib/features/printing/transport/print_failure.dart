/// Why a print job failed. The UI maps each code to a translated message.
enum PrintErrorCode {
  /// Bluetooth is switched off on the phone.
  bluetoothOff,

  /// The user denied the Bluetooth (Android 12+: nearby devices) permission.
  permissionDenied,

  /// No printer has been chosen in the settings.
  noPrinterSelected,

  /// The printer is out of range or switched off (a connection exists no more).
  notConnected,

  /// Opening the connection failed after several tries.
  connectFailed,

  /// The connection broke while sending.
  writeFailed,

  /// Paper out. Reserved: only reported by a transport that can read the printer status (the Bluetooth plugin
  /// cannot, so a missing paper roll prints nothing silently).
  paperOut,

  /// This platform has no Bluetooth printing (desktop, web).
  unsupported,

  /// Anything else (for example the receipt could not be rendered).
  unknown,
}

/// A failed print attempt as a plain value.
class PrintFailure {
  const PrintFailure(this.code, [this.message = '']);

  final PrintErrorCode code;

  /// Technical detail for logs, not for the user.
  final String message;

  @override
  String toString() => 'PrintFailure(${code.name}${message.isEmpty ? '' : ': $message'})';
}

/// Thrown by transports; [PrintService] turns it into a [PrintFailure].
class PrintException implements Exception {
  const PrintException(this.code, [this.message = '']);

  final PrintErrorCode code;
  final String message;

  PrintFailure get failure => PrintFailure(code, message);

  @override
  String toString() => 'PrintException(${code.name}${message.isEmpty ? '' : ': $message'})';
}
