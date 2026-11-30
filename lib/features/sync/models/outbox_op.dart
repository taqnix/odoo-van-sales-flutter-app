import 'dart:convert';

import '../../../core/db/app_database.dart';
import '../../../core/utils/json_utils.dart';

enum OutboxStatus {
  pending,
  sending,
  applied,
  rejected,
  conflict;

  static OutboxStatus parse(String s) => values.firstWhere((e) => e.name == s, orElse: () => pending);

  /// Still waiting for the server to apply it (pending or in flight).
  bool get isInFlight => this == pending || this == sending;

  /// Needs the salesman's attention.
  bool get isIssue => this == rejected || this == conflict;
}

/// Operation types of API.md section 3.
class OpType {
  const OpType._();
  static const visitStart = 'visit_start';
  static const visitEnd = 'visit_end';
  static const vanSale = 'van_sale';
  static const orderBooking = 'order_booking';
  static const returnGoods = 'return';
  static const payment = 'payment';
  static const loadAccept = 'load_accept';
  static const settlementSubmit = 'settlement_submit';
  static const customerCreate = 'customer_create';
}

/// An operation waiting in (or resolved by) the outbox.
class OutboxOp {
  const OutboxOp({
    required this.localSeq,
    required this.uuid,
    required this.type,
    required this.partnerId,
    required this.refUuid,
    required this.payload,
    required this.deviceTime,
    required this.status,
    required this.attempts,
    required this.lastError,
    required this.lastCode,
    required this.createdAt,
    required this.nextAttemptAt,
  });

  /// The immutable per-device sequence number (the order in which operations are sent and applied).
  final int localSeq;
  final String uuid;
  final String type;
  final int? partnerId;
  final String? refUuid;
  final Map<String, dynamic> payload;
  final DateTime deviceTime;
  final OutboxStatus status;
  final int attempts;
  final String? lastError;
  final String? lastCode;
  final DateTime createdAt;
  final DateTime? nextAttemptAt;

  factory OutboxOp.fromRow(OutboxRow r) => OutboxOp(
        localSeq: r.localSeq,
        uuid: r.uuid,
        type: r.type,
        partnerId: r.partnerId,
        refUuid: r.refUuid,
        payload: asMap(_decode(r.payload)),
        deviceTime: r.deviceTime.toUtc(),
        status: OutboxStatus.parse(r.status),
        attempts: r.attempts,
        lastError: r.lastError,
        lastCode: r.lastCode,
        createdAt: r.createdAt.toUtc(),
        nextAttemptAt: r.nextAttemptAt?.toUtc(),
      );

  static Object? _decode(String s) {
    try {
      return jsonDecode(s);
    } catch (_) {
      return null;
    }
  }
}
