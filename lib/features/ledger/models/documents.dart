import '../../../core/db/app_database.dart';

/// A sale / booking with its lines and payments.
class SaleBundle {
  const SaleBundle(this.sale, this.lines, this.payments);
  final SaleRow sale;
  final List<SaleLineRow> lines;
  final List<SalePaymentRow> payments;

  bool get isBooking => sale.kind == 'booking';
  bool get isSynced => sale.status == 'synced';
}

class ReturnBundle {
  const ReturnBundle(this.ret, this.lines);
  final ReturnRow ret;
  final List<ReturnLineRow> lines;
  bool get isSynced => ret.status == 'synced';
}

/// What kind of document a history entry is.
enum DocKind { sale, booking, returnNote, collection }

/// One line of the receipts history.
class HistoryItem {
  const HistoryItem({
    required this.kind,
    required this.uuid,
    required this.receiptNo,
    required this.partnerId,
    required this.customerName,
    required this.total,
    required this.createdAt,
    required this.status,
    this.invoiceName = '',
    this.lastError,
    this.opUuid = '',
  });

  final DocKind kind;
  final String uuid;
  final String opUuid;
  final String receiptNo;
  final int partnerId;
  final String customerName;
  final double total;
  final DateTime createdAt;

  /// `pending`, `synced`, `discarded`.
  final String status;
  final String invoiceName;
  final String? lastError;

  bool get isSynced => status == 'synced';
}
