import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/code_page.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/escpos.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/paper_width.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/qr_matrix.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/raster_bitmap.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/raster_encoder.dart';

void main() {
  test('PaperWidth dots, columns, mm and fromMm', () {
    expect(PaperWidth.mm58.dots, 384);
    expect(PaperWidth.mm58.columns, 32);
    expect(PaperWidth.mm58.mm, 58);
    expect(PaperWidth.mm80.dots, 576);
    expect(PaperWidth.mm80.columns, 48);
    expect(PaperWidth.mm80.mm, 80);
    expect(PaperWidth.fromMm(58), PaperWidth.mm58);
    expect(PaperWidth.fromMm(57), PaperWidth.mm58);
    expect(PaperWidth.fromMm(80), PaperWidth.mm80);
    expect(PaperWidth.fromMm(76), PaperWidth.mm80);
    expect(PaperWidth.mm58.points, closeTo(164.4, 0.1));
    expect(PaperWidth.mm80.points, closeTo(226.8, 0.1));
  });

  for (final paper in PaperWidth.values) {
    group('EscPos ${paper.mm} mm', () {
      EscPos make() => EscPos(paper);

      test('init, alignment, bold, underline', () {
        final p = make()
          ..init()
          ..align(PrintAlign.left)
          ..align(PrintAlign.center)
          ..align(PrintAlign.right)
          ..bold(true)
          ..bold(false)
          ..underline(2)
          ..underline(0);
        expect(p.bytes, [
          0x1B, 0x40, //
          0x1B, 0x61, 0, 0x1B, 0x61, 1, 0x1B, 0x61, 2,
          0x1B, 0x45, 1, 0x1B, 0x45, 0,
          0x1B, 0x2D, 2, 0x1B, 0x2D, 0,
        ]);
      });

      test('GS ! sizes', () {
        final p = make()
          ..size(1, 1)
          ..size(2, 2)
          ..size(1, 2)
          ..size(3, 4)
          ..size(8, 8)
          ..doubleHeight()
          ..doubleSize()
          ..normalSize();
        expect(p.bytes, [
          0x1D, 0x21, 0x00, 0x1D, 0x21, 0x11, 0x1D, 0x21, 0x01, 0x1D, 0x21, 0x23, 0x1D, 0x21, 0x77, //
          0x1D, 0x21, 0x01, 0x1D, 0x21, 0x11, 0x1D, 0x21, 0x00,
        ]);
      });

      test('feed, newline, line spacing', () {
        final p = make()
          ..feed(3)
          ..newline()
          ..lineSpacing(40)
          ..lineSpacing();
        expect(p.bytes, [0x1B, 0x64, 3, 0x0A, 0x1B, 0x33, 40, 0x1B, 0x32]);
      });

      test('cut and drawer', () {
        final p = make()
          ..cut(partial: false)
          ..cut()
          ..cut(feedLines: 4)
          ..openDrawer();
        expect(p.bytes, [0x1D, 0x56, 0, 0x1D, 0x56, 1, 0x1B, 0x64, 4, 0x1D, 0x56, 1, 0x1B, 0x70, 0, 25, 250]);
      });

      test('code page selection tracks the encoding', () {
        final p = make();
        expect(p.codePage, CodePage.cp437);
        p.setCodePage(CodePage.cp858);
        p.text('é€');
        p.setCodePage(CodePage.wpc1252);
        p.text('é€');
        p.setCodePage(CodePage.cp437);
        p.text('é');
        expect(p.bytes, [0x1B, 0x74, 19, 0x82, 0xD5, 0x1B, 0x74, 16, 0xE9, 0x80, 0x1B, 0x74, 0, 0x82]);
        p.init();
        expect(p.codePage, CodePage.cp437);
      });

      test('text, line and separator widths', () {
        final p = make()
          ..line('Hi')
          ..separator('=')
          ..hr();
        final expected = <int>[0x48, 0x69, 0x0A, ...List.filled(paper.columns, 0x3D), 0x0A, ...List.filled(paper.columns, 0x2D), 0x0A];
        expect(p.bytes, expected);
      });

      test('native QR sequence with store length', () {
        final p = make()..qrCode('ABC');
        expect(p.bytes, [
          0x1D, 0x28, 0x6B, 0x04, 0x00, 0x31, 0x41, 0x32, 0x00, // model 2
          0x1D, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x43, 6, // module size
          0x1D, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x45, 49, // error level M
          0x1D, 0x28, 0x6B, 0x06, 0x00, 0x31, 0x50, 0x30, 0x41, 0x42, 0x43, // store: 3 data + 3
          0x1D, 0x28, 0x6B, 0x03, 0x00, 0x31, 0x51, 0x30, // print
        ]);
      });

      test('QR store length uses pL pH for long data and utf-8', () {
        final data = 'x' * 300;
        final p = make()..qrCode(data, moduleSize: 4, errorLevel: QrErrorLevel.high);
        final b = p.bytes;
        // 300 bytes + 3 = 303 = 0x012F.
        final idx = _find(b, [0x1D, 0x28, 0x6B, 0x2F, 0x01, 0x31, 0x50, 0x30]);
        expect(idx, greaterThan(0));
        expect(b.sublist(idx + 8, idx + 308), List.filled(300, 0x78));
        expect(_find(b, [0x31, 0x43, 4]), greaterThan(0));
        expect(_find(b, [0x31, 0x45, 51]), greaterThan(0));
        final arabic = make()..qrCode('ا');
        expect(_find(arabic.bytes, [0x1D, 0x28, 0x6B, 0x05, 0x00, 0x31, 0x50, 0x30, 0xD8, 0xA7]), greaterThan(0));
        expect(() => make().qrCode(''), throwsArgumentError);
      });

      test('GS v 0 of a known 8x2 bitmap', () {
        // Row 0: x = 0 and x = 7 black; row 1: all black except x = 0.
        final lum = Uint8List.fromList([
          0, 255, 255, 255, 255, 255, 255, 0, //
          255, 0, 0, 0, 0, 0, 0, 0,
        ]);
        final bm = RasterEncoder.fromLuminance(lum, 8, 2, mode: DitherMode.threshold);
        expect(bm.data, [0x81, 0x7F]);
        final p = make()..rasterImage(bm);
        expect(p.bytes, [0x1D, 0x76, 0x30, 0x00, 0x01, 0x00, 0x02, 0x00, 0x81, 0x7F]);
      });

      test('GS v 0 of a known 10x3 bitmap pads rows to whole bytes', () {
        final rows = ['#.........', '.........#', '##########'];
        final lum = Uint8List.fromList([for (final r in rows) for (final c in r.split('')) c == '#' ? 0 : 255]);
        final bm = RasterEncoder.fromLuminance(lum, 10, 3, mode: DitherMode.threshold);
        expect(bm.bytesPerRow, 2);
        expect(bm.data, [0x80, 0x00, 0x00, 0x40, 0xFF, 0xC0]);
        expect(bm.toAscii(), rows.join('\n'));
        final p = make()..rasterImage(bm);
        expect(p.bytes, [0x1D, 0x76, 0x30, 0x00, 0x02, 0x00, 0x03, 0x00, 0x80, 0x00, 0x00, 0x40, 0xFF, 0xC0]);
      });

      test('tall bitmaps are split in bands of at most 255 rows', () {
        final bm = RasterBitmap.blank(paper.dots, 600);
        final chunks = EscPos.rasterChunks(bm);
        expect(chunks.length, 3);
        final bpr = paper.dots ~/ 8;
        expect(chunks[0].sublist(0, 8), [0x1D, 0x76, 0x30, 0, bpr & 0xFF, bpr >> 8, 255, 0]);
        expect(chunks[1][6], 255);
        expect(chunks[2][6], 90);
        expect(chunks[0].length, 8 + 255 * bpr);
        expect(chunks[2].length, 8 + 90 * bpr);
        final all = make()..rasterImage(bm);
        expect(all.length, chunks.fold<int>(0, (a, c) => a + c.length));
        expect(EscPos.rasterChunks(bm, bandRows: 100).length, 6);
      });

      test('barcode', () {
        final p = make()..barcode('12AB');
        expect(p.bytes, [0x1D, 0x68, 60, 0x1D, 0x77, 2, 0x1D, 0x48, 2, 0x1D, 0x6B, 73, 6, 0x7B, 0x42, 0x31, 0x32, 0x41, 0x42]);
      });
    });
  }

  group('RasterEncoder', () {
    test('alpha is white paper', () {
      final rgba = Uint8List.fromList([
        0, 0, 0, 255, // opaque black
        0, 0, 0, 0, // transparent black -> white
        255, 255, 255, 255, // white
        0, 0, 0, 40, // faint black -> light gray -> white at threshold 128
      ]);
      final bm = RasterEncoder.fromRgba(rgba, 4, 1, mode: DitherMode.threshold);
      expect(bm.data, [0x80]);
    });

    test('threshold respects the cut-off', () {
      final lum = Uint8List.fromList([10, 100, 127, 128, 200]);
      expect(RasterEncoder.fromLuminance(lum, 5, 1, mode: DitherMode.threshold).data, [0xE0]);
      expect(RasterEncoder.fromLuminance(lum, 5, 1, mode: DitherMode.threshold, threshold: 150).data, [0xF0]);
    });

    test('white, black and mid gray with every mode', () {
      for (final mode in DitherMode.values) {
        final white = RasterEncoder.fromLuminance(Uint8List.fromList(List.filled(256, 255)), 16, 16, mode: mode);
        final black = RasterEncoder.fromLuminance(Uint8List.fromList(List.filled(256, 0)), 16, 16, mode: mode);
        final gray = RasterEncoder.fromLuminance(Uint8List.fromList(List.filled(256, 128)), 16, 16, mode: mode);
        expect(white.isBlank, isTrue, reason: '$mode white');
        expect(black.blackCount, 256, reason: '$mode black');
        if (mode != DitherMode.threshold) {
          expect(gray.blackCount, inInclusiveRange(96, 160), reason: '$mode gray');
        }
      }
    });

    test('ordered dither is a stable 4x4 pattern', () {
      final bm = RasterEncoder.fromLuminance(Uint8List.fromList(List.filled(64, 128)), 8, 8, mode: DitherMode.ordered);
      expect(bm.rows(0, 4).data, bm.rows(4, 8).data);
      expect(bm.blackCount, 32);
    });

    test('rejects a buffer of the wrong size', () {
      expect(() => RasterEncoder.fromLuminance(Uint8List(3), 2, 2), throwsArgumentError);
    });

    test('RasterBitmap helpers', () {
      final a = RasterBitmap.blank(10, 2);
      final b = RasterEncoder.fromLuminance(Uint8List.fromList(List.filled(20, 0)), 10, 2, mode: DitherMode.threshold);
      final s = RasterBitmap.vstack([a, b]);
      expect(s.height, 4);
      expect(s.blackCount, 20);
      expect(s.rows(2, 4).blackCount, 20);
      final m = b.withMargin(3);
      expect(m.width, 16);
      expect(m.height, 8);
      expect(m.blackCount, 20);
      expect(m.isBlack(3, 3), isTrue);
      expect(m.isBlack(2, 3), isFalse);
      expect(() => RasterBitmap.vstack([a, RasterBitmap.blank(8, 1)]), throwsArgumentError);
    });
  });

  group('CodePage', () {
    test('every upper position of the three pages round-trips', () {
      for (final page in CodePage.values) {
        for (var byte = 0x80; byte <= 0xFF; byte++) {
          final ch = page.charFor(byte);
          if (ch == null) {
            expect(page, CodePage.wpc1252, reason: '0x${byte.toRadixString(16)} undefined only in 1252');
            continue;
          }
          expect(page.byteFor(ch.runes.first), byte, reason: '${page.label} 0x${byte.toRadixString(16)}');
        }
      }
    });

    test('known characters', () {
      expect(CodePage.cp437.encode('üé'), [0x81, 0x82]);
      expect(CodePage.cp858.encode('éñ€'), [0x82, 0xA4, 0xD5]);
      expect(CodePage.wpc1252.encode('éü€'), [0xE9, 0xFC, 0x80]);
      expect(CodePage.cp437.escposNumber, 0);
      expect(CodePage.cp858.escposNumber, 19);
      expect(CodePage.wpc1252.escposNumber, 16);
    });

    test('fallbacks: folding to ASCII and question marks', () {
      expect(CodePage.cp437.sanitize('€5'), 'EUR5');
      expect(CodePage.cp858.sanitize('‘x’ – “q”'), "'x' - \"q\"");
      expect(CodePage.cp437.sanitize('łódź'), 'lódz');
      expect(CodePage.cp858.sanitize('مرحبا'), '?');
      expect(CodePage.cp858.sanitize('A مر B'), 'A ? B');
      expect(CodePage.cp858.encode('م'), [0x3F]);
      expect(CodePage.cp858.encode('\u{1F600}'), [0x3F]);
      expect(CodePage.cp858.canEncode('abc é'), isTrue);
      expect(CodePage.cp858.canEncode('م'), isFalse);
      expect(CodePage.cp858.encode('a\nb\tc'), [0x61, 0x0A, 0x62, 0x20, 0x63]);
    });
  });
}

int _find(List<int> haystack, List<int> needle) {
  for (var i = 0; i <= haystack.length - needle.length; i++) {
    var ok = true;
    for (var j = 0; j < needle.length; j++) {
      if (haystack[i + j] != needle[j]) {
        ok = false;
        break;
      }
    }
    if (ok) return i;
  }
  return -1;
}
