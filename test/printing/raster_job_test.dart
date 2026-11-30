import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/printing/decoder/decoded_receipt.dart';
import 'package:taqnix_van_sales_app/features/printing/decoder/escpos_decoder.dart';
import 'package:taqnix_van_sales_app/features/printing/domain/receipt_data.dart';
import 'package:taqnix_van_sales_app/features/printing/domain/receipt_samples.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/paper_width.dart';
import 'package:taqnix_van_sales_app/features/printing/layout/print_mode.dart';
import 'package:taqnix_van_sales_app/features/printing/layout/receipt_job_builder.dart';
import 'package:taqnix_van_sales_app/features/printing/layout/receipt_raster_renderer.dart';

ReceiptData _withCopies(ReceiptData d, int copies, {bool reprint = false}) => d.copyWith(copies: copies, isReprint: reprint);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const renderer = ReceiptRasterRenderer();

  for (final paper in PaperWidth.values) {
    group('raster ${paper.mm} mm', () {
      test('renders exactly paper.dots wide, tall and not blank', () async {
        final bm = await renderer.render(ReceiptSamples.saleEnglish(), paper);
        expect(bm.width, paper.dots);
        expect(bm.height, greaterThan(300));
        expect(bm.blackCount, greaterThan(500));
        expect(bm.isBlank, isFalse);
        // Ink only inside the margins: the very first and last row are white.
        expect(bm.rows(0, 1).isBlank, isTrue);
        expect(bm.rows(bm.height - 1, bm.height).isBlank, isTrue);
      });

      test('right-to-left differs from left-to-right', () async {
        final data = ReceiptSamples.saleEnglish();
        final ltr = await renderer.render(data, paper);
        final rtl = await renderer.render(data.copyWith(languageCode: 'ar'), paper);
        expect(rtl.width, ltr.width);
        expect(rtl.data, isNot(ltr.data));
        // Mirrored table: the line totals sit on the opposite side, so the ink balance moves.
        int inkLeftHalf(dynamic bm) {
          var n = 0;
          for (var y = 0; y < bm.height; y++) {
            for (var x = 0; x < paper.dots ~/ 2; x++) {
              if (bm.isBlack(x, y) as bool) n++;
            }
          }
          return n;
        }

        expect(inkLeftHalf(rtl), isNot(inkLeftHalf(ltr)));
      });

      test('Arabic sample renders with its own labels', () async {
        final ar = await renderer.render(ReceiptSamples.saleArabic(), paper);
        final en = await renderer.render(ReceiptSamples.saleEnglish(), paper);
        expect(ar.width, paper.dots);
        expect(ar.isBlank, isFalse);
        expect(ar.data, isNot(en.data));
      });

      test('every document kind renders', () async {
        for (final d in [
          ReceiptSamples.saleCashDigital(),
          ReceiptSamples.returnNote(),
          ReceiptSamples.paymentReceipt(),
          ReceiptSamples.booking(),
          ReceiptSamples.testPage(),
        ]) {
          final bm = await renderer.render(d, paper);
          expect(bm.width, paper.dots);
          expect(bm.height, greaterThan(100));
          expect(bm.isBlank, isFalse);
        }
      });

      test('the logo adds ink and a dithered band; a corrupt logo is ignored', () async {
        final plain = await renderer.render(ReceiptSamples.saleEnglish(), paper);
        final logo = await renderer.render(ReceiptSamples.saleEnglish(withLogo: true), paper);
        expect(logo.width, paper.dots);
        expect(logo.height, greaterThan(plain.height + 40));
        expect(logo.blackCount, greaterThan(plain.blackCount));
        final base = ReceiptSamples.saleEnglish();
        final broken = ReceiptData(
          number: base.number,
          dateTime: base.dateTime,
          companyName: base.companyName,
          logoPng: Uint8List.fromList([1, 2, 3, 4]),
          total: 1,
        );
        final bm = await renderer.render(broken, paper);
        expect(bm.isBlank, isFalse);
      });

      test('QR code adds a square block of crisp modules', () async {
        final base = ReceiptSamples.saleEnglish();
        final without = ReceiptData(
          number: base.number,
          dateTime: base.dateTime,
          companyName: base.companyName,
          lines: base.lines,
          total: base.total,
        );
        final withQr = ReceiptData(
          number: base.number,
          dateTime: base.dateTime,
          companyName: base.companyName,
          lines: base.lines,
          total: base.total,
          qrPayload: base.qrPayload,
        );
        final a = await renderer.render(without, paper);
        final b = await renderer.render(withQr, paper);
        expect(b.height, greaterThan(a.height + 100));
        expect(b.blackCount, greaterThan(a.blackCount + 1000));
      });

      test('a very tall receipt (sliced rendering) keeps all content', () async {
        final base = ReceiptSamples.saleEnglish();
        final lines = [for (var i = 0; i < 80; i++) base.lines[i % base.lines.length]];
        final big = ReceiptData(
          number: base.number,
          dateTime: base.dateTime,
          companyName: base.companyName,
          lines: lines,
          total: 1,
          footerLines: const ['LAST LINE'],
        );
        final bm = await renderer.render(big, paper);
        expect(bm.height, greaterThan(4096));
        // Content exists in every slice of 2048 rows.
        for (var y = 0; y + 200 < bm.height; y += 2048) {
          expect(bm.rows(y, y + 200).isBlank, isFalse, reason: 'rows from $y');
        }
        expect(bm.rows(bm.height - 120, bm.height).isBlank, isFalse);
      });

      test('copy marker changes the page', () async {
        final a = await renderer.render(ReceiptSamples.saleEnglish(), paper);
        final b = await renderer.render(ReceiptSamples.saleEnglish(), paper, copyIndex: 1);
        expect(b.data, isNot(a.data));
      });

      test('job builder raster: init, bitmap, feed, cut per copy; decoder round trip', () async {
        final data = _withCopies(ReceiptSamples.saleEnglish(), 2);
        final bytes = await ReceiptJobBuilder.build(data, mode: PrintMode.raster, paper: paper);
        expect(bytes.sublist(0, 5), [0x1B, 0x40, 0x1B, 0x74, 19]);
        final r = EscPosDecoder.decode(bytes, paper);
        expect(r.bitmaps.length, 2);
        expect(r.cutCount, 2);
        expect(r.drawerPulses, 0);
        expect(r.bitmaps.first.bitmap.width, paper.dots);
        expect(r.bitmaps.first.bitmap.data, (await renderer.render(data, paper)).data, reason: 'decoded bitmap equals the rendered one');
        expect(r.bitmaps.last.bitmap.data, (await renderer.render(data, paper, copyIndex: 1)).data);
        // feed before every cut
        expect(r.blocks.whereType<DecodedFeed>().length, 2);
        expect(r.blocks.last, isA<DecodedCut>());
        expect(r.textLines.where((l) => l.text.isNotEmpty), isEmpty);
      });

      test('job builder chunks: at most one band each and equal to the whole job', () async {
        final data = ReceiptSamples.saleEnglish();
        final chunks = await ReceiptJobBuilder.buildChunks(data, mode: PrintMode.raster, paper: paper, bandRows: 100);
        final bpr = paper.dots ~/ 8;
        for (final c in chunks) {
          expect(c.length, lessThanOrEqualTo(8 + 100 * bpr));
        }
        expect(chunks.length, greaterThan(3));
        final whole = await ReceiptJobBuilder.build(data, mode: PrintMode.raster, paper: paper, bandRows: 100);
        expect(Uint8List.fromList([for (final c in chunks) ...c]), whole);
        final bands = chunks.where((c) => c.length > 8 && c[0] == 0x1D && c[1] == 0x76).toList();
        expect(bands.length, greaterThan(1));
        expect(bands.every((c) => c[6] <= 100), isTrue);
      });

      test('job builder text: copies, cut per copy, drawer pulse, marker on the second copy', () async {
        final data = _withCopies(ReceiptSamples.saleEnglish(), 3, reprint: true);
        final bytes = await ReceiptJobBuilder.build(data, mode: PrintMode.text, paper: paper, openDrawer: true);
        expect(bytes.sublist(0, 10), [0x1B, 0x40, 0x1B, 0x74, 19, 0x1B, 0x70, 0, 25, 250]);
        final r = EscPosDecoder.decode(bytes, paper);
        expect(r.cutCount, 3);
        expect(r.drawerPulses, 1);
        expect(r.maxLineColumns, lessThanOrEqualTo(paper.columns));
        expect(RegExp('Al Noor Trading LLC').allMatches(r.plainText).length, 3);
        expect(RegExp('COPY').allMatches(r.plainText).length, 2);
        expect(RegExp('REPRINT').allMatches(r.plainText).length, 3);
        expect(r.qrCodes.length, 3);
        final chunks = await ReceiptJobBuilder.buildChunks(data, mode: PrintMode.text, paper: paper, openDrawer: true);
        expect(chunks.length, 1);
        expect(chunks.single, bytes);
        final single = await ReceiptJobBuilder.build(ReceiptSamples.saleEnglish(), mode: PrintMode.text, paper: paper);
        expect(EscPosDecoder.decode(single, paper).cutCount, 1);
        expect(EscPosDecoder.decode(single, paper).drawerPulses, 0);
      });

      test('drawer pulse in raster mode comes before the image', () async {
        final bytes = await ReceiptJobBuilder.build(ReceiptSamples.testPage(), mode: PrintMode.raster, paper: paper, openDrawer: true);
        final r = EscPosDecoder.decode(bytes, paper);
        expect(r.blocks.first, isA<DecodedDrawerPulse>());
        expect(r.bitmaps, hasLength(1));
      });
    });
  }
}
