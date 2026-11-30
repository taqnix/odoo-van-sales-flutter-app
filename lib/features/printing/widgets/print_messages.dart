import '../../../l10n/app_localizations.dart';
import '../transport/print_failure.dart';

/// A clear, translated message for each print failure.
String printErrorText(AppLocalizations l10n, PrintErrorCode code) => switch (code) {
      PrintErrorCode.bluetoothOff => l10n.printErrBluetoothOff,
      PrintErrorCode.permissionDenied => l10n.printErrPermission,
      PrintErrorCode.noPrinterSelected => l10n.printErrNoPrinter,
      PrintErrorCode.notConnected => l10n.printErrOutOfRange,
      PrintErrorCode.connectFailed => l10n.printErrConnect,
      PrintErrorCode.writeFailed => l10n.printErrWrite,
      PrintErrorCode.paperOut => l10n.printErrPaper,
      PrintErrorCode.unsupported => l10n.printErrUnsupported,
      PrintErrorCode.unknown => l10n.printErrUnknown,
    };
