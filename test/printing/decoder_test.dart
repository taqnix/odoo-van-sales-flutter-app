import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/printing/decoder/decoded_receipt.dart';
import 'package:taqnix_van_sales_app/features/printing/decoder/escpos_decoder.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/code_page.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/escpos.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/paper_width.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/qr_matrix.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/raster_bitmap.dart';

void main() {
  for (final paper in PaperWidth.values) {
    group('decoder ${paper.mm} mm', () {
      test('text styles, alignment, size, feed, cut and drawer', () {
        final p = EscPos(paper)
          ..init()
          ..setCodePage(CodePage.cp858)
          ..align(PrintAlign.center)
          ..bold(true)
          ..size(2, 2)
          ..line('BIG')
          ..normalSize()
          ..bold(false)
          ..align(PrintAlign.right)
          ..underline()
          ..line('résumé €')
          ..underline(0)
          ..align(PrintAlign.left)
          ..newline()
          ..text('no feed at end')
          ..feed(3)
          ..openDrawer()
          ..cut();
        final r = EscPosDecoder.decode(p.bytes, paper);
        expect(r.paper, paper);
        final lines = r.textLines;
        expect(lines[0].text, 'BIG');
        expect(lines[0].align, PrintAlign.center);
        expect(lines[0].bold, isTrue);
        expect([lines[0].widthMul, lines[0].heightMul], [2, 2]);
        expect(lines[0].columns, 6);
        expect(lines[1].text, 'résumé €');
        expect(lines[1].align, PrintAlign.right);
        expect(lines[1].underline, isTrue);
        expect(lines[1].bold, isFalse);
        expect(lines[2].text, '');
        expect(lines[3].text, 'no feed at end');
        expect(r.blocks.whereType<DecodedFeed>().single.lines, 3);
        expect(r.drawerPulses, 1);
        expect(r.cutCount, 1);
        expect((r.blocks.last as DecodedCut).partial, isTrue);
        expect(r.plainText, contains('BIG'));
      });

      test('full cut and function B cut', () {
        final a = EscPosDecoder.decode(Uint8List.fromList([0x1D, 0x56, 0, 0x41]), paper);
        expect((a.blocks.first as DecodedCut).partial, isFalse);
        expect(a.textLines.single.text, 'A');
        final b = EscPosDecoder.decode(Uint8List.fromList([0x1D, 0x56, 66, 5, 0x42]), paper);
        expect((b.blocks.first as DecodedCut).partial, isTrue);
        expect(b.textLines.single.text, 'B');
      });

      test('QR: model, size, level, store and print', () {
        final p = EscPos(paper)
          ..align(PrintAlign.center)
          ..qrCode('VS1|1001|R-1|10.00|2026-10-26T09:30:00Z', moduleSize: 5, errorLevel: QrErrorLevel.high);
        final r = EscPosDecoder.decode(p.bytes, paper);
        final qr = r.qrCodes.single;
        expect(qr.data, 'VS1|1001|R-1|10.00|2026-10-26T09:30:00Z');
        expect(qr.moduleSize, 5);
        expect(qr.level, QrErrorLevel.high);
        expect(qr.align, PrintAlign.center);
        expect(qr.matrix.size, greaterThanOrEqualTo(21));
        expect(qr.dots, qr.matrix.size * 5);
        expect(qr.matrix.isDark(0, 0), isTrue, reason: 'finder pattern corner');
        expect(qr.matrix.isDark(0, 7), isFalse, reason: 'finder separator');
      });

      test('raster bands merge into one bitmap, text after it stays separate', () {
        final bm = RasterBitmap(paper.dots, 300, Uint8List((paper.dots ~/ 8) * 300)..fillRange(0, 10, 0xFF));
        final p = EscPos(paper)
          ..rasterImage(bm, bandRows: 100)
          ..line('after');
        final r = EscPosDecoder.decode(p.bytes, paper);
        expect(r.bitmaps.length, 1);
        expect(r.bitmaps.single.bitmap.width, paper.dots);
        expect(r.bitmaps.single.bitmap.height, 300);
        expect(r.bitmaps.single.bitmap.data, bm.data);
        expect(r.textLines.single.text, 'after');
        expect(r.blocks.first, isA<DecodedBitmap>());
      });

      test('barcode and unknown commands are tolerated', () {
        final p = EscPos(paper)
          ..raw([0x1B, 0x21, 0x08]) // unknown ESC command
          ..raw([0x1D, 0x7A, 0x01]) // unknown GS command
          ..barcode('12AB')
          ..line('ok');
        final r = EscPosDecoder.decode(p.bytes, paper);
        expect(r.blocks.whereType<DecodedBarcode>().single.data, '12AB');
        expect(r.plainText, contains('ok'));
      });

      test('truncated streams do not throw', () {
        for (final bytes in [
          [0x1B],
          [0x1D],
          [0x1D, 0x76, 0x30, 0, 5, 0, 5, 0, 1, 2],
          [0x1D, 0x28, 0x6B, 9, 0, 0x31],
        ]) {
          expect(() => EscPosDecoder.decode(Uint8List.fromList(bytes), paper), returnsNormally);
        }
      });
    });
  }
}
