import '../escpos/escpos.dart';
import '../escpos/paper_width.dart';
import '../escpos/qr_matrix.dart';
import '../escpos/raster_bitmap.dart';

/// One thing the printer would put on paper.
sealed class DecodedBlock {
  const DecodedBlock();
}

/// A printed text line. The style is the one in effect when its first character was received, as on a real
/// printer where ESC/POS style changes apply from the next character on.
class DecodedTextLine extends DecodedBlock {
  const DecodedTextLine({
    required this.text,
    this.align = PrintAlign.left,
    this.bold = false,
    this.underline = false,
    this.widthMul = 1,
    this.heightMul = 1,
  });

  final String text;
  final PrintAlign align;
  final bool bold;
  final bool underline;

  /// `GS !` magnification (1..8).
  final int widthMul;
  final int heightMul;

  /// Character cells the line occupies (double width characters take two).
  int get columns => text.length * widthMul;

  @override
  String toString() => 'DecodedTextLine(${align.name}${bold ? ', bold' : ''}, ${widthMul}x$heightMul, "$text")';
}

/// Paper fed without printing (`ESC d n`).
class DecodedFeed extends DecodedBlock {
  const DecodedFeed(this.lines);
  final int lines;
}

/// A `GS v 0` image (consecutive bands are merged into one bitmap).
class DecodedBitmap extends DecodedBlock {
  const DecodedBitmap(this.bitmap, {this.align = PrintAlign.left});
  final RasterBitmap bitmap;
  final PrintAlign align;
}

/// A native `GS ( k` QR code as the printer would draw it.
class DecodedQr extends DecodedBlock {
  const DecodedQr({required this.data, required this.matrix, required this.moduleSize, required this.level, this.align = PrintAlign.left});

  /// The text stored in the code.
  final String data;
  final QrMatrix matrix;

  /// Dots per module.
  final int moduleSize;
  final QrErrorLevel level;
  final PrintAlign align;

  /// Printed side length in dots.
  int get dots => matrix.size * moduleSize;
}

/// A 1-D barcode (`GS k`).
class DecodedBarcode extends DecodedBlock {
  const DecodedBarcode({required this.data, required this.type, this.align = PrintAlign.left});
  final String data;
  final int type;
  final PrintAlign align;
}

/// A paper cut (`GS V`).
class DecodedCut extends DecodedBlock {
  const DecodedCut({required this.partial});
  final bool partial;
}

/// A cash drawer pulse (`ESC p`).
class DecodedDrawerPulse extends DecodedBlock {
  const DecodedDrawerPulse();
}

/// What a byte stream would print, in order. Produced by `EscPosDecoder.decode`.
class DecodedReceipt {
  const DecodedReceipt(this.paper, this.blocks);

  final PaperWidth paper;
  final List<DecodedBlock> blocks;

  /// The text lines only.
  List<DecodedTextLine> get textLines => blocks.whereType<DecodedTextLine>().toList(growable: false);

  /// The text lines joined with line feeds.
  String get plainText => textLines.map((l) => l.text).join('\n');

  /// The widest text line in character cells (never above `paper.columns` for the module's own jobs).
  int get maxLineColumns => textLines.fold(0, (m, l) => l.columns > m ? l.columns : m);

  /// Bitmaps in print order.
  List<DecodedBitmap> get bitmaps => blocks.whereType<DecodedBitmap>().toList(growable: false);

  /// QR codes in print order.
  List<DecodedQr> get qrCodes => blocks.whereType<DecodedQr>().toList(growable: false);

  /// Number of cuts (one per printed copy).
  int get cutCount => blocks.whereType<DecodedCut>().length;

  /// Number of drawer pulses.
  int get drawerPulses => blocks.whereType<DecodedDrawerPulse>().length;
}
