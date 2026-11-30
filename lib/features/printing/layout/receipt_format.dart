import '../../../core/utils/money.dart';
import '../domain/receipt_data.dart';

/// Wording and number formatting shared by the text layout and the raster renderer, so both print the same
/// document.
class ReceiptFormat {
  const ReceiptFormat._();

  /// The document title for [data] (labels come from [ReceiptData.labels]).
  static String title(ReceiptData data) {
    final l = data.labels;
    return switch (data.kind) {
      ReceiptKind.sale => data.vat.trim().isNotEmpty ? l.invoice : l.receipt,
      ReceiptKind.booking => l.booking,
      ReceiptKind.returnNote => l.returnNote,
      ReceiptKind.payment => l.paymentReceipt,
    };
  }

  /// Marker lines under the title: test page, reprint and extra copies.
  static List<String> markers(ReceiptData data, int copyIndex) => [
        if (data.isTest) data.labels.testPrint,
        if (data.isReprint) data.labels.reprint,
        if (copyIndex > 0) data.labels.copy,
      ];

  /// `2026-10-26 14:05` (local time as stored).
  static String dateTime(DateTime t) {
    String two(int v) => v.toString().padLeft(2, '0');
    return '${t.year.toString().padLeft(4, '0')}-${two(t.month)}-${two(t.day)} ${two(t.hour)}:${two(t.minute)}';
  }

  /// `5%`, `2.5%`.
  static String pct(double value) {
    final r = roundHalfUp(value, 2);
    return '${r == r.roundToDouble() ? r.toStringAsFixed(0) : MoneyFormat.qty(r)}%';
  }

  /// `TRN: 1001`, or empty when there is no registration number.
  static String vatLine(String label, String vat) => vat.trim().isEmpty ? '' : '${label.trim()}: ${vat.trim()}';

  /// `2 Box x 12.50`.
  static String qtyPrice(ReceiptLine line, MoneyFormat money) {
    final uom = line.uom.trim();
    return '${MoneyFormat.qty(line.qty)}${uom.isEmpty ? '' : ' $uom'} x ${money.price(line.unitPrice)}';
  }

  /// True when the untaxed / tax breakdown is worth printing.
  static bool showTaxBreakdown(ReceiptData data) => data.tax.abs() > 0.000001 || data.showTaxColumn;

  /// Payments that carry a second line of detail, as `label: value` pairs.
  static List<(String, String)> paymentDetails(ReceiptPayment p, ReceiptLabels l) => [
        if (p.reference.trim().isNotEmpty) (l.reference, p.reference.trim()),
        if (p.type == 'pdc' || p.checkNo.trim().isNotEmpty) ...[
          if (p.checkNo.trim().isNotEmpty) (l.checkNo, p.checkNo.trim()),
          if (p.bank.trim().isNotEmpty) (l.bank, p.bank.trim()),
          if (p.checkDate.trim().isNotEmpty) (l.checkDate, p.checkDate.trim()),
        ],
      ];

  /// A signature line is printed for documents the customer owes or gives something against.
  static bool needsSignature(ReceiptData data) =>
      data.kind == ReceiptKind.booking ||
      data.kind == ReceiptKind.returnNote ||
      data.payments.any((p) => p.type == 'credit' || p.type == 'pdc');

  /// True when [text] contains Arabic script (decides the text direction of that string).
  static bool hasArabic(String text) {
    for (final r in text.runes) {
      if ((r >= 0x0600 && r <= 0x06FF) || (r >= 0x0750 && r <= 0x077F) || (r >= 0xFB50 && r <= 0xFDFF) || (r >= 0xFE70 && r <= 0xFEFF)) {
        return true;
      }
    }
    return false;
  }
}
