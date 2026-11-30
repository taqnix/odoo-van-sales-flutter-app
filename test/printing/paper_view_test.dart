import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/printing/decoder/decoded_receipt.dart';
import 'package:taqnix_van_sales_app/features/printing/decoder/escpos_decoder.dart';
import 'package:taqnix_van_sales_app/features/printing/domain/receipt_samples.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/paper_width.dart';
import 'package:taqnix_van_sales_app/features/printing/layout/print_mode.dart';
import 'package:taqnix_van_sales_app/features/printing/layout/receipt_job_builder.dart';
import 'package:taqnix_van_sales_app/features/printing/widgets/receipt_paper_view.dart';

Widget _host(Widget child) => MaterialApp(
      home: Scaffold(body: SingleChildScrollView(child: child)),
    );

void main() {
  Future<DecodedReceipt> decode(WidgetTester tester, PaperWidth paper, PrintMode mode) async {
    final bytes = await tester.runAsync(() => ReceiptJobBuilder.build(ReceiptSamples.saleEnglish(), mode: mode, paper: paper));
    return EscPosDecoder.decode(bytes!, paper);
  }

  testWidgets('58 mm paper is drawn proportionally narrower than 80 mm', (tester) async {
    tester.view.physicalSize = const Size(1000, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final r58 = await decode(tester, PaperWidth.mm58, PrintMode.text);
    final r80 = await decode(tester, PaperWidth.mm80, PrintMode.text);

    await tester.pumpWidget(_host(ReceiptPaperView(r58, PaperWidth.mm58)));
    await tester.pump();
    final w58 = tester.getSize(find.byType(PhysicalShape)).width;
    await tester.pumpWidget(_host(ReceiptPaperView(r80, PaperWidth.mm80)));
    await tester.pump();
    final w80 = tester.getSize(find.byType(PhysicalShape)).width;

    expect(w58, lessThan(w80));
    expect(w58 / w80, closeTo(384 / 576, 0.001));
    expect(tester.takeException(), isNull);
  });

  for (final paper in PaperWidth.values) {
    testWidgets('${paper.mm} mm text receipt shows its lines and respects an explicit width', (tester) async {
      tester.view.physicalSize = const Size(1000, 6000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final receipt = await decode(tester, paper, PrintMode.text);
      await tester.pumpWidget(_host(ReceiptPaperView(receipt, paper, width: 300)));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 500)));
      await tester.pump();
      expect(tester.getSize(find.byType(PhysicalShape)).width, 300);
      expect(find.text('Al Noor Trading LLC'), findsOneWidget);
      expect(find.textContaining('TAX INVOICE'), findsOneWidget);
      expect(find.textContaining('TOTAL'), findsOneWidget);
      // The QR code is an image once decoded.
      expect(find.byType(RawImage), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('${paper.mm} mm raster receipt shows the bitmap scaled to the sheet', (tester) async {
      tester.view.physicalSize = const Size(1000, 20000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final receipt = await decode(tester, paper, PrintMode.raster);
      await tester.pumpWidget(_host(ReceiptPaperView(receipt, paper)));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pump();
      final image = find.byType(RawImage);
      expect(image, findsOneWidget);
      final raw = tester.widget<RawImage>(image);
      expect(raw.filterQuality, FilterQuality.none);
      final sheet = tester.getSize(find.byType(PhysicalShape)).width;
      expect(tester.getSize(image).width, closeTo(sheet * 0.9, 0.5));
      expect(raw.image!.width, paper.dots);
      expect(tester.takeException(), isNull);
    });
  }
}
