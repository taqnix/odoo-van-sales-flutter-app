import 'dart:typed_data';

import 'package:image/image.dart' as img;

import '../../../core/utils/money.dart';
import '../layout/receipt_qr.dart';
import 'receipt_data.dart';

/// Realistic [ReceiptData] documents for tests, the receipt preview and the "print a sample" button.
/// All figures are consistent (line totals add up to the document total).
class ReceiptSamples {
  const ReceiptSamples._();

  static const MoneyFormat _aed = MoneyFormat(symbol: 'AED', symbolBefore: false, decimals: 2, code: 'AED');
  static const MoneyFormat _aedArabic = MoneyFormat(symbol: 'د.إ', symbolBefore: false, decimals: 2, code: 'AED');

  static final DateTime _when = DateTime(2026, 10, 26, 14, 5);

  static Uint8List? _logo;

  /// A small generated PNG logo (a ring and bars on a transparent background).
  static Uint8List logoPng() {
    return _logo ??= () {
      final image = img.Image(width: 240, height: 90, numChannels: 4);
      img.fill(image, color: img.ColorRgba8(0, 0, 0, 0));
      img.fillCircle(image, x: 45, y: 45, radius: 38, color: img.ColorRgba8(30, 30, 30, 255));
      img.fillCircle(image, x: 45, y: 45, radius: 24, color: img.ColorRgba8(255, 255, 255, 255));
      img.fillCircle(image, x: 45, y: 45, radius: 12, color: img.ColorRgba8(120, 120, 120, 255));
      for (var i = 0; i < 5; i++) {
        final shade = 40 + i * 45;
        img.fillRect(image, x1: 100 + i * 28, y1: 20 + i * 6, x2: 120 + i * 28, y2: 70, color: img.ColorRgba8(shade, shade, shade, 255));
      }
      return Uint8List.fromList(img.encodePng(image));
    }();
  }

  static ReceiptLine _line(String name, double qty, String uom, double price, {double tax = 5, double discount = 0, String code = ''}) {
    final untaxed = roundHalfUp(qty * price * (1 - discount / 100), 2);
    final t = roundHalfUp(untaxed * tax / 100, 2);
    return ReceiptLine(
      name: name,
      code: code,
      qty: qty,
      uom: uom,
      unitPrice: price,
      discountPct: discount,
      taxPct: tax,
      untaxed: untaxed,
      tax: t,
      total: roundHalfUp(untaxed + t, 2),
    );
  }

  static double _sum(Iterable<double> v) => roundHalfUp(v.fold(0.0, (a, b) => a + b), 2);

  /// An English ex-van sale: 8 items in two units of measure (Pack, Carton), VAT 5 %, one 10 % discount, a cash +
  /// post-dated check + credit split, the outstanding balance and the verification QR.
  static ReceiptData saleEnglish({bool withLogo = false, bool synced = false}) {
    final lines = [
      _line('Mineral Water 500ml', 5, 'Pack', 8.50, code: 'WTR-500'),
      _line('Mineral Water 500ml', 2, 'Carton', 16.00, code: 'WTR-500'),
      _line('Orange Juice 1L', 3, 'Pack', 24.00, discount: 10, code: 'JCE-OR1'),
      _line('Premium Basmati Rice 5kg Family Pack Extra Long Grain', 4, 'Bag', 31.75, code: 'RIC-5K'),
      _line('Sunflower Oil 1.8L', 2, 'Carton', 118.00, code: 'OIL-18'),
      _line('Tea Bags Classic 100s', 6, 'Pack', 9.25, code: 'TEA-100'),
      _line('Sugar 2kg', 3, 'Bag', 7.40, code: 'SUG-2K'),
      _line('Chocolate Wafer Bar', 12.5, 'Pack', 1.35, tax: 0, code: 'CHO-WF'),
    ];
    final untaxed = _sum(lines.map((l) => l.untaxed));
    final tax = _sum(lines.map((l) => l.tax));
    final total = roundHalfUp(untaxed + tax, 2);
    const cash = 200.0;
    const pdc = 300.0;
    final credit = roundHalfUp(total - cash - pdc, 2);
    const number = 'V01-000123';
    return ReceiptData(
      number: number,
      invoiceName: synced ? 'INV/2026/0031' : '',
      synced: synced,
      dateTime: _when,
      salesman: 'Omar Hassan',
      vanCode: 'V01',
      companyName: 'Al Noor Trading LLC',
      companyStreet: 'Warehouse 14, Al Quoz Industrial 3',
      companyCity: 'Dubai, UAE',
      companyPhone: '+971 4 123 4567',
      companyEmail: 'sales@alnoor.example',
      vat: '100123456700003',
      vatLabel: 'TRN',
      logoPng: withLogo ? logoPng() : null,
      headerLines: const ['Wholesale food and beverages'],
      footerLines: const ['Goods once sold are not returnable', 'www.alnoor.example'],
      customerName: 'Green Valley Supermarket',
      customerCode: 'C-00417',
      customerAddress: 'Shop 3, Jumeirah Plaza, Al Wasl Road, Dubai',
      customerVat: '100987654300003',
      lines: lines,
      untaxed: untaxed,
      tax: tax,
      total: total,
      payments: [
        const ReceiptPayment(label: 'Cash', amount: cash, type: 'cash'),
        const ReceiptPayment(
          label: 'Post-dated check',
          amount: pdc,
          type: 'pdc',
          checkNo: '004512',
          bank: 'Emirates NBD',
          checkDate: '2026-12-15',
        ),
        ReceiptPayment(label: 'On credit', amount: credit, type: 'credit'),
      ],
      paid: cash + pdc,
      balanceAfter: 2184.60,
      money: _aed,
      qrPayload: ReceiptQr.localPayload(vat: '100123456700003', receiptNo: number, total: total, dateTime: _when),
      labels: ReceiptLabels.english,
    );
  }

  /// A cash sale with a digital payment reference and change (short, no credit).
  static ReceiptData saleCashDigital() {
    final lines = [_line('Mineral Water 500ml', 2, 'Pack', 8.50), _line('Tea Bags Classic 100s', 1, 'Pack', 9.25)];
    final untaxed = _sum(lines.map((l) => l.untaxed));
    final tax = _sum(lines.map((l) => l.tax));
    final total = roundHalfUp(untaxed + tax, 2);
    return ReceiptData(
      number: 'V01-000124',
      dateTime: _when,
      salesman: 'Omar Hassan',
      companyName: 'Al Noor Trading LLC',
      companyCity: 'Dubai, UAE',
      vat: '100123456700003',
      lines: lines,
      untaxed: untaxed,
      tax: tax,
      total: total,
      payments: [
        ReceiptPayment(label: 'Digital / UPI QR', amount: 10, type: 'digital', reference: 'UPI-8842-1190'),
        ReceiptPayment(label: 'Cash', amount: roundHalfUp(total - 10 + 5, 2), type: 'cash'),
      ],
      paid: total + 5,
      change: 5,
      showBalance: false,
      money: _aed,
      qrPayload: ReceiptQr.localPayload(vat: '100123456700003', receiptNo: 'V01-000124', total: total, dateTime: _when),
    );
  }

  /// The Arabic variant: Arabic company, customer and items, Arabic labels, right-to-left (raster) layout.
  static ReceiptData saleArabic({bool withLogo = false}) {
    final lines = [
      _line('مياه معدنية 500 مل', 5, 'علبة', 8.50),
      _line('مياه معدنية 500 مل', 2, 'كرتون', 16.00),
      _line('عصير برتقال 1 لتر', 3, 'علبة', 24.00, discount: 10),
      _line('أرز بسمتي فاخر 5 كجم عبوة عائلية حبة طويلة', 4, 'كيس', 31.75),
      _line('زيت دوار الشمس 1.8 لتر', 2, 'كرتون', 118.00),
      _line('شاي أكياس 100 كيس', 6, 'علبة', 9.25),
    ];
    final untaxed = _sum(lines.map((l) => l.untaxed));
    final tax = _sum(lines.map((l) => l.tax));
    final total = roundHalfUp(untaxed + tax, 2);
    const cash = 500.0;
    final credit = roundHalfUp(total - cash, 2);
    const number = 'V01-000125';
    return ReceiptData(
      number: number,
      dateTime: _when,
      salesman: 'عمر حسن',
      vanCode: 'V01',
      companyName: 'شركة النور للتجارة',
      companyStreet: 'مستودع 14، القوز الصناعية 3',
      companyCity: 'دبي، الإمارات',
      companyPhone: '+971 4 123 4567',
      vat: '100123456700003',
      vatLabel: 'الرقم الضريبي',
      logoPng: withLogo ? logoPng() : null,
      headerLines: const ['تجارة المواد الغذائية والمشروبات بالجملة'],
      footerLines: const ['البضاعة المباعة لا ترد ولا تستبدل'],
      customerName: 'بقالة الأمل',
      customerCode: 'C-00418',
      customerAddress: 'محل 3، مجمع جميرا، شارع الوصل، دبي',
      customerVat: '100987654300003',
      lines: lines,
      untaxed: untaxed,
      tax: tax,
      total: total,
      payments: [
        const ReceiptPayment(label: 'نقداً', amount: cash, type: 'cash'),
        ReceiptPayment(label: 'آجل', amount: credit, type: 'credit'),
      ],
      paid: cash,
      balanceAfter: 1250.75,
      money: _aedArabic,
      qrPayload: ReceiptQr.localPayload(vat: '100123456700003', receiptNo: number, total: total, dateTime: _when),
      languageCode: 'ar',
      labels: ReceiptLabels.arabic,
    );
  }

  /// A credit note for goods taken back.
  static ReceiptData returnNote() {
    final lines = [_line('Orange Juice 1L', 2, 'Pack', 24.00, discount: 10), _line('Sugar 2kg', 1, 'Bag', 7.40)];
    final untaxed = _sum(lines.map((l) => l.untaxed));
    final tax = _sum(lines.map((l) => l.tax));
    final total = roundHalfUp(untaxed + tax, 2);
    return ReceiptData(
      kind: ReceiptKind.returnNote,
      number: 'V01-R000007',
      dateTime: _when,
      salesman: 'Omar Hassan',
      companyName: 'Al Noor Trading LLC',
      companyCity: 'Dubai, UAE',
      vat: '100123456700003',
      customerName: 'Green Valley Supermarket',
      customerCode: 'C-00417',
      lines: lines,
      untaxed: untaxed,
      tax: tax,
      total: total,
      balanceAfter: 1900.10,
      money: _aed,
      note: 'Damaged on delivery',
      qrPayload: ReceiptQr.localPayload(vat: '100123456700003', receiptNo: 'V01-R000007', total: total, dateTime: _when),
    );
  }

  /// A collection against open invoices: cash plus a post-dated check, applied to two invoices.
  static ReceiptData paymentReceipt() {
    return ReceiptData(
      kind: ReceiptKind.payment,
      number: 'V01-P000031',
      dateTime: _when,
      salesman: 'Omar Hassan',
      companyName: 'Al Noor Trading LLC',
      companyCity: 'Dubai, UAE',
      companyPhone: '+971 4 123 4567',
      vat: '100123456700003',
      customerName: 'Green Valley Supermarket',
      customerCode: 'C-00417',
      untaxed: 1500,
      total: 1500,
      payments: const [
        ReceiptPayment(label: 'Cash', amount: 1000, type: 'cash'),
        ReceiptPayment(label: 'Post-dated check', amount: 500, type: 'pdc', checkNo: '004513', bank: 'Mashreq Bank', checkDate: '2026-11-30'),
      ],
      paid: 1500,
      allocations: const [
        ReceiptAllocation(invoice: 'INV/2026/0017', amount: 900),
        ReceiptAllocation(invoice: 'INV/2026/0024', amount: 600),
      ],
      balanceAfter: 684.60,
      money: _aed,
      showTaxColumn: false,
      qrPayload: ReceiptQr.localPayload(vat: '100123456700003', receiptNo: 'V01-P000031', total: 1500, dateTime: _when),
    );
  }

  /// An order booked for later delivery (no payment, no stock taken).
  static ReceiptData booking() {
    final lines = [
      _line('Mineral Water 500ml', 20, 'Carton', 16.00),
      _line('Sunflower Oil 1.8L', 10, 'Carton', 118.00),
      _line('Chocolate Wafer Bar', 40, 'Pack', 1.35, tax: 0),
    ];
    final untaxed = _sum(lines.map((l) => l.untaxed));
    final tax = _sum(lines.map((l) => l.tax));
    return ReceiptData(
      kind: ReceiptKind.booking,
      number: 'V01-B000012',
      dateTime: _when,
      salesman: 'Omar Hassan',
      companyName: 'Al Noor Trading LLC',
      companyCity: 'Dubai, UAE',
      vat: '100123456700003',
      customerName: 'Green Valley Supermarket',
      customerCode: 'C-00417',
      lines: lines,
      untaxed: untaxed,
      tax: tax,
      total: roundHalfUp(untaxed + tax, 2),
      showBalance: false,
      money: _aed,
      note: 'Delivery requested on 2026-10-28, morning',
    );
  }

  /// The page printed by "Test print" in the printer settings.
  static ReceiptData testPage({ReceiptLabels labels = ReceiptLabels.english, String languageCode = 'en', String printerName = ''}) {
    final arabic = languageCode == 'ar';
    return ReceiptData(
      number: 'TEST-0001',
      dateTime: _when,
      companyName: printerName.trim().isEmpty ? (arabic ? 'طابعة الإيصالات' : 'Receipt printer') : printerName.trim(),
      lines: [
        ReceiptLine(name: arabic ? 'صنف تجريبي' : 'Sample item', qty: 1, uom: arabic ? 'حبة' : 'Unit', unitPrice: 10, untaxed: 10, tax: 0, total: 10),
      ],
      untaxed: 10,
      total: 10,
      paid: 10,
      payments: [ReceiptPayment(label: arabic ? 'نقداً' : 'Cash', amount: 10)],
      showBalance: false,
      showTaxColumn: false,
      qrPayload: 'VS1|TEST',
      languageCode: languageCode,
      labels: labels,
      isTest: true,
    );
  }
}
