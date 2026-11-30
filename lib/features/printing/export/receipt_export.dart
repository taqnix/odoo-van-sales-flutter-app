import 'dart:convert';
import 'dart:io' show ZLibCodec;
import 'dart:typed_data';

import '../domain/receipt_data.dart';
import '../escpos/paper_width.dart';
import '../escpos/raster_bitmap.dart';
import '../layout/receipt_raster_renderer.dart';

/// Exports a receipt as an image or a document to share (PNG, PDF), rendered exactly like the printed raster.
class ReceiptExport {
  const ReceiptExport._();

  /// The raster receipt as a 1-bit grayscale PNG (black on white) with a white [margin] in pixels around it.
  static Future<Uint8List> png(ReceiptData data, PaperWidth paper, {int margin = 16}) async {
    final bitmap = await const ReceiptRasterRenderer().render(data, paper);
    return pngFromBitmap(bitmap, margin: margin);
  }

  /// A single page PDF as wide as the paper roll (58 / 80 mm) and as tall as the receipt, holding the raster
  /// receipt as a 1-bit image. Written by hand: no PDF library is involved.
  static Future<Uint8List> pdf(ReceiptData data, PaperWidth paper, {int margin = 0}) async {
    final bitmap = await const ReceiptRasterRenderer().render(data, paper);
    return pdfFromBitmap(bitmap, paper, margin: margin);
  }

  /// PNG encoding of [bitmap] (colour type 0, bit depth 1).
  static Uint8List pngFromBitmap(RasterBitmap bitmap, {int margin = 0}) {
    final b = bitmap.withMargin(margin);
    final bpr = b.bytesPerRow;
    // PNG scanlines: a filter byte (0 = none) then the row; in PNG gray 1 = white, so the ink bits are inverted.
    final raw = Uint8List((bpr + 1) * b.height);
    for (var y = 0; y < b.height; y++) {
      final o = y * (bpr + 1);
      raw[o] = 0;
      for (var x = 0; x < bpr; x++) {
        var v = ~b.data[y * bpr + x] & 0xFF;
        if (x == bpr - 1 && (b.width & 7) != 0) {
          // The padding bits are white: keep them set so the row ends clean.
          v |= (1 << (8 - (b.width & 7))) - 1;
        }
        raw[o + 1 + x] = v;
      }
    }
    final out = BytesBuilder(copy: false)..add(const [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]);
    final header = ByteData(13)
      ..setUint32(0, b.width)
      ..setUint32(4, b.height)
      ..setUint8(8, 1) // bit depth
      ..setUint8(9, 0) // grayscale
      ..setUint8(10, 0)
      ..setUint8(11, 0)
      ..setUint8(12, 0);
    _chunk(out, 'IHDR', header.buffer.asUint8List());
    _chunk(out, 'IDAT', Uint8List.fromList(ZLibCodec(level: 9).encode(raw)));
    _chunk(out, 'IEND', Uint8List(0));
    return out.toBytes();
  }

  /// PDF encoding of [bitmap] on a page [paper.mm] wide.
  static Uint8List pdfFromBitmap(RasterBitmap bitmap, PaperWidth paper, {int margin = 0}) {
    final b = bitmap.withMargin(margin);
    final pageW = paper.points;
    final pageH = b.height * (pageW / b.width);
    // PDF DeviceGray 1-bit: 1 = white, rows padded to bytes, so the ink bits are inverted.
    final inverted = Uint8List(b.data.length);
    for (var i = 0; i < inverted.length; i++) {
      inverted[i] = ~b.data[i] & 0xFF;
    }
    final image = Uint8List.fromList(ZLibCodec(level: 9).encode(inverted));

    String num2(double v) => v.toStringAsFixed(2);
    final content = ascii.encode('q ${num2(pageW)} 0 0 ${num2(pageH)} 0 0 cm /Im0 Do Q');

    final out = BytesBuilder(copy: false);
    final offsets = <int>[];
    void write(List<int> bytes) => out.add(bytes);
    void object(int number, List<int> body) {
      offsets.add(out.length);
      write(ascii.encode('$number 0 obj\n'));
      write(body);
      write(ascii.encode('\nendobj\n'));
    }

    List<int> stream(String dict, List<int> data) =>
        [...ascii.encode('<< $dict /Length ${data.length} >>\nstream\n'), ...data, ...ascii.encode('\nendstream')];

    write(ascii.encode('%PDF-1.4\n'));
    write(const [0x25, 0xE2, 0xE3, 0xCF, 0xD3, 0x0A]);
    object(1, ascii.encode('<< /Type /Catalog /Pages 2 0 R >>'));
    object(2, ascii.encode('<< /Type /Pages /Kids [3 0 R] /Count 1 >>'));
    object(
      3,
      ascii.encode('<< /Type /Page /Parent 2 0 R /MediaBox [0 0 ${num2(pageW)} ${num2(pageH)}] '
          '/Resources << /XObject << /Im0 5 0 R >> >> /Contents 4 0 R >>'),
    );
    object(4, stream('', content));
    object(
      5,
      stream('/Type /XObject /Subtype /Image /Width ${b.width} /Height ${b.height} /ColorSpace /DeviceGray '
          '/BitsPerComponent 1 /Filter /FlateDecode', image),
    );

    final xrefAt = out.length;
    final xref = StringBuffer('xref\n0 ${offsets.length + 1}\n0000000000 65535 f \n');
    for (final o in offsets) {
      xref.write('${o.toString().padLeft(10, '0')} 00000 n \n');
    }
    xref.write('trailer\n<< /Size ${offsets.length + 1} /Root 1 0 R >>\nstartxref\n$xrefAt\n%%EOF\n');
    write(ascii.encode(xref.toString()));
    return out.toBytes();
  }

  static void _chunk(BytesBuilder out, String type, Uint8List data) {
    final typeBytes = ascii.encode(type);
    final length = ByteData(4)..setUint32(0, data.length);
    out.add(length.buffer.asUint8List());
    out.add(typeBytes);
    out.add(data);
    final crc = ByteData(4)..setUint32(0, _crc32([...typeBytes, ...data]));
    out.add(crc.buffer.asUint8List());
  }

  static final List<int> _crcTable = List<int>.generate(256, (n) {
    var c = n;
    for (var k = 0; k < 8; k++) {
      c = (c & 1) != 0 ? 0xEDB88320 ^ (c >> 1) : c >> 1;
    }
    return c;
  });

  static int _crc32(List<int> bytes) {
    var c = 0xFFFFFFFF;
    for (final b in bytes) {
      c = _crcTable[(c ^ b) & 0xFF] ^ (c >> 8);
    }
    return c ^ 0xFFFFFFFF;
  }
}
