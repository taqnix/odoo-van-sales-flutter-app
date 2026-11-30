import '../../../core/utils/json_utils.dart';

/// Result of one operation in a `POST /sync` answer.
class OpResult {
  const OpResult({required this.uuid, required this.status, this.code, this.message, this.data = const {}});

  final String uuid;

  /// `applied`, `duplicate`, `rejected` or `conflict`.
  final String status;
  final String? code;
  final String? message;
  final Map<String, dynamic> data;

  bool get isSuccess => status == 'applied' || status == 'duplicate';
  bool get isConflict => status == 'conflict';

  /// Supervisor flags the server attached to the operation (`price_mismatch`, `credit_exceeded`, ...).
  List<String> get flags => asList(data['flags']).map((e) => asString(e)).toList();

  factory OpResult.fromJson(Map<String, dynamic> j) => OpResult(
        uuid: asString(j['uuid']),
        status: asString(j['status'], 'rejected'),
        code: asStringOrNull(j['code']),
        message: asStringOrNull(j['message']),
        data: asMap(j['data']),
      );
}

class VanStockLine {
  const VanStockLine(this.productId, this.qty);
  final int productId;
  final double qty;
}

/// Answer of `POST /sync` (API.md section 3). Lists that the server may omit are nullable (null = keep what we have).
class SyncResponse {
  const SyncResponse({
    this.serverTime,
    this.cursor,
    this.results = const [],
    this.partners = const [],
    this.removedPartnerIds = const [],
    this.products = const [],
    this.deletedProductIds = const [],
    this.taxes,
    this.fiscalPositions,
    this.pricelists = const [],
    this.plan,
    this.loads,
    this.vanStock,
    this.vanStockAt,
    this.settlement,
    this.summary,
    this.lastLocalSeq,
  });

  final DateTime? serverTime;
  final String? cursor;
  final List<OpResult> results;
  final List<Map<String, dynamic>> partners;
  final List<int> removedPartnerIds;
  final List<Map<String, dynamic>> products;
  final List<int> deletedProductIds;
  final List<Map<String, dynamic>>? taxes;
  final List<Map<String, dynamic>>? fiscalPositions;
  final List<Map<String, dynamic>> pricelists;
  final List<Map<String, dynamic>>? plan;
  final List<Map<String, dynamic>>? loads;
  final List<VanStockLine>? vanStock;
  final String? vanStockAt;
  final Map<String, dynamic>? settlement;
  final Map<String, dynamic>? summary;
  final int? lastLocalSeq;

  factory SyncResponse.fromJson(Map<String, dynamic> j) => SyncResponse(
        serverTime: parseDate(j['server_time']),
        cursor: asStringOrNull(j['cursor']),
        results: asMapList(j['results']).map(OpResult.fromJson).toList(),
        partners: asMapList(j['partners']),
        removedPartnerIds: asList(j['removed_partner_ids']).map((e) => asInt(e)).toList(),
        products: asMapList(j['products']),
        deletedProductIds: asList(j['deleted_product_ids']).map((e) => asInt(e)).toList(),
        taxes: j['taxes'] is List ? asMapList(j['taxes']) : null,
        fiscalPositions: j['fiscal_positions'] is List ? asMapList(j['fiscal_positions']) : null,
        pricelists: asMapList(j['pricelists']),
        plan: j['plan'] is List ? asMapList(j['plan']) : null,
        loads: j['loads'] is List ? asMapList(j['loads']) : null,
        vanStock: j['van_stock'] is List
            ? asMapList(j['van_stock']).map((m) => VanStockLine(asInt(m['product_id']), asDouble(m['qty']))).toList()
            : null,
        vanStockAt: asStringOrNull(j['van_stock_at']),
        settlement: j['settlement'] is Map ? asMap(j['settlement']) : null,
        summary: j['summary'] is Map ? asMap(j['summary']) : null,
        lastLocalSeq: asIntOrNull(j['last_local_seq']),
      );
}

/// Answer of `POST /tracking/batch`.
class TrackingBatchResult {
  const TrackingBatchResult({this.accepted = 0, this.duplicates = 0, this.rejected = 0, this.nextIntervalSeconds});

  final int accepted;
  final int duplicates;
  final int rejected;
  final int? nextIntervalSeconds;

  factory TrackingBatchResult.fromJson(Map<String, dynamic> j) => TrackingBatchResult(
        accepted: asInt(j['accepted']),
        duplicates: asInt(j['duplicates']),
        rejected: asInt(j['rejected']),
        nextIntervalSeconds: asIntOrNull(j['next_interval_s']),
      );
}

class LoginResult {
  const LoginResult({required this.token, required this.user, required this.van, required this.config, this.lastLocalSeq = 0});
  final String token;
  final Map<String, dynamic> user;
  final Map<String, dynamic> van;
  final Map<String, dynamic> config;
  final int lastLocalSeq;
}
