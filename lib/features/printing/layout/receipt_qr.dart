import '../../../core/utils/money.dart';
import '../domain/receipt_data.dart';

/// The text encoded in a receipt QR code.
class ReceiptQr {
  const ReceiptQr._();

  /// The offline payload `VS1|{vat}|{receiptNo}|{total}|{UTC time}`, e.g.
  /// `VS1|100123456700003|V01-000123|1234.50|2026-10-26T09:30:00Z`. [total] is written with [decimals] places and no
  /// grouping; the time is converted to UTC and written without fractions.
  static String localPayload({
    required String vat,
    required String receiptNo,
    required double total,
    required DateTime dateTime,
    int decimals = 2,
  }) {
    final u = dateTime.toUtc();
    String two(int v) => v.toString().padLeft(2, '0');
    final stamp = '${u.year.toString().padLeft(4, '0')}-${two(u.month)}-${two(u.day)}T${two(u.hour)}:${two(u.minute)}:${two(u.second)}Z';
    final amount = roundHalfUp(total, decimals).toStringAsFixed(decimals);
    return 'VS1|$vat|$receiptNo|$amount|$stamp';
  }

  /// The payload for [data]: the server [verifyUrl] when it is known (after sync), otherwise [localPayload].
  static String payloadFor(ReceiptData data, {String? verifyUrl}) {
    final url = (verifyUrl ?? '').trim();
    if (url.isNotEmpty) return url;
    return localPayload(
      vat: data.vat,
      receiptNo: data.number,
      total: data.total,
      dateTime: data.dateTime,
      decimals: data.money.decimals,
    );
  }
}
