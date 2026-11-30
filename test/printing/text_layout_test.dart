import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/core/utils/money.dart';
import 'package:taqnix_van_sales_app/features/printing/decoder/decoded_receipt.dart';
import 'package:taqnix_van_sales_app/features/printing/decoder/escpos_decoder.dart';
import 'package:taqnix_van_sales_app/features/printing/domain/receipt_data.dart';
import 'package:taqnix_van_sales_app/features/printing/domain/receipt_samples.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/code_page.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/escpos.dart';
import 'package:taqnix_van_sales_app/features/printing/escpos/paper_width.dart';
import 'package:taqnix_van_sales_app/features/printing/layout/print_mode.dart';
import 'package:taqnix_van_sales_app/features/printing/layout/receipt_qr.dart';
import 'package:taqnix_van_sales_app/features/printing/layout/receipt_text_layout.dart';

DecodedReceipt _decode(ReceiptData d, PaperWidth paper, {int copyIndex = 0}) =>
    EscPosDecoder.decode(ReceiptTextLayout(paper).build(d, copyIndex: copyIndex), paper);

/// A receipt built to break every width assumption.
ReceiptData _hostile() {
  const huge = 987654321012.5;
  return ReceiptData(
    kind: ReceiptKind.sale,
    number: 'VAN-WITH-A-VERY-LONG-RECEIPT-NUMBER-000000123',
    invoiceName: 'INV/2026/0000000000000000000000000031',
    dateTime: DateTime(2026, 10, 26, 9, 5),
    salesman: 'Muhammad Abdul Rahman Al Mansoori Al Falasi',
    companyName: 'The International Company for Wholesale Trading of Food Beverages and General Goods LLC',
    companyStreet: 'Unit 1204, Building 7, Industrial Area Number 3, Near the Big Roundabout',
    companyCity: 'دبي، الإمارات',
    companyPhone: '+971 4 123 4567 / +971 50 123 4567 / +971 55 765 4321',
    vat: '100123456700003',
    headerLines: const ['Header line that is much longer than any thermal paper can print on one line'],
    footerLines: ['Footer ${'words ' * 30}'],
    customerName: 'بقالة الأمل للتجارة العامة Green Valley',
    customerCode: 'C-${'9' * 40}',
    customerAddress: 'Shop 3, ${'Very Long Street Name ' * 6}',
    customerVat: '1' * 40,
    lines: [
      for (var i = 0; i < 40; i++)
        ReceiptLine(
          name: i.isEven ? 'X' * 100 : 'مياه معدنية Mineral water 500ml pack $i',
          qty: 1234567.125,
          uom: 'Carton of 24 bottles',
          unitPrice: 123456.789,
          discountPct: 12.5,
          taxPct: 5,
          untaxed: huge,
          tax: huge / 20,
          total: huge * 1.05,
          note: 'a note that is also very long and has to wrap around the paper edge',
        ),
    ],
    untaxed: huge * 40,
    tax: huge * 2,
    total: huge * 42,
    payments: const [
      ReceiptPayment(label: 'Digital / UPI QR with a long mode name', amount: 1234567.5, type: 'digital', reference: 'REF-' '1234567890' '1234567890' '1234567890'),
      ReceiptPayment(
        label: 'Post-dated check',
        amount: 99999999.99,
        type: 'pdc',
        checkNo: '00451299999999999999',
        bank: 'The First National Bank of the Emirates and Gulf',
        checkDate: '2026-12-15',
      ),
      ReceiptPayment(label: 'On credit', amount: 123456789.12, type: 'credit'),
    ],
    paid: 99999999.99,
    change: 123456.75,
    allocations: const [ReceiptAllocation(invoice: 'INV/2026/00000000000000000000000000000017', amount: 99999999.5)],
    balanceAfter: 123456789012.34,
    money: const MoneyFormat(symbol: 'د.إ', symbolBefore: true, decimals: 2, code: 'AED'),
    qrPayload: 'VS1|100123456700003|V01-000123|1234.50|2026-10-26T09:30:00Z',
    isReprint: true,
    note: 'Note ' * 40,
    labels: ReceiptLabels.english,
  );
}

void main() {
  final samples = <String, ReceiptData>{
    'sale': ReceiptSamples.saleEnglish(),
    'sale synced': ReceiptSamples.saleEnglish(synced: true),
    'cash digital': ReceiptSamples.saleCashDigital(),
    'arabic': ReceiptSamples.saleArabic(),
    'return': ReceiptSamples.returnNote(),
    'payment': ReceiptSamples.paymentReceipt(),
    'booking': ReceiptSamples.booking(),
    'test page': ReceiptSamples.testPage(),
    'hostile': _hostile(),
  };

  for (final paper in PaperWidth.values) {
    group('text layout ${paper.mm} mm', () {
      samples.forEach((name, data) {
        test('$name: no line wider than ${paper.columns} columns', () {
          final r = _decode(data, paper);
          expect(r.maxLineColumns, lessThanOrEqualTo(paper.columns), reason: r.textLines.where((l) => l.columns > paper.columns).join('\n'));
          expect(r.textLines, isNotEmpty);
          expect(r.cutCount, 1);
        });
      });

      test('content order and fields of an English sale', () {
        final r = _decode(samples['sale']!, paper);
        final lines = r.textLines.map((l) => l.text).toList();
        int at(Pattern p) => lines.indexWhere((l) => l.contains(p));
        expect(lines.first, 'Al Noor Trading LLC');
        expect(r.textLines.first.bold, isTrue);
        expect(r.textLines.first.align, PrintAlign.center);
        expect(at('Dubai, UAE'), greaterThan(0));
        expect(at('TRN: 100123456700003'), greaterThan(0));
        expect(at('Wholesale food'), greaterThan(0));
        final title = at('TAX INVOICE');
        expect(title, greaterThan(0));
        expect(r.textLines[title].heightMul, 2);
        expect(at('Receipt no.'), greaterThan(title));
        expect(lines[at('Receipt no.')], endsWith('V01-000123'));
        expect(at('Invoice no.'), -1, reason: 'no invoice number before sync');
        expect(at('2026-10-26 14:05'), greaterThan(at('Receipt no.')));
        expect(at('Omar Hassan'), greaterThan(at('2026-10-26')));
        expect(at('Customer: Green Valley'), greaterThan(at('Omar Hassan')));
        expect(at('C-00417'), greaterThan(at('Customer:')));
        expect(at('TRN: 100987654300003'), greaterThan(at('C-00417')));
        // Items: name line then the qty x price line right aligned to the amount.
        final water = at('Mineral Water 500ml');
        expect(lines[water + 1], startsWith('5 Pack x 8.50  5%'));
        expect(lines[water + 1], endsWith('44.63'));
        expect(lines[water + 1].length, paper.columns);
        expect(at('Disc. 10%'), greaterThan(at('Orange Juice')));
        final rice = lines.indexWhere((l) => l.contains('Premium Basmati'));
        expect(lines[rice + 1].trim(), isNot(startsWith('4 Bag')), reason: 'long name wraps onto a second line first');
        expect(at('Untaxed'), greaterThan(rice));
        expect(at('Tax  '), greaterThan(at('Untaxed')));
        final total = r.textLines.indexWhere((l) => l.text.contains('TOTAL'));
        expect(total, greaterThan(at('Untaxed')));
        expect(r.textLines[total].widthMul, 2);
        expect(r.textLines[total].heightMul, 2);
        expect(r.textLines[total].columns, lessThanOrEqualTo(paper.columns));
        expect(lines[total], contains('AED'));
        // Payments.
        expect(at('Cash'), greaterThan(total));
        expect(at('Post-dated check'), greaterThan(at('Cash')));
        expect(at('Check no.: 004512'), greaterThan(at('Post-dated check')));
        expect(at('Bank: Emirates NBD'), greaterThan(at('Check no.')));
        expect(at('Check date: 2026-12-15'), greaterThan(at('Bank:')));
        expect(at('On credit'), greaterThan(at('Check date')));
        expect(at('Paid'), greaterThan(at('On credit')));
        expect(at('Outstanding balance'), greaterThan(at('Paid')));
        expect(lines[at('Outstanding balance')], endsWith('2,184.60'));
        // QR.
        expect(r.qrCodes.length, 1);
        expect(r.qrCodes.single.data, startsWith('VS1|100123456700003|V01-000123|'));
        expect(r.qrCodes.single.align, PrintAlign.center);
        expect(r.qrCodes.single.dots, lessThanOrEqualTo(paper.dots));
        expect(at('Scan to verify'), greaterThan(at('Outstanding balance')));
        expect(at('www.alnoor.example'), greaterThan(at('Scan to verify')));
        expect(r.blocks.last, isA<DecodedCut>());
        expect(r.bitmaps, isEmpty, reason: 'the logo is raster-only');
      });

      test('Invoice no. appears only after sync', () {
        final r = _decode(samples['sale synced']!, paper);
        final line = r.textLines.firstWhere((l) => l.text.contains('Invoice no.'));
        expect(line.text, endsWith('INV/2026/0031'));
      });

      test('showTaxColumn false omits the tax detail of the items and the breakdown', () {
        final base = ReceiptSamples.saleEnglish();
        final data = ReceiptData(
          number: base.number,
          dateTime: base.dateTime,
          companyName: base.companyName,
          lines: base.lines,
          untaxed: base.untaxed,
          tax: 0,
          total: base.untaxed,
          showTaxColumn: false,
        );
        final text = _decode(data, paper).plainText;
        expect(text, isNot(contains('5%')));
        expect(text, isNot(contains('Untaxed')));
        expect(text, contains('Disc. 10%'));
        final withTax = _decode(base, paper).plainText;
        expect(withTax, contains('5%'));
      });

      test('kinds: titles, allocations, balance toggle', () {
        expect(_decode(samples['return']!, paper).plainText, contains('CREDIT NOTE'));
        expect(_decode(samples['booking']!, paper).plainText, contains('ORDER'));
        expect(_decode(samples['booking']!, paper).plainText, isNot(contains('Paid')));
        final pay = _decode(samples['payment']!, paper).plainText;
        expect(pay, contains('PAYMENT RECEIPT'));
        expect(pay, contains('Applied to:'));
        expect(pay, contains('INV/2026/0017'));
        expect(pay, contains('Check no.: 004513'));
        expect(pay, contains('684.60'));
        final noBalance = _decode(samples['cash digital']!, paper).plainText;
        expect(noBalance, isNot(contains('Outstanding balance')));
        expect(noBalance, contains('Ref.: UPI-8842-1190'));
        expect(noBalance, contains('Change'));
        final receipt = ReceiptSamples.saleCashDigital();
        expect(_decode(receipt, paper).plainText, contains('TAX INVOICE'));
        expect(_decode(ReceiptSamples.testPage(), paper).plainText, contains('TEST PRINT'));
      });

      test('reprint and copy markers', () {
        final data = samples['hostile']!;
        final first = _decode(data, paper).plainText;
        expect(first, contains('REPRINT'));
        expect(first, isNot(contains('COPY')));
        expect(_decode(data, paper, copyIndex: 1).plainText, contains('COPY'));
      });

      test('Arabic content never exceeds the width and prints as ?', () {
        final r = _decode(samples['arabic']!, paper);
        expect(r.plainText, contains('?'));
        expect(r.maxLineColumns, lessThanOrEqualTo(paper.columns));
        // The labels are Arabic too, so only digits and punctuation survive; amounts still line up.
        expect(r.plainText, contains('1,250.75'));
        expect(r.plainText, contains('AED'), reason: 'unencodable currency symbol falls back to the code');
      });

      test('uses the requested code page and encodes accents', () {
        final data = ReceiptData(
          number: 'N1',
          dateTime: DateTime(2026, 1, 2, 3, 4),
          companyName: 'Café Crème €',
          total: 1,
        );
        final bytes = ReceiptTextLayout(paper, codePage: CodePage.wpc1252).build(data);
        expect(bytes.sublist(0, 2), [0x1B, 0x40]);
        expect(bytes.sublist(2, 5), [0x1B, 0x74, 16]);
        final r = EscPosDecoder.decode(Uint8List.fromList(bytes), paper);
        expect(r.textLines.first.text, 'Café Crème €');
        final cp437 = EscPosDecoder.decode(ReceiptTextLayout(paper, codePage: CodePage.cp437).build(data), paper);
        expect(cp437.textLines.first.text, 'Café Crème EUR');
      });

      test('wrap helper', () {
        expect(ReceiptTextLayout.wrap('aaa bbb ccc', 7), ['aaa bbb', 'ccc']);
        expect(ReceiptTextLayout.wrap('x' * 10, 4), ['xxxx', 'xxxx', 'xx']);
        expect(ReceiptTextLayout.wrap('one\ntwo', 20), ['one', 'two']);
        expect(ReceiptTextLayout.wrap('', 5), isEmpty);
      });
    });
  }

  group('PrintMode and ReceiptQr', () {
    test('PrintMode.parse defaults to raster', () {
      expect(PrintMode.parse('text'), PrintMode.text);
      expect(PrintMode.parse(' TEXT '), PrintMode.text);
      expect(PrintMode.parse('raster'), PrintMode.raster);
      expect(PrintMode.parse(null), PrintMode.raster);
      expect(PrintMode.parse('whatever'), PrintMode.raster);
      expect(PrintMode.text.configValue, 'text');
    });

    test('local payload format', () {
      final utc = DateTime.utc(2026, 10, 26, 9, 30);
      expect(
        ReceiptQr.localPayload(vat: '1001', receiptNo: 'V01-000123', total: 1234.5, dateTime: utc),
        'VS1|1001|V01-000123|1234.50|2026-10-26T09:30:00Z',
      );
      expect(ReceiptQr.localPayload(vat: '', receiptNo: 'R', total: 12.3456, dateTime: utc, decimals: 3), 'VS1||R|12.346|2026-10-26T09:30:00Z');
      expect(ReceiptQr.localPayload(vat: 'v', receiptNo: 'R', total: 1005, dateTime: utc, decimals: 0), 'VS1|v|R|1005|2026-10-26T09:30:00Z');
      // A local time is converted to UTC.
      final local = DateTime(2026, 10, 26, 9, 30);
      final expected = local.toUtc();
      final payload = ReceiptQr.localPayload(vat: '', receiptNo: 'R', total: 1, dateTime: local);
      expect(payload, contains('T${expected.hour.toString().padLeft(2, '0')}:${expected.minute.toString().padLeft(2, '0')}:00Z'));
    });

    test('payloadFor prefers the verify url', () {
      final data = ReceiptSamples.saleEnglish();
      expect(ReceiptQr.payloadFor(data, verifyUrl: 'https://erp.example/verify/abc'), 'https://erp.example/verify/abc');
      expect(ReceiptQr.payloadFor(data, verifyUrl: '  '), startsWith('VS1|100123456700003|V01-000123|'));
      expect(ReceiptQr.payloadFor(data), data.qrPayload);
    });
  });
}
