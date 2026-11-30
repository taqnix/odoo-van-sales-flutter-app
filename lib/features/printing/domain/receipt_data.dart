import 'dart:typed_data';

import '../../../core/utils/money.dart';

/// What a printed document is.
enum ReceiptKind {
  /// `van_sale`: the invoice / receipt of an ex-van sale.
  sale,

  /// `order_booking`: an order for later delivery (no payments, no stock taken).
  booking,

  /// `return`: a credit note for goods taken back.
  returnNote,

  /// `payment`: a collection against open invoices.
  payment,
}

/// One line of an invoice / return.
class ReceiptLine {
  const ReceiptLine({
    required this.name,
    this.code = '',
    required this.qty,
    this.uom = '',
    required this.unitPrice,
    this.discountPct = 0,
    this.taxPct = 0,
    required this.untaxed,
    required this.tax,
    required this.total,
    this.note = '',
  });

  final String name;
  final String code;
  final double qty;
  final String uom;

  /// Price per [uom] as charged (tax included or excluded exactly as the sale was priced).
  final double unitPrice;
  final double discountPct;

  /// Sum of the percentage taxes applied to the line (for the small "5%" hint); 0 when none.
  final double taxPct;
  final double untaxed;
  final double tax;
  final double total;
  final String note;
}

/// One payment line printed under the totals.
class ReceiptPayment {
  const ReceiptPayment({
    required this.label,
    required this.amount,
    this.type = 'cash',
    this.reference = '',
    this.checkNo = '',
    this.bank = '',
    this.checkDate = '',
  });

  /// "Cash", "Digital / UPI QR", "Post-dated check", "On credit" (the payment mode name).
  final String label;
  final double amount;

  /// `cash`, `digital`, `pdc` or `credit` (payment mode type).
  final String type;
  final String reference;
  final String checkNo;
  final String bank;

  /// `YYYY-MM-DD`.
  final String checkDate;
}

/// An open invoice a payment was allocated to (payment receipts).
class ReceiptAllocation {
  const ReceiptAllocation({required this.invoice, required this.amount});
  final String invoice;
  final double amount;
}

/// Every text label of a receipt in one language. The app builds it from its translations; [en] and [ar] are
/// defaults for tests and previews.
class ReceiptLabels {
  const ReceiptLabels({
    this.receipt = 'RECEIPT',
    this.invoice = 'TAX INVOICE',
    this.booking = 'ORDER',
    this.returnNote = 'CREDIT NOTE',
    this.paymentReceipt = 'PAYMENT RECEIPT',
    this.receiptNo = 'Receipt no.',
    this.invoiceNo = 'Invoice no.',
    this.date = 'Date',
    this.salesman = 'Salesman',
    this.customer = 'Customer',
    this.customerCode = 'Code',
    this.item = 'Item',
    this.qty = 'Qty',
    this.price = 'Price',
    this.tax = 'Tax',
    this.amount = 'Amount',
    this.subtotal = 'Subtotal',
    this.untaxed = 'Untaxed',
    this.taxTotal = 'Tax',
    this.total = 'TOTAL',
    this.paid = 'Paid',
    this.change = 'Change',
    this.payments = 'Payments',
    this.checkNo = 'Check no.',
    this.checkDate = 'Check date',
    this.bank = 'Bank',
    this.reference = 'Ref.',
    this.balanceDue = 'Outstanding balance',
    this.unpaid = 'Unpaid',
    this.discount = 'Disc.',
    this.copy = 'COPY',
    this.reprint = 'REPRINT',
    this.scanToVerify = 'Scan to verify',
    this.allocatedTo = 'Applied to',
    this.signature = 'Customer signature',
    this.thankYou = 'Thank you',
    this.testPrint = 'TEST PRINT',
    this.notSynced = 'Not yet posted in the books',
  });

  final String receipt, invoice, booking, returnNote, paymentReceipt;
  final String receiptNo, invoiceNo, date, salesman, customer, customerCode;
  final String item, qty, price, tax, amount, subtotal, untaxed, taxTotal, total, paid, change, payments;
  final String checkNo, checkDate, bank, reference, balanceDue, unpaid, discount, copy, reprint, scanToVerify, allocatedTo;
  final String signature, thankYou, testPrint, notSynced;

  static const ReceiptLabels english = ReceiptLabels();

  static const ReceiptLabels arabic = ReceiptLabels(
    receipt: 'إيصال',
    invoice: 'فاتورة ضريبية',
    booking: 'طلب',
    returnNote: 'إشعار دائن',
    paymentReceipt: 'إيصال دفع',
    receiptNo: 'رقم الإيصال',
    invoiceNo: 'رقم الفاتورة',
    date: 'التاريخ',
    salesman: 'المندوب',
    customer: 'العميل',
    customerCode: 'الرمز',
    item: 'الصنف',
    qty: 'الكمية',
    price: 'السعر',
    tax: 'الضريبة',
    amount: 'المبلغ',
    subtotal: 'المجموع الفرعي',
    untaxed: 'قبل الضريبة',
    taxTotal: 'الضريبة',
    total: 'الإجمالي',
    paid: 'المدفوع',
    change: 'الباقي',
    payments: 'الدفعات',
    checkNo: 'رقم الشيك',
    checkDate: 'تاريخ الشيك',
    bank: 'البنك',
    reference: 'المرجع',
    balanceDue: 'الرصيد المستحق',
    unpaid: 'غير مدفوع',
    discount: 'خصم',
    copy: 'نسخة',
    reprint: 'إعادة طباعة',
    scanToVerify: 'امسح للتحقق',
    allocatedTo: 'مسددة على',
    signature: 'توقيع العميل',
    thankYou: 'شكراً لكم',
    testPrint: 'طباعة تجريبية',
    notSynced: 'لم يرحّل بعد في الدفاتر',
  );
}

/// Everything a thermal printer (or the on-screen preview, or the PDF) needs to produce one document. Built from
/// the stored sale / return / payment, the company configuration and the customer. Pure data: no database.
class ReceiptData {
  const ReceiptData({
    this.kind = ReceiptKind.sale,
    required this.number,
    this.invoiceName = '',
    required this.dateTime,
    this.salesman = '',
    this.vanCode = '',
    required this.companyName,
    this.companyStreet = '',
    this.companyCity = '',
    this.companyPhone = '',
    this.companyEmail = '',
    this.vat = '',
    this.vatLabel = 'TRN',
    this.logoPng,
    this.headerLines = const [],
    this.footerLines = const [],
    this.customerName = '',
    this.customerCode = '',
    this.customerAddress = '',
    this.customerVat = '',
    this.lines = const [],
    this.untaxed = 0,
    this.tax = 0,
    this.total = 0,
    this.payments = const [],
    this.paid = 0,
    this.change = 0,
    this.allocations = const [],
    this.balanceAfter,
    this.showBalance = true,
    this.showTaxColumn = true,
    this.money = const MoneyFormat(),
    this.qrPayload,
    this.copies = 1,
    this.languageCode = 'en',
    this.isReprint = false,
    this.synced = false,
    this.labels = ReceiptLabels.english,
    this.isTest = false,
    this.note = '',
  });

  final ReceiptKind kind;

  /// The local receipt number, e.g. `V01-000123` (the invoice `ref` in Odoo).
  final String number;

  /// The Odoo invoice name (`INV/2026/0031`), known after the sale was synced; empty before.
  final String invoiceName;

  /// Local date and time of the document.
  final DateTime dateTime;
  final String salesman;
  final String vanCode;

  final String companyName;
  final String companyStreet;
  final String companyCity;
  final String companyPhone;
  final String companyEmail;

  /// Tax / company registration number (TRN) and its label (`config.company.vat_label`).
  final String vat;
  final String vatLabel;

  /// PNG bytes of the company logo (optional).
  final Uint8List? logoPng;

  /// `config.receipt.header` / `footer`: free lines printed under the company block / at the end.
  final List<String> headerLines;
  final List<String> footerLines;

  final String customerName;
  final String customerCode;
  final String customerAddress;
  final String customerVat;

  final List<ReceiptLine> lines;
  final double untaxed;
  final double tax;
  final double total;
  final List<ReceiptPayment> payments;

  /// Amount paid now (cash + digital + pdc; not the credit part).
  final double paid;
  final double change;

  /// Payment receipts: the invoices the money was applied to.
  final List<ReceiptAllocation> allocations;

  /// The customer's outstanding balance after this document (null: unknown).
  final double? balanceAfter;
  final bool showBalance;
  final bool showTaxColumn;
  final MoneyFormat money;

  /// Text encoded in the QR code (null or empty: no QR). Before sync `VS1|{vat}|{receipt_no}|{total}|{datetime}`;
  /// after sync the `verify_url` of the server.
  final String? qrPayload;
  final int copies;

  /// `en` or `ar`: decides the writing direction of the raster rendering.
  final String languageCode;
  final bool isReprint;

  /// The document reached Odoo (then [invoiceName] is shown).
  final bool synced;
  final ReceiptLabels labels;
  final bool isTest;
  final String note;

  bool get isRtl => languageCode == 'ar';

  double get unpaid => total - paid;

  ReceiptData copyWith({bool? isReprint, int? copies, String? qrPayload, String? invoiceName, bool? synced, String? languageCode, ReceiptLabels? labels}) =>
      ReceiptData(
        kind: kind,
        number: number,
        invoiceName: invoiceName ?? this.invoiceName,
        dateTime: dateTime,
        salesman: salesman,
        vanCode: vanCode,
        companyName: companyName,
        companyStreet: companyStreet,
        companyCity: companyCity,
        companyPhone: companyPhone,
        companyEmail: companyEmail,
        vat: vat,
        vatLabel: vatLabel,
        logoPng: logoPng,
        headerLines: headerLines,
        footerLines: footerLines,
        customerName: customerName,
        customerCode: customerCode,
        customerAddress: customerAddress,
        customerVat: customerVat,
        lines: lines,
        untaxed: untaxed,
        tax: tax,
        total: total,
        payments: payments,
        paid: paid,
        change: change,
        allocations: allocations,
        balanceAfter: balanceAfter,
        showBalance: showBalance,
        showTaxColumn: showTaxColumn,
        money: money,
        qrPayload: qrPayload ?? this.qrPayload,
        copies: copies ?? this.copies,
        languageCode: languageCode ?? this.languageCode,
        isReprint: isReprint ?? this.isReprint,
        synced: synced ?? this.synced,
        labels: labels ?? this.labels,
        isTest: isTest,
        note: note,
      );
}
