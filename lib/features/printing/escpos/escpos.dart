import 'dart:convert';
import 'dart:typed_data';

import 'code_page.dart';
import 'paper_width.dart';
import 'qr_matrix.dart';
import 'raster_bitmap.dart';

/// Horizontal alignment (`ESC a n`).
enum PrintAlign {
  left(0),
  center(1),
  right(2);

  const PrintAlign(this.code);
  final int code;
}

/// Barcode symbologies supported by [EscPos.barcode].
enum BarcodeType {
  /// Code 128, character set B (the `{B` prefix is added).
  code128(73),

  /// Code 39.
  code39(69),

  /// EAN-13 (12 or 13 digits).
  ean13(67);

  const BarcodeType(this.code);
  final int code;
}

/// Builds an ESC/POS byte stream. Pure Dart, no printer I/O.
///
/// Commands are emitted exactly as the Epson ESC/POS reference defines them, which every mainstream 58 / 80 mm
/// thermal printer (Epson, Xprinter, Sunmi, Rongta, Munbyn, Goojprt ...) understands.
class EscPos {
  EscPos(this.paper, {CodePage codePage = CodePage.cp437}) : _codePage = codePage;

  /// The roll the job is for (decides [columns] and the separator width).
  final PaperWidth paper;

  CodePage _codePage;
  final BytesBuilder _out = BytesBuilder();

  static const int _esc = 0x1B;
  static const int _gs = 0x1D;
  static const int _lf = 0x0A;

  /// The code page text is currently encoded with.
  CodePage get codePage => _codePage;

  /// Characters per line at normal size.
  int get columns => paper.columns;

  /// Everything emitted so far.
  Uint8List get bytes => _out.toBytes();

  /// Number of bytes emitted so far.
  int get length => _out.length;

  /// Appends raw bytes.
  void raw(List<int> data) => _out.add(data);

  /// `ESC @`: reset the printer (also resets its code page to the power-on default, so [codePage] returns to CP437).
  void init() {
    raw(const [_esc, 0x40]);
    _codePage = CodePage.cp437;
  }

  /// Encodes [value] with the current code page and prints it (no line feed).
  void text(String value) => raw(_codePage.encode(value));

  /// Prints [value] and a line feed.
  void line([String value = '']) {
    text(value);
    newline();
  }

  /// A line feed.
  void newline() => _out.addByte(_lf);

  /// `ESC d n`: print the buffer and feed [lines] lines.
  void feed([int lines = 1]) => raw([_esc, 0x64, lines.clamp(0, 255)]);

  /// `ESC a n`.
  void align(PrintAlign value) => raw([_esc, 0x61, value.code]);

  /// `ESC E n`.
  void bold(bool on) => raw([_esc, 0x45, on ? 1 : 0]);

  /// `ESC - n`: 0 off, 1 thin, 2 thick.
  void underline([int mode = 1]) => raw([_esc, 0x2D, mode.clamp(0, 2)]);

  /// `GS ! n`: character magnification, [width] and [height] 1..8.
  void size(int width, int height) {
    final w = width.clamp(1, 8) - 1;
    final h = height.clamp(1, 8) - 1;
    raw([_gs, 0x21, (w << 4) | h]);
  }

  /// Normal size.
  void normalSize() => size(1, 1);

  /// Double height only.
  void doubleHeight() => size(1, 2);

  /// Double width and height.
  void doubleSize() => size(2, 2);

  /// `ESC 3 n` (dots), or `ESC 2` (default spacing) when [dots] is null.
  void lineSpacing([int? dots]) => dots == null ? raw(const [_esc, 0x32]) : raw([_esc, 0x33, dots.clamp(0, 255)]);

  /// `ESC t n`: select [page] and encode following text with it.
  void setCodePage(CodePage page) {
    raw([_esc, 0x74, page.escposNumber]);
    _codePage = page;
  }

  /// `GS V m`: cut. Feeds [feedLines] first so the cut falls below the last printed line.
  void cut({bool partial = true, int feedLines = 0}) {
    if (feedLines > 0) feed(feedLines);
    raw([_gs, 0x56, partial ? 1 : 0]);
  }

  /// `ESC p m t1 t2`: pulse the cash drawer kick-out connector (pin [pin] 0 or 1).
  void openDrawer({int pin = 0, int onTime = 25, int offTime = 250}) =>
      raw([_esc, 0x70, pin == 0 ? 0 : 1, onTime.clamp(0, 255), offTime.clamp(0, 255)]);

  /// A line of [char] across the whole paper width.
  void separator([String char = '-']) => line(List.filled(columns, char.isEmpty ? '-' : char[0]).join());

  /// Same as [separator] with `-`.
  void hr() => separator('-');

  /// Native QR code (`GS ( k`, model 2), printed with the current alignment. Sequence: model, module size, error
  /// level, store data, print. [moduleSize] is dots per module (1..16).
  void qrCode(String data, {int moduleSize = 6, QrErrorLevel errorLevel = QrErrorLevel.medium}) {
    final payload = utf8.encode(data);
    final storeLen = payload.length + 3;
    if (payload.isEmpty || storeLen > 0xFFFF) throw ArgumentError('QR data must be 1..65532 bytes');
    raw(const [_gs, 0x28, 0x6B, 0x04, 0x00, 0x31, 0x41, 0x32, 0x00]);
    raw([_gs, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x43, moduleSize.clamp(1, 16)]);
    raw([_gs, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x45, errorLevel.escposCode]);
    raw([_gs, 0x28, 0x6B, storeLen & 0xFF, storeLen >> 8, 0x31, 0x50, 0x30, ...payload]);
    raw(const [_gs, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x51, 0x30]);
  }

  /// A 1-D barcode with the human readable text below it.
  void barcode(String data, {BarcodeType type = BarcodeType.code128, int height = 60, int width = 2}) {
    final body = type == BarcodeType.code128 ? ascii.encode('{B$data') : ascii.encode(data);
    raw([_gs, 0x68, height.clamp(1, 255)]);
    raw([_gs, 0x77, width.clamp(2, 6)]);
    raw(const [_gs, 0x48, 2]);
    raw([_gs, 0x6B, type.code, body.length, ...body]);
  }

  /// Prints [bitmap] with `GS v 0` in bands of at most [bandRows] rows (255 max).
  void rasterImage(RasterBitmap bitmap, {int bandRows = 255}) {
    for (final chunk in rasterChunks(bitmap, bandRows: bandRows)) {
      raw(chunk);
    }
  }

  /// The `GS v 0 m xL xH yL yH data` commands for [bitmap], one per band of at most [bandRows] rows. A transport
  /// can write them one by one with a pause in between.
  static List<Uint8List> rasterChunks(RasterBitmap bitmap, {int bandRows = 255}) {
    final rows = bandRows.clamp(1, 255);
    final bpr = bitmap.bytesPerRow;
    final chunks = <Uint8List>[];
    for (var y = 0; y < bitmap.height; y += rows) {
      final h = bitmap.height - y < rows ? bitmap.height - y : rows;
      final chunk = BytesBuilder(copy: false)
        ..add([_gs, 0x76, 0x30, 0x00, bpr & 0xFF, bpr >> 8, h & 0xFF, h >> 8])
        ..add(bitmap.data.sublist(y * bpr, (y + h) * bpr));
      chunks.add(chunk.toBytes());
    }
    return chunks;
  }
}
