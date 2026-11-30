import 'dart:convert';
import 'dart:typed_data';

import '../../../core/api/api_client.dart';
import '../../../core/db/key_value_store.dart';
import '../../../core/utils/json_utils.dart';
import '../../../core/db/app_database.dart';
import '../../ledger/models/documents.dart';
import '../../session/models/remote_config.dart';
import '../domain/receipt_data.dart';
import '../layout/print_mode.dart';
import '../layout/receipt_qr.dart';

/// Builds [ReceiptData] from the stored documents. The same data feeds the printer, the on-screen preview and the
/// PDF / image export, so what you see is what is printed.
class ReceiptFactory {
  const ReceiptFactory({
    required this.config,
    required this.salesman,
    this.vanCode = '',
    this.logoPng,
    this.languageCode = 'en',
    this.mode = PrintMode.raster,
    this.copies = 1,
  });

  final RemoteConfig config;
  final String salesman;
  final String vanCode;
  final Uint8List? logoPng;

  /// The app language (used when `receipt.language` is `auto`).
  final String languageCode;
  final PrintMode mode;
  final int copies;

  /// Text mode prints Latin only, so the labels are English there whatever the language is.
  String get _lang {
    if (mode == PrintMode.text) return 'en';
    final l = config.receipt.language;
    return (l == 'en' || l == 'ar') ? l : (languageCode == 'ar' ? 'ar' : 'en');
  }

  ReceiptLabels get _labels => _lang == 'ar' ? ReceiptLabels.arabic : ReceiptLabels.english;

  ReceiptData _base({
    required ReceiptKind kind,
    required String number,
    required DateTime at,
    required String customerName,
    required String customerCode,
    required String customerAddress,
    required String customerVat,
    bool reprint = false,
    bool synced = false,
    String invoiceName = '',
    String? verifyUrl,
    required double total,
    List<ReceiptLine> lines = const [],
    double untaxed = 0,
    double tax = 0,
    List<ReceiptPayment> payments = const [],
    double paid = 0,
    double change = 0,
    List<ReceiptAllocation> allocations = const [],
    double? balanceAfter,
    String note = '',
  }) {
    final c = config.company;
    final money = config.currency;
    final draft = ReceiptData(
      kind: kind,
      number: number,
      invoiceName: invoiceName,
      dateTime: at,
      salesman: salesman,
      vanCode: vanCode,
      companyName: c.name,
      companyStreet: c.street,
      companyCity: c.city,
      companyPhone: c.phone,
      companyEmail: c.email,
      vat: c.vat,
      vatLabel: c.vatLabel,
      logoPng: logoPng,
      headerLines: config.receipt.header,
      footerLines: config.receipt.footer,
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
      showBalance: config.receipt.showBalance,
      showTaxColumn: config.receipt.showTaxColumn,
      money: money,
      copies: copies,
      languageCode: _lang,
      isReprint: reprint,
      synced: synced,
      labels: _labels,
      note: note,
    );
    if (!config.receipt.qrEnabled) return draft;
    // Before sync the QR carries the local verification payload; after sync the server's verify_url.
    return draft.copyWith(qrPayload: ReceiptQr.payloadFor(draft, verifyUrl: synced ? verifyUrl : null));
  }

  ReceiptData sale(SaleBundle b, {bool reprint = false}) {
    final s = b.sale;
    final credit = config.modeOfType('credit')?.name ?? 'On credit';
    return _base(
      kind: b.isBooking ? ReceiptKind.booking : ReceiptKind.sale,
      number: s.receiptNo,
      at: s.createdAt,
      customerName: s.customerName,
      customerCode: s.customerCode,
      customerAddress: s.customerAddress,
      customerVat: s.customerVat,
      reprint: reprint,
      synced: s.status == 'synced',
      invoiceName: s.status == 'synced' ? s.invoiceName : '',
      verifyUrl: s.verifyUrl,
      total: s.total,
      untaxed: s.untaxed,
      tax: s.tax,
      lines: [
        for (final l in b.lines)
          ReceiptLine(
            name: l.name,
            code: l.code,
            qty: l.qty,
            uom: l.uomName,
            unitPrice: l.unitPrice,
            discountPct: l.discountPct,
            taxPct: l.taxPct,
            untaxed: l.untaxed,
            tax: l.tax,
            total: l.total,
            note: l.note,
          ),
      ],
      payments: [
        for (final p in b.payments)
          ReceiptPayment(label: p.modeName, amount: p.amount, type: p.modeType, reference: p.reference, checkNo: p.checkNo, bank: p.bank, checkDate: p.checkDate),
        if (!b.isBooking && s.creditAmount > 0.005) ReceiptPayment(label: credit, amount: s.creditAmount, type: 'credit'),
      ],
      paid: b.isBooking ? 0 : s.paidNow + s.pdcAmount,
      change: s.changeGiven,
      balanceAfter: s.balanceAfter,
      note: s.note,
    );
  }

  ReceiptData returnNote(ReturnBundle b, {bool reprint = false}) {
    final r = b.ret;
    return _base(
      kind: ReceiptKind.returnNote,
      number: r.receiptNo,
      at: r.createdAt,
      customerName: r.customerName,
      customerCode: r.customerCode,
      customerAddress: r.customerAddress,
      customerVat: r.customerVat,
      reprint: reprint,
      synced: r.status == 'synced',
      invoiceName: r.status == 'synced' ? r.creditNoteName : '',
      verifyUrl: r.verifyUrl,
      total: r.total,
      untaxed: r.untaxed,
      tax: r.tax,
      lines: [
        for (final l in b.lines)
          ReceiptLine(name: l.name, code: l.code, qty: l.qty, uom: l.uomName, unitPrice: l.unitPrice, taxPct: l.taxPct, untaxed: l.untaxed, tax: l.tax, total: l.total, note: l.reasonName),
      ],
      balanceAfter: r.balanceAfter,
      note: r.note,
    );
  }

  ReceiptData collection(CollectionRow c, {bool reprint = false}) {
    final allocations = asList(_decode(c.allocations))
        .whereType<Map>()
        .map(asMap)
        .map((m) => ReceiptAllocation(invoice: asString(m['invoice'], '#${asString(m['invoice_id'])}'), amount: asDouble(m['amount'])))
        .toList();
    return _base(
      kind: ReceiptKind.payment,
      number: c.receiptNo,
      at: c.createdAt,
      customerName: c.customerName,
      customerCode: c.customerCode,
      customerAddress: c.customerAddress,
      customerVat: c.customerVat,
      reprint: reprint,
      synced: c.status == 'synced',
      total: c.amount,
      payments: [ReceiptPayment(label: c.modeName, amount: c.amount, type: c.modeType, reference: c.reference, checkNo: c.checkNo, bank: c.bank, checkDate: c.checkDate)],
      paid: c.amount,
      allocations: allocations,
      balanceAfter: c.balanceAfter,
    );
  }

  static Object? _decode(String s) {
    try {
      return jsonDecode(s);
    } catch (_) {
      return null;
    }
  }
}

/// Keeps the company logo on the phone (base64 in `key_values`) so receipts print it offline.
class LogoCache {
  LogoCache(this._kv);
  final KeyValueStore _kv;

  Future<Uint8List?> read() async {
    final b64 = await _kv.get(KvKeys.logoPng);
    if (b64 == null || b64.isEmpty) return null;
    try {
      return base64Decode(b64);
    } catch (_) {
      return null;
    }
  }

  /// Downloads the logo when the configured URL changed (or nothing is cached). Never throws.
  Future<void> refresh(ApiClient api, String logoUrl) async {
    if (logoUrl.isEmpty) return;
    try {
      final cached = await _kv.get(KvKeys.logoFetchedFor);
      if (cached == logoUrl && await _kv.get(KvKeys.logoPng) != null) return;
      final bytes = await api.companyLogo();
      if (bytes == null || bytes.isEmpty) return;
      await _kv.set(KvKeys.logoPng, base64Encode(bytes));
      await _kv.set(KvKeys.logoFetchedFor, logoUrl);
    } catch (_) {
      // Offline or no logo: receipts simply print without it.
    }
  }
}

