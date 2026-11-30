import 'package:qr/qr.dart';

/// QR error correction levels, with the byte `GS ( k` expects for each.
enum QrErrorLevel {
  /// About 7 % recoverable.
  low(48),

  /// About 15 % recoverable (the default of the printing module).
  medium(49),

  /// About 25 % recoverable.
  quartile(50),

  /// About 30 % recoverable.
  high(51);

  const QrErrorLevel(this.escposCode);

  /// `n` of `GS ( k ... 31 45 n`.
  final int escposCode;

  QrErrorCorrectLevel get _qr => switch (this) {
        QrErrorLevel.low => QrErrorCorrectLevel.low,
        QrErrorLevel.medium => QrErrorCorrectLevel.medium,
        QrErrorLevel.quartile => QrErrorCorrectLevel.quartile,
        QrErrorLevel.high => QrErrorCorrectLevel.high,
      };

  /// Maps the `n` of `GS ( k ... 31 45 n` back to a level (unknown values give [medium]).
  static QrErrorLevel fromEscposCode(int code) =>
      QrErrorLevel.values.firstWhere((l) => l.escposCode == code, orElse: () => QrErrorLevel.medium);
}

/// A QR code as a square matrix of modules (true = dark), built with the pure Dart `qr` package. Used by the raster
/// renderer (crisp squares), the preview decoder (what the printer's own encoder would draw) and for sizing the
/// native `GS ( k` code.
class QrMatrix {
  QrMatrix._(this.size, this._dark);

  /// Encodes [data] (UTF-8) at the given error level; throws [InputTooLongException] when it cannot fit.
  factory QrMatrix.encode(String data, {QrErrorLevel level = QrErrorLevel.medium}) {
    final code = QrCode(payload: QrPayload.fromString(data), errorCorrectLevel: level._qr);
    final image = QrImage(code);
    final n = image.moduleCount;
    final dark = List<bool>.generate(n * n, (i) => image.isDark(i ~/ n, i % n), growable: false);
    return QrMatrix._(n, dark);
  }

  /// Modules per side (21 for version 1).
  final int size;
  final List<bool> _dark;

  /// True when the module at [row], [col] is dark.
  bool isDark(int row, int col) => _dark[row * size + col];
}
