import 'dart:convert';

import '../../../core/db/app_database.dart';
import '../../../core/utils/json_utils.dart';
import '../../payments/domain/credit_policy.dart';
import '../../payments/domain/allocation.dart';

/// An open invoice of a customer (server data).
class InvoiceInfo {
  const InvoiceInfo({required this.id, required this.name, this.ref = '', this.date, this.due, required this.total, required this.residual});

  final int id;
  final String name;
  final String ref;
  final DateTime? date;
  final DateTime? due;
  final double total;
  final double residual;

  factory InvoiceInfo.fromJson(Map<String, dynamic> j) => InvoiceInfo(
        id: asInt(j['id']),
        name: asString(j['name']),
        ref: asString(j['ref']),
        date: DateTime.tryParse(asString(j['date'])),
        due: DateTime.tryParse(asString(j['due'])),
        total: asDouble(j['total']),
        residual: asDouble(j['residual']),
      );

  OpenInvoice toOpenInvoice({double? residual}) => OpenInvoice(
        id: id,
        name: name,
        date: date ?? DateTime(2000),
        due: due,
        total: total,
        residual: residual ?? this.residual,
      );

  /// Days past the due date (0 when not due yet).
  int overdueDays(DateTime today) {
    final d = due;
    if (d == null || residual <= 0) return 0;
    final t = DateTime(today.year, today.month, today.day);
    final diff = t.difference(DateTime(d.year, d.month, d.day)).inDays;
    return diff > 0 ? diff : 0;
  }
}

/// The server-side credit figures of a customer (`partner.credit`).
class PartnerCredit {
  const PartnerCredit({this.mode = 'soft', this.limit = 0, this.balance = 0, this.overdue = 0, this.pdcPending = 0, this.exposure = 0});

  final String mode;
  final double limit;
  final double balance;
  final double overdue;
  final double pdcPending;
  final double exposure;
}

/// A retail outlet.
class Partner {
  const Partner({
    required this.id,
    required this.name,
    this.ref = '',
    this.phone = '',
    this.email = '',
    this.street = '',
    this.city = '',
    this.vat = '',
    this.latitude,
    this.longitude,
    this.geofenceRadiusM,
    this.pricelistId,
    this.fiscalPositionId,
    this.paymentTerm = '',
    this.blocked = false,
    this.blockedReason = '',
    this.credit = const PartnerCredit(),
    this.openInvoices = const [],
    this.lastVisit = '',
    this.tags = const [],
  });

  final int id;
  final String name;
  final String ref;
  final String phone;
  final String email;
  final String street;
  final String city;
  final String vat;
  final double? latitude;
  final double? longitude;
  final int? geofenceRadiusM;
  final int? pricelistId;
  final int? fiscalPositionId;
  final String paymentTerm;
  final bool blocked;
  final String blockedReason;
  final PartnerCredit credit;
  final List<InvoiceInfo> openInvoices;
  final String lastVisit;
  final List<String> tags;

  /// Created on this device, not confirmed by the server yet.
  bool get isLocal => id < 0;
  bool get hasLocation => latitude != null && longitude != null && !(latitude == 0 && longitude == 0);
  String get address => [street, city].where((e) => e.isNotEmpty).join(', ');

  /// The credit view used by [CreditPolicy] (overdue age computed from the open invoices).
  OutletCredit outletCredit(DateTime today) => OutletCredit(
        mode: CreditMode.parse(credit.mode),
        limit: credit.limit,
        balance: credit.balance,
        overdue: credit.overdue,
        pdcPending: credit.pdcPending,
        exposure: credit.exposure,
        blocked: blocked,
        blockedReason: blockedReason,
        oldestOverdueDays: openInvoices.fold<int>(0, (m, i) => i.overdueDays(today) > m ? i.overdueDays(today) : m),
      );

  factory Partner.fromRow(PartnerRow r) => Partner(
        id: r.id,
        name: r.name,
        ref: r.ref,
        phone: r.phone,
        email: r.email,
        street: r.street,
        city: r.city,
        vat: r.vat,
        latitude: r.latitude,
        longitude: r.longitude,
        geofenceRadiusM: r.geofenceRadiusM,
        pricelistId: r.pricelistId,
        fiscalPositionId: r.fiscalPositionId,
        paymentTerm: r.paymentTerm,
        blocked: r.blocked,
        blockedReason: r.blockedReason,
        credit: PartnerCredit(
          mode: r.creditMode,
          limit: r.creditLimit,
          balance: r.creditBalance,
          overdue: r.creditOverdue,
          pdcPending: r.creditPdcPending,
          exposure: r.creditExposure,
        ),
        openInvoices: _decodeList(r.openInvoices).whereType<Map>().map((e) => InvoiceInfo.fromJson(asMap(e))).toList(growable: false),
        lastVisit: r.lastVisit,
        tags: _decodeList(r.tags).map((e) => e.toString()).toList(growable: false),
      );

  static List<dynamic> _decodeList(String s) {
    try {
      final v = jsonDecode(s);
      return v is List ? v : const [];
    } catch (_) {
      return const [];
    }
  }

  /// Search text stored in the database: lower-case name, code, phone and city.
  static String searchTextOf(String name, String ref, String phone, String city) => '$name $ref $phone $city'.toLowerCase();
}
