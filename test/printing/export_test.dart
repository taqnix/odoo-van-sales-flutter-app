import 'dart:convert';
import 'dart:io' show ZLibCodec;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:taqnix_van_sales_app/features/printing/domain/receipt_samples.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/paper_width.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/raster_bitmap.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/raster_encoder.dart';
import 'package:taqnix_van_sales_app/features/printing/export/receipt_export.dart';
import 'package:taqnix_van_sales_app/features/printing/layout/receipt_raster_renderer.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  RasterBitmap tiny() {
    final rows = ['#.........', '.........#', '##########'];
    final lum = Uint8List.fromList([for (final r in rows) for (final c in r.split('')) c == '#' ? 0 : 255]);
    return RasterEncoder.fromLuminance(lum, 10, 3, mode: DitherMode.threshold);
  }

  group('PNG', () {
    test('pngFromBitmap decodes to the same pixels (black on white) with a margin', () {
      final bytes = ReceiptExport.pngFromBitmap(tiny(), margin: 2);
      expect(bytes.sublist(0, 8), [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]);
      final image = img.decodePng(bytes)!;
      expect(image.width, 14);
      expect(image.height, 7);
      bool black(int x, int y) => image.getPixel(x, y).r == 0;
      expect(black(2, 2), isTrue);
      expect(black(3, 2), isFalse);
      expect(black(11, 3), isTrue);
      expect(black(0, 0), isFalse);
      expect(black(13, 6), isFalse);
      for (var x = 2; x < 12; x++) {
        expect(black(x, 4), isTrue);
      }
      expect(black(1, 4), isFalse);
      expect(black(12, 4), isFalse);
    });

    for (final paper in PaperWidth.values) {
      test('${paper.mm} mm receipt png is a valid image of the right size', () async {
        final bm = await const ReceiptRasterRenderer().render(ReceiptSamples.saleEnglish(), paper);
        final png = await ReceiptExport.png(ReceiptSamples.saleEnglish(), paper);
        final image = img.decodePng(png)!;
        expect(image.width, paper.dots + 32);
        expect(image.height, bm.height + 32);
        var dark = 0;
        for (final p in image) {
          if (p.r == 0) dark++;
        }
        expect(dark, bm.blackCount);
        expect(image.getPixel(0, 0).r, 1);
      });
    }
  });

  group('PDF', () {
    Map<String, dynamic> inspect(Uint8List pdf) {
      final text = latin1.decode(pdf);
      expect(text.startsWith('%PDF-1.'), isTrue);
      expect(text.trimRight().endsWith('%%EOF'), isTrue);
      final startxref = int.parse(RegExp(r'startxref\n(\d+)\n%%EOF').firstMatch(text)!.group(1)!);
      expect(text.substring(startxref, startxref + 4), 'xref');
      final lines = text.substring(startxref).split('\n');
      final header = lines[1].split(' ');
      expect(header[0], '0');
      final count = int.parse(header[1]);
      expect(lines[2], '0000000000 65535 f ');
      final offsets = <int>[];
      for (var i = 1; i < count; i++) {
        final entry = lines[2 + i];
        expect(entry.length, 19, reason: 'xref entries are 20 bytes with the newline');
        expect(entry.endsWith(' 00000 n '), isTrue);
        offsets.add(int.parse(entry.substring(0, 10)));
      }
      for (var i = 0; i < offsets.length; i++) {
        expect(text.substring(offsets[i], offsets[i] + '${i + 1} 0 obj'.length), '${i + 1} 0 obj', reason: 'object ${i + 1} offset');
      }
      expect(text, contains('/Size $count'));
      return {'text': text, 'offsets': offsets};
    }

    test('pdfFromBitmap structure, xref offsets and image data', () {
      final pdf = ReceiptExport.pdfFromBitmap(tiny(), PaperWidth.mm58);
      final info = inspect(pdf);
      final text = info['text'] as String;
      expect(text, contains('/Width 10 /Height 3 /ColorSpace /DeviceGray /BitsPerComponent 1 /Filter /FlateDecode'));
      expect(text, contains('/MediaBox [0 0 164.41 49.32]'));
      // Decode the image stream: inverted bits, 2 bytes per row.
      final imageObj = (info['offsets'] as List<int>)[4];
      final streamAt = text.indexOf('stream\n', imageObj) + 7;
      final len = int.parse(RegExp(r'/Length (\d+)').firstMatch(text.substring(imageObj))!.group(1)!);
      final raw = ZLibCodec().decode(pdf.sublist(streamAt, streamAt + len));
      expect(raw, [0x7F, 0xFF, 0xFF, 0xBF, 0x00, 0x3F]);
      // Declared stream lengths match the bytes up to endstream.
      expect(text.substring(streamAt + len, streamAt + len + 10), '\nendstream');
    });

    for (final paper in PaperWidth.values) {
      test('${paper.mm} mm receipt pdf is valid and as wide as the roll', () async {
        final pdf = await ReceiptExport.pdf(ReceiptSamples.saleEnglish(), paper);
        final text = inspect(pdf)['text'] as String;
        final box = RegExp(r'/MediaBox \[0 0 ([\d.]+) ([\d.]+)\]').firstMatch(text)!;
        expect(double.parse(box.group(1)!), closeTo(paper.mm * 72 / 25.4, 0.01));
        final width = int.parse(RegExp(r'/Width (\d+) /Height (\d+)').firstMatch(text)!.group(1)!);
        final height = int.parse(RegExp(r'/Width (\d+) /Height (\d+)').firstMatch(text)!.group(2)!);
        expect(width, paper.dots);
        expect(double.parse(box.group(2)!), closeTo(height * double.parse(box.group(1)!) / width, 0.02));
        expect(RegExp('%%EOF').allMatches(text).length, 1);
      });
    }
  });
}
