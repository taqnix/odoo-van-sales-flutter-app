// ignore_for_file: avoid_print
//
// ============================================================================
//  FAKE VAN SALES SERVER  --  DEVELOPMENT HELPER, NOT PART OF THE APP
// ============================================================================
//
// A single-file, in-memory stand-in for the Taqnix Van Sales & DSD mobile API
// (API.md, v1) so that the Flutter app can be developed and demoed without an
// Odoo server. Pure Dart (dart:io + dart:convert), no packages.
//
// It is NOT a model of Odoo behaviour beyond what API.md states: accounting,
// stock valuation, pricelist rule engines, sequences, journals, access rights
// and the like are reduced to the minimum needed to return consistent answers.
// All state lives in memory and is lost when the process stops
// (`POST /_debug/reset` re-seeds it).
//
// Run:    dart run tool/fake_vs_server.dart [--port 8199] [--host 127.0.0.1]
//         (use --host 0.0.0.0 to reach it from a phone on the LAN;
//          Android emulator: http://10.0.2.2:8199/api/vs/v1)
// Base:   http://<host>:<port>/api/vs/v1
//
// Accounts (password in parentheses):
//   ahmed@vanco.example   (ahmed-pass-1)   VAN-01, prefix V01, unplanned + new customers allowed
//   bilal@vanco.example   (bilal-pass-1)   VAN-02, prefix V02, unplanned + new customers NOT allowed
//   nosales@vanco.example (nosales-pass-1) -> 403 not_salesman
//   novan@vanco.example   (novan-pass-1)   -> 403 no_van
//
// Dev-only, unauthenticated helpers (any HTTP method):
//   /_debug/reset[?sessions=1]       re-seed all data (tokens survive unless sessions=1)
//   /_debug/state                    counters and a summary of the in-memory state
//   /_debug/loads/new[?van=VAN-01]   create another pending van load
//   /_debug/settlement/<state>[?van=VAN-01]  set last settlement to approved|rejected|submitted
//   /_debug/remove-partner/<id>      the partner is reported in removed_partner_ids at the next sync
//   /_debug/delete-product/<id>      the product is reported in deleted_product_ids at the next sync
//
// Contract decisions where API.md is silent are listed in the report that came
// with this file and marked "DECISION" in the code.

import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

const apiPrefix = '/api/vs/v1';
const priceTolerancePct = 1.0;
const planDays = 7;
const dubaiOffset = Duration(hours: 4);

// ============================================================================
// 1. Small helpers: errors, JSON access, time, money, ids, i18n
// ============================================================================

class ApiError implements Exception {
  final int status;
  final String code, message;
  ApiError(this.status, this.code, this.message);
}

/// A sync op that is not applied. [status] is `rejected` or `conflict`.
class Reject implements Exception {
  final String code, message, status;
  Reject(this.code, this.message, [this.status = 'rejected']);
}

Never invalid(String m) => throw Reject('invalid_payload', m);

typedef J = Map<String, dynamic>;

J mapOf(Object? v, String what) => v is Map ? v.cast<String, dynamic>() : invalid('$what must be an object');
List listOf(Object? v, String what) => v is List ? v : invalid('$what must be a list');
String reqStr(Map m, String k) {
  final v = m[k];
  if (v is String && v.isNotEmpty) return v;
  invalid('"$k" is required (string)');
}

int reqInt(Map m, String k) {
  final v = m[k];
  if (v is int) return v;
  if (v is double && v == v.roundToDouble()) return v.toInt();
  invalid('"$k" must be an integer');
}

double reqNum(Map m, String k) {
  final v = m[k];
  if (v is num) return v.toDouble();
  invalid('"$k" must be a number');
}

double optNum(Map m, String k, [double d = 0]) => m[k] == null ? d : reqNum(m, k);

DateTime utcNow() => DateTime.now().toUtc();
String iso(DateTime d) => '${d.toUtc().toIso8601String().split('.').first}Z';
String ymd(DateTime d) => '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
String dubaiDay(DateTime utc) => ymd(utc.toUtc().add(dubaiOffset));
String today() => dubaiDay(utcNow());
DateTime dayStart(String day) => DateTime.parse('${day}T00:00:00Z');
String addDays(String day, int n) => ymd(dayStart(day).add(Duration(days: n)));
int weekdayOf(String day) => dayStart(day).weekday - 1; // 0 = Monday
DateTime parseUtc(Object? v) {
  if (v is! String) return utcNow();
  final s = RegExp(r'(Z|[+-]\d\d:?\d\d)$').hasMatch(v) ? v : '${v}Z';
  return DateTime.tryParse(s)?.toUtc() ?? utcNow();
}

/// Round half up (away from zero) to 2 decimals.
double r2(double v) {
  final x = v.abs() * 100 + 1e-7;
  return (v < 0 ? -1 : 1) * x.round() / 100;
}

String m2(double v) => v.toStringAsFixed(2);
String pad(int n, int w) => n.toString().padLeft(w, '0');
final _rng = Random.secure();
String randHex(int bytes) => List.generate(bytes, (_) => _rng.nextInt(256).toRadixString(16).padLeft(2, '0')).join();

const _msgs = <String, Map<String, String>>{
  'unauthorized': {'en': 'Missing or invalid token', 'ar': 'الجلسة غير صالحة أو منتهية'},
  'bad_credentials': {'en': 'Wrong login or password', 'ar': 'اسم المستخدم أو كلمة المرور غير صحيحة'},
  'not_salesman': {'en': 'This user is not a Van Sales salesman', 'ar': 'هذا المستخدم ليس مندوب مبيعات'},
  'no_van': {'en': 'No van is assigned to this user', 'ar': 'لم يتم تعيين شاحنة لهذا المستخدم'},
  'settlement_closed': {'en': 'The day is already settled for this van; no more documents are accepted', 'ar': 'تمت تسوية اليوم لهذه الشاحنة ولا يمكن قبول مستندات جديدة'},
  'new_customer': {'en': 'This van is not allowed to create customers', 'ar': 'إنشاء عملاء جدد غير مسموح لهذه الشاحنة'},
};
String tr(String lang, String key) => (_msgs[key] ?? {})[lang] ?? (_msgs[key] ?? {})['en'] ?? key;

// ============================================================================
// 2. Models and the in-memory database
// ============================================================================

class User {
  final int id;
  final String name, email, password;
  final bool salesman;
  final String? vanCode;
  User(this.id, this.name, this.email, this.password, this.salesman, this.vanCode);
  J toJson() => {'id': id, 'name': name, 'email': email};
}

final users = <User>[
  User(11, 'Ahmed Al Mansoori', 'ahmed@vanco.example', 'ahmed-pass-1', true, 'VAN-01'),
  User(12, 'Bilal Khan', 'bilal@vanco.example', 'bilal-pass-1', true, 'VAN-02'),
  User(13, 'Noor Office', 'nosales@vanco.example', 'nosales-pass-1', false, null),
  User(14, 'Omar Unassigned', 'novan@vanco.example', 'novan-pass-1', true, null),
];

class Session {
  final String token;
  final User user;
  final String deviceId;
  final J device;
  Session(this.token, this.user, this.deviceId, this.device);
}

/// Sessions are kept across `/_debug/reset` so a running app does not get logged out.
final sessions = <String, Session>{};

class Van {
  final int id, locationId, pricelistId;
  final String name, code, locationName, prefix;
  final bool allowUnplanned, allowNew;
  final stock = <int, double>{}; // base units
  final quarantine = <int, double>{};
  final loads = <J>[];
  final settlements = <J>[];
  Van(this.id, this.name, this.code, this.locationId, this.locationName, this.pricelistId, this.allowUnplanned, this.allowNew, this.prefix);
  J toJson() => {
        'id': id, 'name': name, 'code': code, 'location_id': locationId, 'location_name': locationName, 'pricelist_id': pricelistId,
        'allow_unplanned': allowUnplanned, 'allow_new_customers': allowNew, 'device_prefix': prefix,
      };
}

class Partner {
  final int id;
  final String van;
  final J data; // static public fields
  double limit;
  String mode;
  double unallocated = 0; // customer credit not matched to an invoice
  String? lastVisit;
  String updatedAt = iso(utcNow());
  Partner(this.id, this.van, this.data, this.limit, this.mode);
  void touch() => updatedAt = iso(utcNow());
  int get termDays => switch (data['payment_term']) { 'Net 15' => 15, 'Net 30' => 30, _ => 0 };
  J toJson() {
    final bal = db.balance(id) - unallocated;
    final pdcP = db.pdcPending(id);
    return {
      ...data,
      'credit': {
        'limit': limit, 'mode': mode, 'balance': r2(bal), 'overdue': db.overdue(id), 'pdc_pending': pdcP, 'exposure': r2(bal + pdcP),
      },
      'open_invoices': db.openInvoices(id).map((i) => i.toJson()).toList(),
      'last_visit': lastVisit,
      'updated_at': updatedAt,
    };
  }
}

class Inv {
  final int id, partnerId;
  final String name, ref, date, due;
  final bool creditNote;
  final double total;
  double residual;
  Inv(this.id, this.partnerId, this.name, this.ref, this.date, this.due, this.total, this.residual, {this.creditNote = false});
  J toJson() => {'id': id, 'name': name, 'ref': ref, 'date': date, 'due': due, 'total': total, 'residual': residual};
}

/// One order line after server-side validation and tax computation.
class Ln {
  final J prod, uom, raw;
  final double qty, price, disc;
  final List<int> taxIds;
  late final double untaxed, tax, total;
  Ln(this.prod, this.uom, this.raw, this.qty, this.price, this.disc, this.taxIds) {
    final base = qty * price * (1 - disc / 100);
    var inc = 0.0, exc = 0.0;
    for (final id in taxIds) {
      final t = db.taxes[id];
      if (t == null) throw Reject('not_found', 'Unknown tax id $id');
      if (t['price_include'] == true) {
        inc += (t['amount'] as num).toDouble();
      } else {
        exc += (t['amount'] as num).toDouble();
      }
    }
    final net = base / (1 + inc / 100);
    if (inc > 0) {
      total = r2(base + net * exc / 100);
      untaxed = r2(net);
      tax = r2(total - untaxed);
    } else {
      untaxed = r2(base);
      tax = r2(base * exc / 100);
      total = r2(untaxed + tax);
    }
  }
  int get pid => prod['id'] as int;
  double get factor => (uom['factor'] as num).toDouble();
  double get baseQty => qty * factor;
  J toJson() => {
        'product_id': pid, 'name': prod['name'], 'code': prod['code'], 'uom_id': uom['id'], 'uom': uom['name'], 'qty': qty,
        'unit_price': price, 'discount_pct': disc, 'tax_ids': taxIds, 'untaxed': untaxed, 'tax': tax, 'total': total,
        if (raw['note'] != null) 'note': raw['note'],
      };
}

late Db db;

class Db {
  final vans = <String, Van>{};
  final partners = <int, Partner>{};
  final products = <int, J>{};
  final taxes = <int, J>{};
  final fiscalPositions = <J>[];
  final pricelists = <J>[];
  final invoices = <int, Inv>{};
  final pdcs = <J>[];
  final ledger = <J>[]; // cash movements per van/day: kind sale_cash | collection | refund
  final docs = <int, J>{}; // sales, bookings, returns (shared id space, used by /orders/<id>)
  final verifyTokens = <String, int>{};
  final visits = <String, J>{};
  final opResults = <String, J>{};
  final devices = <String, int>{}; // device id -> highest local_seq seen
  final customersByUuid = <String, int>{};
  final tracking = <J>[];
  final trackingUuids = <String>{};
  final removedPartners = <J>[];
  final deletedProducts = <J>[];
  final counters = <String, int>{
    'doc': 1000, 'inv': 100, 'pay': 3000, 'pdc': 5000, 'visit': 700, 'partner': 16, 'load': 12, 'loadname': 45,
    'settlement': 0, 'invname': 0, 'rinv': 0, 'order': 0, 'ret': 0,
  };

  int nextId(String k) => counters[k] = (counters[k] ?? 0) + 1;

  Iterable<Inv> openInvoices(int pid) {
    final l = invoices.values.where((i) => i.partnerId == pid && !i.creditNote && i.residual > 0.004).toList();
    l.sort((a, b) => a.date != b.date ? a.date.compareTo(b.date) : a.id.compareTo(b.id));
    return l;
  }

  double balance(int pid) => r2(openInvoices(pid).fold(0.0, (s, i) => s + i.residual));
  double overdue(int pid) => r2(openInvoices(pid).where((i) => i.due.compareTo(today()) < 0).fold(0.0, (s, i) => s + i.residual));
  double pdcPending(int pid) => r2(pdcs.where((p) => p['partner_id'] == pid && p['state'] == 'pending').fold(0.0, (s, p) => s + (p['amount'] as double)));
  Iterable<Partner> partnersOf(String van) => partners.values.where((p) => p.van == van);

  J? settlementFor(Van v, String day, {Set<String> states = const {'submitted', 'approved'}}) {
    for (final s in v.settlements.reversed) {
      if (s['date'] == day && states.contains(s['state'])) return s;
    }
    return null;
  }
}

// ============================================================================
// 3. Seed data (Dubai distributor)
// ============================================================================

const _uomDefs = <int, (String, double, int)>{ // id: name, factor, GTIN indicator digit
  1: ('Units', 1.0, 0), 2: ('Pack of 6', 6.0, 2), 3: ('Case of 24', 24.0, 1), 4: ('Case of 12', 12.0, 3), 5: ('Case of 4', 4.0, 4),
};
const _cats = <int, String>{1: 'Water', 2: 'Juices', 3: 'Soft Drinks', 4: 'Snacks', 5: 'Dairy', 6: 'Pantry', 7: 'Household'};

// id, code, name, category, price per unit, uom ids, tax mode (3 = VAT 5 %, 4 = VAT 5 % included, 0 = none)
const _prodDefs = <(int, String, String, int, double, List<int>, int)>[
  (1, 'MW-500', 'Mineral Water 500 ml', 1, 0.75, [1, 2, 3], 3),
  (2, 'MW-1500', 'Mineral Water 1.5 L', 1, 1.50, [1, 2, 4], 3),
  (3, 'SW-330', 'Sparkling Water 330 ml', 1, 1.25, [1, 2, 3], 3),
  (4, 'OJ-1000', 'Orange Juice 1 L', 2, 5.50, [1, 2, 4], 3),
  (5, 'AJ-1000', 'Apple Juice 1 L', 2, 5.50, [1, 2, 4], 3),
  (6, 'MN-250', 'Mango Nectar 250 ml', 2, 1.75, [1, 2, 3], 3),
  (7, 'CL-330', 'Cola Can 330 ml', 3, 1.50, [1, 2, 3], 3),
  (8, 'LL-330', 'Lemon Lime Soda 330 ml', 3, 1.50, [1, 2, 3], 3),
  (9, 'OS-330', 'Orange Soda 330 ml', 3, 1.50, [1, 2, 3], 3),
  (10, 'ED-250', 'Energy Drink 250 ml', 3, 4.00, [1, 2, 3], 3),
  (11, 'PC-40', 'Potato Chips Classic 40 g', 4, 1.00, [1, 2, 3], 3),
  (12, 'PV-40', 'Potato Chips Salt & Vinegar 40 g', 4, 1.00, [1, 2, 3], 3),
  (13, 'CP-30', 'Cheese Puffs 30 g', 4, 0.75, [1, 2, 3], 3),
  (14, 'SP-100', 'Salted Peanuts 100 g', 4, 2.50, [1, 2, 4], 3),
  (15, 'CW-38', 'Chocolate Wafer 38 g', 4, 1.25, [1, 2, 3], 3),
  (16, 'FM-1000', 'Fresh Milk 1 L', 5, 5.75, [1, 2, 4], 3),
  (17, 'LB-500', 'Laban 500 ml', 5, 3.00, [1, 2, 4], 3),
  (18, 'YG-400', 'Plain Yoghurt 400 g', 5, 3.25, [1, 2, 4], 3),
  (19, 'CH-200', 'Cheddar Slices 200 g', 5, 7.50, [1, 2], 3),
  (20, 'RB-5K', 'Basmati Rice 5 kg', 6, 28.00, [1, 5], 3),
  (21, 'SO-15', 'Sunflower Oil 1.5 L', 6, 14.50, [1, 2, 4], 3),
  (22, 'BF-400', 'Infant Formula 400 g (zero-rated)', 6, 39.00, [1], 0),
  (23, 'TB-100', 'Tea Bags 100 ct (price incl. VAT)', 6, 11.00, [1, 2], 4),
  (24, 'DW-750', 'Dishwashing Liquid 750 ml', 7, 6.50, [1, 2, 4], 3),
];

const _ahmedStock = [480, 260, 144, 96, 90, 120, 350, 200, 180, 3, 150, 140, 5, 60, 75, 48, 30, 42, 0, 36, 24, 2, 18, 40];

String _withCheck(String payload) {
  var sum = 0;
  for (var i = 0; i < payload.length; i++) {
    final d = int.parse(payload[payload.length - 1 - i]);
    sum += d * (i.isEven ? 3 : 1);
  }
  return '$payload${(10 - sum % 10) % 10}';
}

void _seedProducts(Db d) {
  final stamp = iso(utcNow());
  for (final p in _prodDefs) {
    final ean = _withCheck('629100${pad(p.$1, 6)}');
    final uoms = [
      for (final u in p.$6)
        {
          'id': u, 'name': _uomDefs[u]!.$1, 'factor': _uomDefs[u]!.$2,
          'barcode': u == 1 ? null : _withCheck('${_uomDefs[u]!.$3}${ean.substring(0, 12)}'),
        },
    ];
    d.products[p.$1] = {
      'id': p.$1, 'name': p.$3, 'code': p.$2, 'barcode': ean, 'category_id': p.$4, 'category': _cats[p.$4],
      'uom': {'id': 1, 'name': 'Units'}, 'uoms': uoms, 'list_price': p.$5, 'tax_ids': p.$7 == 0 ? <int>[] : [p.$7],
      'image_url': '$apiPrefix/products/${p.$1}/image', 'active': true, 'updated_at': stamp,
    };
  }
  d.taxes[3] = {'id': 3, 'name': 'VAT 5%', 'amount': 5.0, 'price_include': false};
  d.taxes[4] = {'id': 4, 'name': 'VAT 5% (included)', 'amount': 5.0, 'price_include': true};
  d.fiscalPositions.addAll([
    {'id': 1, 'name': 'Exempt', 'tax_map': {'3': <int>[]}},
    {'id': 2, 'name': 'Free zone', 'tax_map': {'3': <int>[], '4': <int>[]}},
  ]);
  // Tiers per base unit; products 17 and 22 have no entry (they use list_price).
  final retail = <String, List>{}, wholesale = <String, List>{};
  for (final p in _prodDefs) {
    if (p.$1 == 17 || p.$1 == 22) continue;
    retail['${p.$1}'] = [[1, p.$5], [10, r2(p.$5 * 0.96)], [100, r2(p.$5 * 0.90)]];
    wholesale['${p.$1}'] = [[1, r2(p.$5 * 0.94)], [10, r2(p.$5 * 0.90)], [100, r2(p.$5 * 0.85)]];
  }
  d.pricelists.addAll([
    {'id': 2, 'name': 'Retail', 'version': stamp, 'tiers': retail},
    {'id': 3, 'name': 'Wholesale', 'version': stamp, 'tiers': wholesale},
  ]);
}

void _addPartner(Db d, int id, String van, String name, String street, String city, String phone, double lat, double lng,
    {String vat = '', int? radius = 100, int pricelist = 2, int? fiscal, String term = 'Immediate', String? blocked, double limit = 0,
    String mode = 'soft', List<List<int>> routes = const [], List<int> weekdays = const [], String email = '', List<String> tags = const ['Grocery']}) {
  d.partners[id] = Partner(
      id,
      van,
      {
        'id': id, 'name': name, 'ref': 'C${pad(id, 4)}', 'phone': phone, 'email': email, 'street': street, 'city': city, 'vat': vat,
        'latitude': lat, 'longitude': lng, 'geofence_radius_m': radius, 'pricelist_id': pricelist, 'fiscal_position_id': fiscal,
        'payment_term': term, 'blocked': blocked != null, 'blocked_reason': blocked ?? '',
        'routes': [for (final r in routes) {'route_id': r[0], 'sequence': r[1], 'weekdays': weekdays}], 'tags': tags,
      },
      limit,
      mode);
}

void _seedInvoice(Db d, int pid, int daysAgo, int dueInDays, double total, double residual, String ref) {
  final t = today();
  final n = d.nextId('invname');
  final id = 20 + n;
  d.invoices[id] = Inv(id, pid, 'INV/2026/${pad(n, 4)}', ref, addDays(t, -daysAgo), addDays(t, dueInDays), total, residual);
}

void _seedPartners(Db d) {
  // Ahmed (VAN-01): routes 1 (Mon/Wed/Fri), 2 (Tue/Thu/Sat), 3 (mixed)
  _addPartner(d, 1, 'VAN-01', 'Al Noor Mini Market', 'Naif Road', 'Deira, Dubai', '+971 4 227 1101', 25.2715, 55.3086,
      limit: 5000, term: 'Net 15', routes: [[1, 1]], weekdays: [0, 2, 4], vat: '100311220900003', email: 'alnoor@example.ae');
  _addPartner(d, 2, 'VAN-01', 'Meena Bazaar Fresh Grocery', 'Al Fahidi Street', 'Bur Dubai, Dubai', '+971 4 353 2210', 25.2531, 55.2975,
      limit: 3000, routes: [[1, 2]], weekdays: [0, 2, 4]);
  _addPartner(d, 3, 'VAN-01', 'Al Karama Supermarket', 'Karama Market Street', 'Al Karama, Dubai', '+971 4 337 4455', 25.2433, 55.3026,
      limit: 4000, mode: 'hard', pricelist: 3, term: 'Net 30', routes: [[1, 3]], weekdays: [0, 4], vat: '100455667100003', tags: ['Supermarket']);
  _addPartner(d, 4, 'VAN-01', 'Jumeirah Beach Mart', 'Jumeirah Beach Road', 'Jumeirah 1, Dubai', '+971 4 349 8870', 25.2048, 55.2420,
      radius: 150, limit: 8000, term: 'Net 15', routes: [[2, 1]], weekdays: [1, 3, 5], tags: ['Grocery', 'Premium']);
  _addPartner(d, 5, 'VAN-01', 'Satwa Corner Store', 'Al Satwa Road', 'Satwa, Dubai', '+971 4 398 1234', 25.2269, 55.2669,
      limit: 3000, mode: 'hard', term: 'Net 15', routes: [[2, 2]], weekdays: [1, 3, 5]);
  _addPartner(d, 6, 'VAN-01', 'Al Quoz Cash & Carry', 'Street 8, Al Quoz Industrial 3', 'Al Quoz, Dubai', '+971 4 340 6677', 25.1425, 55.2335,
      limit: 2000, mode: 'hard', pricelist: 3, term: 'Net 15', routes: [[2, 3]], weekdays: [1, 3, 5], tags: ['Cash & Carry']);
  _addPartner(d, 7, 'VAN-01', 'Emirates Staff Canteen', 'Bay Avenue', 'Business Bay, Dubai', '+971 4 431 0099', 25.1850, 55.2740,
      radius: null, limit: 6000, fiscal: 1, routes: [[3, 1]], weekdays: [0, 3], tags: ['Canteen']);
  _addPartner(d, 8, 'VAN-01', 'Marina Walk Grocery', 'Marina Walk', 'Dubai Marina, Dubai', '+971 4 368 5521', 25.0805, 55.1403,
      mode: 'none', routes: [[3, 2]], weekdays: [0, 3]);
  _addPartner(d, 9, 'VAN-01', 'JLT Free Zone Mart', 'Cluster D, Jumeirah Lakes Towers', 'JLT, Dubai', '+971 4 421 7788', 25.0657, 55.1413,
      limit: 5000, fiscal: 2, term: 'Net 30', routes: [[3, 3]], weekdays: [1, 4], vat: '100677889900003');
  _addPartner(d, 10, 'VAN-01', 'Al Barsha Neighbourhood Store', 'Street 5, Al Barsha 1', 'Al Barsha, Dubai', '+971 4 452 3300', 25.1124, 55.2000,
      limit: 2000, mode: 'hard', blocked: 'Bounced cheque: account on hold until settled', routes: [[3, 4]], weekdays: [1, 5]);
  // Bilal (VAN-02): routes 4 and 5, east Dubai
  _addPartner(d, 11, 'VAN-02', 'Al Qusais Baqala', 'Damascus Street', 'Al Qusais, Dubai', '+971 4 258 1010', 25.2900, 55.3800,
      limit: 2500, routes: [[4, 1]], weekdays: [0, 2, 4]);
  _addPartner(d, 12, 'VAN-02', 'Al Nahda Minimart', 'Al Nahda Road', 'Al Nahda, Dubai', '+971 4 267 2020', 25.2890, 55.3680,
      limit: 3000, routes: [[4, 2]], weekdays: [0, 2, 4]);
  _addPartner(d, 13, 'VAN-02', 'Mirdif Family Grocery', 'Street 12, Mirdif', 'Mirdif, Dubai', '+971 4 288 3030', 25.2200, 55.4200,
      limit: 4000, term: 'Net 15', routes: [[5, 1]], weekdays: [1, 3, 5]);
  _addPartner(d, 14, 'VAN-02', 'Muhaisnah Cash Store', 'Sonapur Road', 'Muhaisnah, Dubai', '+971 4 263 4040', 25.2750, 55.4100,
      mode: 'none', pricelist: 3, routes: [[5, 2]], weekdays: [1, 3, 5]);
  _addPartner(d, 15, 'VAN-02', 'Rashidiya Corner Shop', 'Rashidiya Street', 'Rashidiya, Dubai', '+971 4 285 5050', 25.2300, 55.3900,
      radius: 150, limit: 1500, mode: 'hard', routes: [[5, 3]], weekdays: [1, 3, 5]);
  _addPartner(d, 16, 'VAN-02', 'Warqa Fresh Mart', 'Warqa 3', 'Warqa, Dubai', '+971 4 280 6060', 25.1950, 55.4200,
      limit: 3500, routes: [[4, 3]], weekdays: [0, 2, 4]);
  _seedInvoice(d, 1, 24, -9, 800, 450, 'V01-000102');
  _seedInvoice(d, 1, 5, 10, 640, 640, 'V01-000131');
  _seedInvoice(d, 3, 8, 22, 1380, 1380, 'V01-000118');
  _seedInvoice(d, 5, 40, -25, 1500, 1500, 'V01-000077');
  _seedInvoice(d, 5, 12, 3, 1350, 1350, 'V01-000121');
  _seedInvoice(d, 6, 30, -15, 1700, 1700, 'V01-000090');
  _seedInvoice(d, 6, 6, 9, 600, 600, 'V01-000127');
  _seedInvoice(d, 11, 10, 20, 900, 900, 'V02-000044');
  for (final p in [(1, 500.0, '000411', 'Emirates NBD', 20), (8, 500.0, '008821', 'Mashreq', 12), (9, 1500.0, '009902', 'ADCB', 30)]) {
    d.pdcs.add({
      'id': d.nextId('pdc'), 'partner_id': p.$1, 'van': d.partners[p.$1]!.van, 'check_no': p.$3, 'bank': p.$4,
      'check_date': addDays(today(), p.$5), 'amount': p.$2, 'state': 'pending', 'day': today(),
    });
  }
}

J _loadOf(Db d, int id, String name, String state, int daysAgo, List<(int, int, double)> lines) => {
      'id': id, 'name': name, 'date': iso(utcNow().subtract(Duration(days: daysAgo))), 'state': state, 'note': '',
      'lines': [for (final l in lines) {'product_id': l.$1, 'uom_id': l.$2, 'qty': l.$3}],
    };

void _seedVans(Db d) {
  final a = Van(1, 'Van 01 - Ahmed', 'VAN-01', 21, 'WH/Van-01', 2, true, true, 'V01');
  final b = Van(2, 'Van 02 - Bilal', 'VAN-02', 22, 'WH/Van-02', 2, false, false, 'V02');
  d.vans[a.code] = a;
  d.vans[b.code] = b;
  for (var i = 0; i < _ahmedStock.length; i++) {
    a.stock[i + 1] = _ahmedStock[i].toDouble();
    b.stock[i + 1] = (_ahmedStock[i] * 0.4).floorToDouble();
  }
  a.loads.addAll([
    _loadOf(d, 9, 'WH/INT/0041', 'accepted', 3, [(1, 3, 10), (7, 3, 8), (11, 2, 20), (16, 4, 4), (20, 5, 6), (21, 2, 8)]),
    _loadOf(d, 12, 'WH/INT/0045', 'pending', 0,
        [(1, 3, 10), (3, 3, 4), (4, 2, 12), (7, 3, 6), (8, 3, 4), (11, 2, 15), (13, 3, 2), (16, 4, 3), (19, 2, 10), (20, 5, 5)]),
  ]);
  b.loads.add(_loadOf(d, 10, 'WH/INT/0043', 'accepted', 2, [(1, 3, 5), (7, 3, 4), (11, 2, 10)]));
}

Db seedDb() {
  final d = Db();
  _seedProducts(d);
  _seedVans(d);
  _seedPartners(d);
  return d;
}

// ============================================================================
// 4. Configuration block
// ============================================================================

J configFor(Van van) => {
      'company': {
        'name': 'Gulf Fresh Distribution LLC', 'vat': '100234567800003', 'vat_label': 'TRN', 'street': 'Warehouse 14, Al Quoz Industrial Area 3',
        'city': 'Dubai, UAE', 'phone': '+971 4 555 0142', 'email': 'sales@gulffresh.example', 'logo_url': '$apiPrefix/company/logo',
        'currency': {'symbol': 'AED', 'position': 'after', 'decimals': 2, 'code': 'AED'},
      },
      'features': {
        'allow_unplanned': van.allowUnplanned, 'allow_new_customers': van.allowNew, 'allow_booking': true, 'allow_price_edit': false,
        'max_discount_pct': 5.0, 'price_tolerance_pct': priceTolerancePct, 'require_signature_on_sale': false, 'require_signature_on_load': true,
        'allow_returns': true, 'return_requires_photo_for_damage': true, 'allow_credit_sales': true, 'show_cost': false,
      },
      'geofence': {'enforce': true, 'radius_m': 100, 'max_accuracy_m': 50, 'allow_override_reason': true},
      'credit': {'default_mode': 'soft', 'block_when_overdue_days': 0},
      'payment_modes': paymentModes,
      'return_reasons': returnReasons,
      'no_sale_reasons': [
        {'id': 1, 'name': 'Shop closed'}, {'id': 2, 'name': 'Enough stock'}, {'id': 3, 'name': 'Owner not available'},
        {'id': 4, 'name': 'Cash problem'}, {'id': 5, 'name': 'Competitor price'},
      ],
      'receipt': {
        'paper_mm': 58, 'copies': 1, 'header': ['Gulf Fresh Distribution LLC', 'Dubai, UAE  TRN 100234567800003'],
        'footer': ['Thank you for your business', 'شكرا لتعاملكم معنا'], 'show_tax_column': true, 'show_balance': true, 'qr': 'verify',
        'language': 'auto', 'print_mode': 'raster',
      },
      'settlement': {'enforce_empty_van': false, 'cash_tolerance': 1.0, 'stock_tolerance_pct': 0.0, 'require_count': true},
      'tracking': {
        'mode': 'on_shift', 'interval_moving_s': 30, 'interval_idle_s': 300, 'distance_filter_m': 25, 'low_battery_pct': 20, 'work_start': 7.0,
        'work_end': 19.0, 'batch_size': 100,
        'privacy_text': 'Your location is recorded only during your working hours (07:00-19:00) to plan routes and prove visits.',
      },
      'sync': {'poll_interval_s': 120, 'photo_max_px': 1600, 'photo_quality': 70, 'plan_days': planDays},
      'map': {'tile_url': 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', 'attribution': '© OpenStreetMap contributors'},
      'firebase': {'api_key': '', 'project_id': '', 'android_app_id': '', 'ios_app_id': '', 'sender_id': ''},
    };

const paymentModes = <J>[
  {'id': 1, 'code': 'cash', 'name': 'Cash', 'type': 'cash', 'requires_reference': false, 'requires_photo': false},
  {'id': 2, 'code': 'digital', 'name': 'Digital / QR', 'type': 'digital', 'requires_reference': true, 'requires_photo': false},
  {'id': 3, 'code': 'pdc', 'name': 'Post-dated check', 'type': 'pdc', 'requires_reference': true, 'requires_photo': true},
  {'id': 4, 'code': 'credit', 'name': 'On credit', 'type': 'credit', 'requires_reference': false, 'requires_photo': false},
];
const returnReasons = <J>[
  {'id': 1, 'name': 'Damaged', 'condition': 'damaged', 'requires_photo': true},
  {'id': 2, 'name': 'Expired', 'condition': 'expired', 'requires_photo': false},
  {'id': 3, 'name': 'Wrong item', 'condition': 'resellable', 'requires_photo': false},
  {'id': 4, 'name': 'Customer rejected', 'condition': 'resellable', 'requires_photo': false},
];

// ============================================================================
// 5. Business helpers (pricing, flags, plan, summary)
// ============================================================================

/// Context of one sync call / op.
class Ctx {
  final Van van;
  final String deviceId, host, lang;
  DateTime time = utcNow();
  Ctx(this.van, this.deviceId, this.host, this.lang);
  String get day => dubaiDay(time);
  String get verifyBase => 'http://$host/vs/verify/';
}

Partner partnerFor(Ctx c, int id) {
  final p = db.partners[id];
  if (p == null || p.van != c.van.code) throw Reject('not_found', 'Unknown partner $id');
  return p;
}

J productFor(int id) => db.products[id] ?? (throw Reject('not_found', 'Unknown product $id'));
J uomOf(J prod, int uomId) => (prod['uoms'] as List).cast<J>().firstWhere((u) => u['id'] == uomId,
    orElse: () => throw Reject('not_found', 'Unknown UoM $uomId for product ${prod['id']}'));
J modeFor(int id) => paymentModes.firstWhere((m) => m['id'] == id, orElse: () => throw Reject('not_found', 'Unknown payment mode $id'));

void ensureOpen(Ctx c) {
  if (db.settlementFor(c.van, c.day) != null) throw Reject('settlement_closed', tr(c.lang, 'settlement_closed'));
}

/// Pricelist price for a line, per line UoM.
double expectedPrice(Partner p, Ln l) {
  final pl = db.pricelists.firstWhere((x) => x['id'] == p.data['pricelist_id'], orElse: () => db.pricelists.first);
  final tiers = (pl['tiers'] as Map)['${l.pid}'] as List?;
  var unit = (l.prod['list_price'] as num).toDouble();
  if (tiers != null) {
    unit = (tiers.first[1] as num).toDouble();
    for (final t in tiers) {
      if (l.baseQty >= (t[0] as num)) unit = (t[1] as num).toDouble();
    }
  }
  return unit * l.factor;
}

double haversineM(double lat1, double lng1, double lat2, double lng2) {
  double rad(double d) => d * pi / 180;
  final a = pow(sin(rad(lat2 - lat1) / 2), 2) + cos(rad(lat1)) * cos(rad(lat2)) * pow(sin(rad(lng2 - lng1) / 2), 2);
  return 12742000 * asin(sqrt(a));
}

List<String> commonFlags(Ctx c, J p, Partner partner) {
  final f = <String>[];
  final visit = db.visits[p['visit_uuid']];
  if (visit != null) {
    if (visit['in_geofence'] == false) f.add('outside_geofence');
  } else if (p['lat'] is num && p['lng'] is num && partner.data['geofence_radius_m'] != null) {
    final dist = haversineM((p['lat'] as num).toDouble(), (p['lng'] as num).toDouble(), partner.data['latitude'], partner.data['longitude']);
    if (dist > (partner.data['geofence_radius_m'] as int)) f.add('outside_geofence');
  }
  if (utcNow().difference(c.time).inHours >= 12) f.add('late_sync');
  return f;
}

List<Ln> parseLines(List raw, {bool allowDiscount = true}) {
  if (raw.isEmpty) invalid('lines must not be empty');
  return [
    for (final r in raw)
      () {
        final m = mapOf(r, 'line');
        final prod = productFor(reqInt(m, 'product_id'));
        final uom = uomOf(prod, reqInt(m, 'uom_id'));
        final qty = reqNum(m, 'qty');
        if (qty <= 0) invalid('qty must be positive');
        final price = reqNum(m, 'unit_price');
        if (price < 0) invalid('unit_price must not be negative');
        final taxIds = [for (final t in listOf(m['tax_ids'] ?? [], 'tax_ids')) t as int];
        return Ln(prod, uom, m, qty, price, allowDiscount ? optNum(m, 'discount_pct') : 0, taxIds);
      }(),
  ];
}

J totalsOf(List<Ln> ls) => {
      'untaxed': r2(ls.fold(0.0, (s, l) => s + l.untaxed)),
      'tax': r2(ls.fold(0.0, (s, l) => s + l.tax)),
      'total': r2(ls.fold(0.0, (s, l) => s + l.total)),
    };

List<J> buildPlan(Van van) {
  final t = today();
  final out = <J>[];
  for (var i = 0; i < planDays; i++) {
    final day = addDays(t, i), wd = weekdayOf(day);
    final visits = <J>[];
    if (wd != 6) {
      // Sunday is a rest day
      for (final p in db.partnersOf(van.code)) {
        for (final r in (p.data['routes'] as List).cast<J>()) {
          if ((r['weekdays'] as List).contains(wd)) {
            final done = i == 0 && db.visits.values.any((v) => v['partner_id'] == p.id && v['van'] == van.code && v['ended_day'] == t);
            visits.add({'partner_id': p.id, 'sequence': r['sequence'], 'route_id': r['route_id'], 'done': done});
          }
        }
      }
      visits.sort((a, b) => a['route_id'] != b['route_id'] ? (a['route_id'] as int).compareTo(b['route_id']) : (a['sequence'] as int).compareTo(b['sequence']));
    }
    out.add({'date': day, 'visits': visits});
  }
  return out;
}

J settlementPublic(Van van) {
  if (van.settlements.isEmpty) {
    return {'state': 'none', 'date': today(), 'name': '', 'note': '', 'expected_cash': 0.0, 'variance_cash': 0.0, 'lines': <J>[]};
  }
  final s = van.settlements.last;
  return {for (final k in ['state', 'date', 'name', 'note', 'expected_cash', 'variance_cash', 'lines']) k: s[k]};
}

J summaryFor(Van van) {
  final t = today();
  final mine = db.docs.values.where((d) => d['van'] == van.code && d['day'] == t);
  final cash = db.ledger.where((e) => e['van'] == van.code && e['day'] == t && e['kind'] != 'refund');
  return {
    'date': t,
    'orders': mine.where((d) => d['type'] == 'sale' || d['type'] == 'booking').length,
    'sales_total': r2(mine.where((d) => d['type'] == 'sale').fold(0.0, (s, d) => s + (d['totals']['total'] as double))),
    'cash_collected': r2(cash.fold(0.0, (s, e) => s + (e['amount'] as double))),
    'visits_done': db.visits.values.where((v) => v['van'] == van.code && v['ended_day'] == t).length,
    'visits_planned': (buildPlan(van).first['visits'] as List).length,
  };
}

// ============================================================================
// 6. Sync operations
// ============================================================================

typedef OpHandler = J Function(Ctx c, J p);

final Map<String, OpHandler> opHandlers = {
  'visit_start': opVisitStart,
  'visit_end': opVisitEnd,
  'van_sale': (c, p) => opSale(c, p, booking: false),
  'order_booking': (c, p) => opSale(c, p, booking: true),
  'return': opReturn,
  'payment': opPayment,
  'load_accept': opLoadAccept,
  'settlement_submit': opSettlementSubmit,
  'customer_create': opCustomerCreate,
};

J opVisitStart(Ctx c, J p) {
  final vu = reqStr(p, 'visit_uuid');
  final partner = partnerFor(c, reqInt(p, 'partner_id'));
  final known = db.visits[vu];
  if (known != null) return {'visit_id': known['id']};
  final planned = p['planned'] == true;
  if (!planned && !c.van.allowUnplanned) throw Reject('not_allowed', 'Unplanned visits are not allowed for this van');
  final id = db.nextId('visit');
  db.visits[vu] = {
    'id': id, 'uuid': vu, 'van': c.van.code, 'partner_id': partner.id, 'planned': planned, 'started_at': iso(c.time), 'started_day': c.day,
    'lat': p['lat'], 'lng': p['lng'], 'accuracy': p['accuracy'], 'distance_m': p['distance_m'], 'in_geofence': p['in_geofence'],
    'override_reason': p['override_reason'], 'ended_day': null, 'outcome': null,
  };
  partner.lastVisit = c.day;
  partner.touch();
  return {'visit_id': id};
}

J opVisitEnd(Ctx c, J p) {
  final v = db.visits[reqStr(p, 'visit_uuid')];
  if (v == null || v['van'] != c.van.code) throw Reject('not_found', 'Unknown visit');
  final outcome = reqStr(p, 'outcome');
  if (!['sale', 'no_sale', 'skipped', 'closed'].contains(outcome)) invalid('Unknown outcome "$outcome"');
  final rid = p['no_sale_reason_id'];
  if (rid != null && !(configFor(c.van)['no_sale_reasons'] as List).any((r) => r['id'] == rid)) throw Reject('not_found', 'Unknown no_sale_reason_id');
  v..['ended_day'] = c.day..['ended_at'] = iso(c.time)..['outcome'] = outcome..['no_sale_reason_id'] = rid..['note'] = p['note'];
  final partner = db.partners[v['partner_id']];
  partner?.lastVisit = c.day;
  partner?.touch();
  return {};
}

/// Registers the money side of cash/digital/pdc payments of a sale. Returns the receipt payment rows.
({List<J> rows, double applied, double excess}) registerSalePayments(Ctx c, Partner partner, List<J> pays, double total) {
  final rows = <J>[];
  var paid = 0.0;
  for (final p in pays) {
    final mode = modeFor(reqInt(p, 'mode_id'));
    final amount = reqNum(p, 'amount');
    final row = <String, dynamic>{'mode_id': mode['id'], 'code': mode['code'], 'name': mode['name'], 'type': mode['type'], 'amount': amount, 'reference': p['reference']};
    switch (mode['type']) {
      case 'cash' || 'digital':
        paid += amount;
        row['payment_id'] = db.nextId('pay');
        if (mode['type'] == 'cash') db.ledger.add({'van': c.van.code, 'day': c.day, 'kind': 'sale_cash', 'amount': amount});
      case 'pdc':
        row['pdc_id'] = storePdc(c, partner, amount, p);
        row['pending'] = true;
    }
    rows.add(row);
  }
  final applied = r2(min(total, paid));
  return (rows: rows, applied: applied, excess: r2(paid - applied));
}

int storePdc(Ctx c, Partner partner, double amount, J payload) {
  final pdc = mapOf(payload['pdc'], 'pdc');
  final id = db.nextId('pdc');
  db.pdcs.add({
    'id': id, 'partner_id': partner.id, 'van': c.van.code, 'check_no': reqStr(pdc, 'check_no'), 'bank': pdc['bank'], 'check_date': pdc['check_date'],
    'amount': amount, 'state': 'pending', 'day': c.day,
  });
  return id;
}

J opSale(Ctx c, J p, {required bool booking}) {
  final partner = partnerFor(c, reqInt(p, 'partner_id'));
  final orderUuid = reqStr(p, 'order_uuid');
  final receiptNo = reqStr(p, 'receipt_no');
  final lines = parseLines(listOf(p['lines'], 'lines'));
  final pays = booking ? <J>[] : [for (final x in listOf(p['payments'] ?? [], 'payments')) mapOf(x, 'payment')];
  for (final x in pays) {
    final mode = modeFor(reqInt(x, 'mode_id'));
    if (reqNum(x, 'amount') <= 0) invalid('payment amount must be positive');
    if (mode['type'] == 'pdc') {
      reqStr(mapOf(x['pdc'], 'pdc'), 'check_no');
    }
  }
  ensureOpen(c);
  final totals = totalsOf(lines);
  final total = totals['total'] as double;
  final flags = commonFlags(c, p, partner);
  if (partner.data['blocked'] == true) flags.add('blocked_customer');
  for (final l in lines) {
    final exp = expectedPrice(partner, l);
    if (exp > 0 && (l.price - exp).abs() / exp * 100 > priceTolerancePct + 1e-9) {
      flags.add('price_mismatch');
      break;
    }
  }
  final docId = db.nextId('doc');
  final token = randHex(10);
  final doc = <String, dynamic>{
    'id': docId, 'type': booking ? 'booking' : 'sale', 'van': c.van.code, 'partner_id': partner.id, 'receipt_no': receiptNo, 'uuid': orderUuid,
    'date': iso(c.time), 'day': c.day, 'token': token, 'lines': lines.map((l) => l.toJson()).toList(), 'totals': totals, 'flags': flags,
    'payments': <J>[], 'invoice_id': null, 'invoice_name': '',
  };
  db.verifyTokens[token] = docId;
  if (booking) {
    final name = 'S${pad(db.nextId('order'), 5)}';
    doc['order_name'] = name;
    doc['balance'] = r2(partner.toJson()['credit']['balance']);
    db.docs[docId] = doc;
    partner.touch();
    return {'order_id': docId, 'order_name': name, 'amount_total': total, 'flags': flags};
  }
  // van sale: stock from the van, posted invoice, payments
  final touched = <int>{};
  for (final l in lines) {
    c.van.stock[l.pid] = (c.van.stock[l.pid] ?? 0) - l.baseQty;
    touched.add(l.pid);
  }
  if (touched.any((id) => c.van.stock[id]! < -1e-9)) flags.add('negative_stock');
  final pr = registerSalePayments(c, partner, pays, total);
  final invId = db.nextId('inv');
  final invName = 'INV/${c.day.substring(0, 4)}/${pad(db.nextId('invname'), 4)}';
  db.invoices[invId] = Inv(invId, partner.id, invName, receiptNo, c.day, addDays(c.day, partner.termDays), total, r2(total - pr.applied));
  partner.unallocated = r2(partner.unallocated + pr.excess);
  final credit = r2(total - pr.applied);
  final pj = partner.toJson()['credit'] as J;
  if (credit > 0 && (partner.mode == 'none' || (pj['exposure'] as double) > partner.limit + 1e-9)) flags.add('credit_exceeded');
  doc..['invoice_id'] = invId..['invoice_name'] = invName..['payments'] = pr.rows..['balance'] = pj['balance'];
  db.docs[docId] = doc;
  partner.touch();
  return {
    'order_id': docId, 'invoice_id': invId, 'invoice_name': invName, 'amount_total': total, 'amount_paid': pr.applied, 'balance': pj['balance'],
    'verify_url': '${c.verifyBase}$token', 'flags': flags,
  };
}

J opReturn(Ctx c, J p) {
  final partner = partnerFor(c, reqInt(p, 'partner_id'));
  final receiptNo = reqStr(p, 'receipt_no');
  final settle = reqStr(p, 'settle');
  if (settle != 'credit_note' && settle != 'cash_refund') invalid('settle must be credit_note or cash_refund');
  if (p['refund_mode_id'] != null) modeFor(reqInt(p, 'refund_mode_id'));
  final rawLines = listOf(p['lines'], 'lines');
  final lines = parseLines(rawLines, allowDiscount: false);
  final conditions = <String>[];
  for (final r in rawLines) {
    final rid = reqInt(mapOf(r, 'line'), 'reason_id');
    final reason = returnReasons.firstWhere((x) => x['id'] == rid, orElse: () => throw Reject('not_found', 'Unknown return reason $rid'));
    conditions.add(reason['condition'] as String);
  }
  Inv? against;
  if (p['invoice_id'] != null) {
    against = db.invoices[reqInt(p, 'invoice_id')];
    if (against == null || against.partnerId != partner.id || against.creditNote) throw Reject('not_found', 'Unknown invoice ${p['invoice_id']}');
  }
  ensureOpen(c);
  final totals = totalsOf(lines);
  final total = totals['total'] as double;
  for (var i = 0; i < lines.length; i++) {
    final target = conditions[i] == 'resellable' ? c.van.stock : c.van.quarantine;
    target[lines[i].pid] = (target[lines[i].pid] ?? 0) + lines[i].baseQty;
  }
  final cnId = db.nextId('inv');
  final cnName = 'RINV/${c.day.substring(0, 4)}/${pad(db.nextId('rinv'), 4)}';
  db.invoices[cnId] = Inv(cnId, partner.id, cnName, receiptNo, c.day, c.day, total, 0, creditNote: true);
  if (settle == 'credit_note') {
    var rest = total;
    if (against != null) {
      final used = min(rest, against.residual);
      against.residual = r2(against.residual - used);
      rest = r2(rest - used);
    }
    partner.unallocated = r2(partner.unallocated + rest);
  } else {
    db.ledger.add({'van': c.van.code, 'day': c.day, 'kind': 'refund', 'amount': total});
  }
  final flags = commonFlags(c, p, partner);
  final docId = db.nextId('doc');
  final token = randHex(10);
  db.verifyTokens[token] = docId;
  db.docs[docId] = {
    'id': docId, 'type': 'return', 'van': c.van.code, 'partner_id': partner.id, 'receipt_no': receiptNo, 'date': iso(c.time), 'day': c.day,
    'token': token, 'lines': lines.map((l) => l.toJson()).toList(), 'totals': totals, 'flags': flags, 'invoice_id': cnId, 'invoice_name': cnName,
    'settle': settle, 'payments': settle == 'cash_refund' ? [{'mode_id': p['refund_mode_id'] ?? 1, 'code': 'cash', 'type': 'cash', 'amount': -total}] : <J>[],
    'balance': (partner.toJson()['credit'] as J)['balance'],
  };
  partner.touch();
  return {'return_id': docId, 'credit_note_id': cnId, 'credit_note_name': cnName, 'amount_total': total, 'flags': flags};
}

J opPayment(Ctx c, J p) {
  final partner = partnerFor(c, reqInt(p, 'partner_id'));
  final mode = modeFor(reqInt(p, 'mode_id'));
  final amount = reqNum(p, 'amount');
  if (amount <= 0) invalid('amount must be positive');
  reqStr(p, 'receipt_no');
  if (mode['type'] == 'credit') invalid('A collection cannot use the credit mode');
  final alloc = <(Inv, double)>[];
  if (p['allocate'] != null) {
    var sum = 0.0;
    for (final a in listOf(p['allocate'], 'allocate')) {
      final m = mapOf(a, 'allocate line');
      final inv = db.invoices[reqInt(m, 'invoice_id')];
      if (inv == null || inv.partnerId != partner.id || inv.creditNote) throw Reject('not_found', 'Unknown invoice ${m['invoice_id']}');
      final amt = reqNum(m, 'amount');
      if (amt <= 0) invalid('allocation amounts must be positive');
      sum += amt;
      alloc.add((inv, amt));
    }
    if (sum > amount + 0.005) invalid('allocated amounts exceed the payment');
  }
  if (mode['type'] == 'pdc') reqStr(mapOf(p['pdc'], 'pdc'), 'check_no');
  ensureOpen(c);
  if (mode['type'] == 'pdc') {
    final pdcId = storePdc(c, partner, amount, p);
    partner.touch();
    return {'pdc_id': pdcId, 'allocated': <J>[], 'unallocated': 0.0, 'balance': (partner.toJson()['credit'] as J)['balance']};
  }
  final paymentId = db.nextId('pay');
  if (mode['type'] == 'cash') db.ledger.add({'van': c.van.code, 'day': c.day, 'kind': 'collection', 'amount': amount});
  final allocated = <J>[];
  var left = amount;
  void apply(Inv inv, double want) {
    final amt = r2(min(min(want, inv.residual), left));
    if (amt <= 0) return;
    inv.residual = r2(inv.residual - amt);
    left = r2(left - amt);
    allocated.add({'invoice_id': inv.id, 'amount': amt});
  }

  if (p['allocate'] != null) {
    for (final a in alloc) {
      apply(a.$1, a.$2);
    }
  } else {
    for (final inv in db.openInvoices(partner.id).toList()) {
      apply(inv, left);
    }
  }
  partner.unallocated = r2(partner.unallocated + left);
  partner.touch();
  return {'payment_id': paymentId, 'allocated': allocated, 'unallocated': left, 'balance': (partner.toJson()['credit'] as J)['balance']};
}

J opLoadAccept(Ctx c, J p) {
  final id = reqInt(p, 'load_id');
  final load = c.van.loads.where((l) => l['id'] == id).firstOrNull;
  if (load == null) throw Reject('not_found', 'Unknown load $id');
  final received = <String, double>{};
  final baseQty = <int, double>{};
  for (final r in listOf(p['lines'], 'lines')) {
    final m = mapOf(r, 'line');
    final prod = productFor(reqInt(m, 'product_id'));
    final uom = uomOf(prod, reqInt(m, 'uom_id'));
    final q = reqNum(m, 'qty_received');
    if (q < 0) invalid('qty_received must not be negative');
    final k = '${prod['id']}:${uom['id']}';
    received[k] = (received[k] ?? 0) + q;
    baseQty[prod['id'] as int] = (baseQty[prod['id']] ?? 0) + q * (uom['factor'] as num);
  }
  if (load['state'] != 'pending') throw Reject('conflict', 'Load ${load['name']} is already ${load['state']}', 'conflict');
  final expected = <String, double>{
    for (final l in (load['lines'] as List).cast<J>()) '${l['product_id']}:${l['uom_id']}': (l['qty'] as num).toDouble(),
  };
  final ok = expected.length == received.length && expected.entries.every((e) => (received[e.key] ?? -1) == e.value);
  load..['state'] = ok ? 'accepted' : 'disputed'..['note'] = p['note'] ?? ''..['received_lines'] = p['lines'];
  // DECISION: stock is added only for an accepted load; a disputed load waits for the supervisor.
  if (ok) {
    baseQty.forEach((pid, q) => c.van.stock[pid] = (c.van.stock[pid] ?? 0) + q);
  }
  return {'state': load['state']};
}

J opSettlementSubmit(Ctx c, J p) {
  reqStr(p, 'settlement_uuid');
  final date = reqStr(p, 'date');
  if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(date)) invalid('date must be YYYY-MM-DD');
  final counts = [for (final x in listOf(p['counts'] ?? [], 'counts')) mapOf(x, 'count')];
  for (final x in counts) {
    productFor(reqInt(x, 'product_id'));
    reqNum(x, 'qty');
  }
  final handover = reqNum(mapOf(p['cash'], 'cash'), 'handover_amount');
  if (db.settlementFor(c.van, date) != null) throw Reject('settlement_closed', tr(c.lang, 'settlement_closed'));
  final expected = r2(db.ledger.where((e) => e['van'] == c.van.code && e['day'] == date).fold(0.0, (s, e) => s + (e['kind'] == 'refund' ? -1 : 1) * (e['amount'] as double)));
  final lines = <J>[];
  for (final x in counts) {
    final pid = x['product_id'] as int, counted = (x['qty'] as num).toDouble(), exp = c.van.stock[pid] ?? 0;
    if ((counted - exp).abs() > 1e-9) {
      lines.add({'product_id': pid, 'product_name': db.products[pid]!['name'], 'expected': exp, 'counted': counted, 'variance': r2(counted - exp)});
    }
  }
  final id = db.nextId('settlement');
  final s = <String, dynamic>{
    'id': id, 'state': 'submitted', 'date': date, 'name': 'SETT/${date.substring(0, 4)}/${pad(id, 4)}', 'note': p['note'] ?? '', 'expected_cash': expected,
    'variance_cash': r2(handover - expected), 'handover_amount': handover, 'lines': lines, 'submitted_at': iso(c.time),
  };
  c.van.settlements.add(s);
  return {'settlement_id': id, 'name': s['name'], 'expected_cash': expected, 'variance_cash': s['variance_cash'], 'stock_variance_lines': lines};
}

J opCustomerCreate(Ctx c, J p) {
  final cu = reqStr(p, 'customer_uuid');
  final name = reqStr(p, 'name');
  reqNum(p, 'lat');
  reqNum(p, 'lng');
  if (!c.van.allowNew) throw Reject('not_allowed', tr(c.lang, 'new_customer'));
  final known = db.customersByUuid[cu];
  if (known != null) return {'partner_id': known};
  final id = db.nextId('partner');
  _addPartner(db, id, c.van.code, name, p['street'] as String? ?? '', p['city'] as String? ?? 'Dubai', p['phone'] as String? ?? '',
      (p['lat'] as num).toDouble(), (p['lng'] as num).toDouble(),
      pricelist: c.van.pricelistId, mode: 'none', email: p['email'] as String? ?? '', tags: ['New customer', 'Pending approval']);
  db.customersByUuid[cu] = id;
  return {'partner_id': id};
}

// ----------------------------------------------------------------------------
// Op runner (ordering, idempotency, local_seq)
// ----------------------------------------------------------------------------

J runOp(Ctx c, Object? raw) {
  J res(String status, {String? code, String? message, J? data, Object? uuid}) =>
      {'uuid': uuid, 'status': status, 'code': code, 'message': message, 'data': data ?? <String, dynamic>{}};
  if (raw is! Map) return res('rejected', code: 'invalid_payload', message: 'op must be an object');
  final op = raw.cast<String, dynamic>();
  final uuid = op['uuid'];
  if (uuid is! String || uuid.isEmpty) return res('rejected', code: 'invalid_payload', message: 'op.uuid is required');
  final prior = db.opResults[uuid];
  if (prior != null && prior['status'] == 'applied') return res('duplicate', data: prior['data'] as J, uuid: uuid);
  final seq = op['local_seq'];
  final last = db.devices[c.deviceId] ?? 0;
  if (seq is! int) return res('rejected', code: 'invalid_payload', message: 'op.local_seq must be an integer', uuid: uuid);
  // A previously rejected uuid may be re-sent (its seq is already counted); a new uuid must strictly increase.
  if (prior == null && seq <= last) {
    return res('rejected', code: 'invalid_payload', message: 'local_seq $seq is not greater than the last seen ($last)', uuid: uuid);
  }
  db.devices[c.deviceId] = max(last, seq);
  final handler = opHandlers[op['type']];
  if (handler == null) {
    return res('rejected', code: 'invalid_payload', message: 'Unknown op type "${op['type']}"', uuid: uuid);
  }
  c.time = parseUtc(op['device_time']);
  try {
    final data = handler(c, mapOf(op['payload'], 'payload'));
    db.opResults[uuid] = {'status': 'applied', 'data': data};
    return res('applied', data: data, uuid: uuid);
  } on Reject catch (e) {
    db.opResults[uuid] = {'status': e.status};
    return res(e.status, code: e.code, message: e.message, uuid: uuid);
  } catch (e) {
    db.opResults[uuid] = {'status': 'rejected'};
    return res('rejected', code: 'invalid_payload', message: 'Malformed payload: $e', uuid: uuid);
  }
}

// ----------------------------------------------------------------------------
// POST /sync
// ----------------------------------------------------------------------------

J syncAnswer(Session s, J body, String host, String lang) {
  final van = db.vans[s.user.vanCode]!;
  final deviceId = body['device_id'] is String ? body['device_id'] as String : s.deviceId;
  final ops = listOf(body['ops'] ?? [], 'ops');
  if (ops.length > 100) throw ApiError(400, 'bad_request', 'At most 100 ops per call');
  final c = Ctx(van, deviceId, host, lang);
  final results = [for (final op in ops) runOp(c, op)];
  final now = utcNow(), serverTime = iso(now), cursor = body['cursor'] is String ? body['cursor'] as String : null;
  final full = body['include_master'] == true || cursor == null, cur = cursor ?? '';
  bool changed(J rec) => full || (rec['updated_at'] as String).compareTo(cur) >= 0;

  final plan = buildPlan(van);
  final alwaysIds = <int>{
    for (final d in plan.take(2)) for (final v in d['visits'] as List) v['partner_id'] as int,
  };
  final partners = db.partnersOf(van.code).where((p) => !_removed(p.id) && (full || alwaysIds.contains(p.id) || p.updatedAt.compareTo(cur) >= 0));
  final removed = full ? <int>[] : [for (final r in db.removedPartners) if (r['van'] == van.code && (r['at'] as String).compareTo(cur) >= 0) r['id'] as int];
  final deleted = full ? <int>[] : [for (final r in db.deletedProducts) if ((r['at'] as String).compareTo(cur) >= 0) r['id'] as int];
  return {
    'server_time': serverTime, 'cursor': serverTime, 'results': results,
    'partners': partners.map((p) => p.toJson()).toList(), 'removed_partner_ids': removed,
    'products': db.products.values.where((p) => p['active'] == true && changed(p)).toList(), 'deleted_product_ids': deleted,
    'taxes': db.taxes.values.toList(), 'fiscal_positions': db.fiscalPositions, 'pricelists': db.pricelists, 'plan': plan,
    'loads': van.loads, 'van_stock': [for (final e in van.stock.entries) {'product_id': e.key, 'qty': e.value}], 'van_stock_at': serverTime,
    'settlement': settlementPublic(van), 'summary': summaryFor(van), 'last_local_seq': db.devices[deviceId] ?? 0,
  };
}

bool _removed(int partnerId) => db.removedPartners.any((r) => r['id'] == partnerId);

// ============================================================================
// 7. Generated binaries: PNG images and PDF documents
// ============================================================================

const _glyphs = <String, List<int>>{
  'A': [14, 17, 17, 31, 17, 17, 17], 'B': [30, 17, 17, 30, 17, 17, 30], 'C': [14, 17, 16, 16, 16, 17, 14], 'D': [30, 17, 17, 17, 17, 17, 30],
  'E': [31, 16, 16, 30, 16, 16, 31], 'F': [31, 16, 16, 30, 16, 16, 16], 'G': [14, 17, 16, 23, 17, 17, 15], 'H': [17, 17, 17, 31, 17, 17, 17],
  'I': [14, 4, 4, 4, 4, 4, 14], 'J': [7, 2, 2, 2, 2, 18, 12], 'K': [17, 18, 20, 24, 20, 18, 17], 'L': [16, 16, 16, 16, 16, 16, 31],
  'M': [17, 27, 21, 21, 17, 17, 17], 'N': [17, 17, 25, 21, 19, 17, 17], 'O': [14, 17, 17, 17, 17, 17, 14], 'P': [30, 17, 17, 30, 16, 16, 16],
  'Q': [14, 17, 17, 17, 21, 18, 13], 'R': [30, 17, 17, 30, 20, 18, 17], 'S': [15, 16, 16, 14, 1, 1, 30], 'T': [31, 4, 4, 4, 4, 4, 4],
  'U': [17, 17, 17, 17, 17, 17, 14], 'V': [17, 17, 17, 17, 17, 10, 4], 'W': [17, 17, 17, 21, 21, 21, 10], 'X': [17, 17, 10, 4, 10, 17, 17],
  'Y': [17, 17, 10, 4, 4, 4, 4], 'Z': [31, 1, 2, 4, 8, 16, 31],
};

final _crcTable = List<int>.generate(256, (n) {
  var c = n;
  for (var k = 0; k < 8; k++) {
    c = (c & 1) != 0 ? 0xEDB88320 ^ (c >> 1) : c >> 1;
  }
  return c;
});
int _crc32(List<int> data) {
  var c = 0xFFFFFFFF;
  for (final b in data) {
    c = _crcTable[(c ^ b) & 0xFF] ^ (c >> 8);
  }
  return c ^ 0xFFFFFFFF;
}

List<int> _be32(int v) => [(v >> 24) & 255, (v >> 16) & 255, (v >> 8) & 255, v & 255];

/// Minimal PNG (RGB, zlib "stored" blocks, no compression). [px] returns an RGB triple per pixel.
Uint8List makePng(int w, int h, List<int> Function(int x, int y) px) {
  final raw = BytesBuilder();
  for (var y = 0; y < h; y++) {
    raw.addByte(0);
    for (var x = 0; x < w; x++) {
      raw.add(px(x, y));
    }
  }
  final data = raw.toBytes();
  final z = BytesBuilder()..add([0x78, 0x01]);
  for (var i = 0; i < data.length; i += 65535) {
    final end = min(i + 65535, data.length), n = end - i;
    z..addByte(end == data.length ? 1 : 0)..add([n & 255, n >> 8, ~n & 255, (~n >> 8) & 255])..add(data.sublist(i, end));
  }
  var a = 1, b = 0;
  for (final v in data) {
    a = (a + v) % 65521;
    b = (b + a) % 65521;
  }
  z.add(_be32((b << 16) | a));
  final out = BytesBuilder()..add([137, 80, 78, 71, 13, 10, 26, 10]);
  void chunk(String type, List<int> body) {
    final t = type.codeUnits;
    out..add(_be32(body.length))..add(t)..add(body)..add(_be32(_crc32([...t, ...body])));
  }

  chunk('IHDR', [..._be32(w), ..._be32(h), 8, 2, 0, 0, 0]);
  chunk('IDAT', z.toBytes());
  chunk('IEND', []);
  return out.toBytes();
}

/// Colored background with big white letters (5x7 font, upper case only).
Uint8List letterPng(String text, int w, int h, List<int> bg, int scale) {
  final chars = text.toUpperCase().split('').where(_glyphs.containsKey).toList();
  final tw = chars.length * 6 * scale - scale, th = 7 * scale;
  final ox = (w - tw) ~/ 2, oy = (h - th) ~/ 2;
  return makePng(w, h, (x, y) {
    final gx = x - ox, gy = y - oy;
    if (gx >= 0 && gy >= 0 && gx < tw && gy < th) {
      final ci = gx ~/ (6 * scale), col = (gx % (6 * scale)) ~/ scale;
      if (ci < chars.length && col < 5 && (_glyphs[chars[ci]]![gy ~/ scale] >> (4 - col)) & 1 == 1) return [255, 255, 255];
    }
    return bg;
  });
}

List<int> _hueRgb(int seed) {
  final h = (seed * 47 % 360) / 60.0;
  final x = 1 - ((h % 2) - 1).abs();
  final (r, g, b) = switch (h.floor()) { 0 => (1.0, x, 0.0), 1 => (x, 1.0, 0.0), 2 => (0.0, 1.0, x), 3 => (0.0, x, 1.0), 4 => (x, 0.0, 1.0), _ => (1.0, 0.0, x) };
  return [(r * 140 + 40).round(), (g * 140 + 40).round(), (b * 140 + 40).round()];
}

/// Hand-written one-page PDF with monospaced text lines.
Uint8List makePdf(List<String> lines, {double w = 595, double h = 842, double size = 9, double margin = 36}) {
  String esc(String s) => s.split('').map((ch) => ch.codeUnitAt(0) > 126 || ch.codeUnitAt(0) < 32 ? '?' : (ch == '(' || ch == ')' || ch == '\\' ? '\\$ch' : ch)).join();
  final content = StringBuffer('BT\n/F1 $size Tf\n${size + 2} TL\n$margin ${h - margin} Td\n');
  for (final l in lines) {
    content.write('(${esc(l)}) Tj T*\n');
  }
  content.write('ET');
  final objs = [
    '<< /Type /Catalog /Pages 2 0 R >>',
    '<< /Type /Pages /Kids [3 0 R] /Count 1 >>',
    '<< /Type /Page /Parent 2 0 R /MediaBox [0 0 $w $h] /Contents 4 0 R /Resources << /Font << /F1 5 0 R >> >> >>',
    '<< /Length ${content.length} >>\nstream\n$content\nendstream',
    '<< /Type /Font /Subtype /Type1 /BaseFont /Courier >>',
  ];
  final out = StringBuffer('%PDF-1.4\n');
  final offsets = <int>[];
  for (var i = 0; i < objs.length; i++) {
    offsets.add(out.length);
    out.write('${i + 1} 0 obj\n${objs[i]}\nendobj\n');
  }
  final xref = out.length;
  out.write('xref\n0 ${objs.length + 1}\n0000000000 65535 f \n');
  for (final o in offsets) {
    out.write('${pad(o, 10)} 00000 n \n');
  }
  out.write('trailer\n<< /Size ${objs.length + 1} /Root 1 0 R >>\nstartxref\n$xref\n%%EOF\n');
  return Uint8List.fromList(latin1.encode(out.toString()));
}

String _fit(String s, int n) => s.length > n ? s.substring(0, n) : s.padRight(n);
String _num(double v, int n) => m2(v).padLeft(n);

List<String> documentLines(J doc, {required bool thermal, required String host}) {
  final partner = db.partners[doc['partner_id']]!;
  final w = thermal ? 40 : 100;
  final title = doc['type'] == 'return' ? 'CREDIT NOTE' : doc['type'] == 'booking' ? 'SALES ORDER' : 'TAX INVOICE';
  final l = <String>[
    'Gulf Fresh Distribution LLC', 'TRN 100234567800003', '', title, 'No: ${doc['invoice_name'] != '' ? doc['invoice_name'] : doc['order_name']}',
    'Receipt: ${doc['receipt_no']}', 'Date: ${doc['date']}', 'Customer: ${partner.data['name']}', if ((partner.data['vat'] as String).isNotEmpty) 'TRN: ${partner.data['vat']}',
    '-' * w,
  ];
  for (final x in (doc['lines'] as List).cast<J>()) {
    final qty = '${x['qty']} ${x['uom']}';
    l.add(thermal
        ? '${_fit(x['name'], w)}\n   $qty x ${m2(x['unit_price'])} = ${m2(x['total'])}'
        : '${_fit(x['name'], 40)} ${_fit(qty, 18)} ${_num(x['unit_price'], 9)} ${_num(x['discount_pct'], 5)}% ${_num(x['tax'], 8)} ${_num(x['total'], 10)}');
  }
  final t = doc['totals'] as J;
  l..add('-' * w)..add('Untaxed: ${m2(t['untaxed'])}   VAT: ${m2(t['tax'])}   TOTAL: ${m2(t['total'])} AED');
  for (final p in (doc['payments'] as List).cast<J>()) {
    l.add('${p['name'] ?? p['code']}${p['pending'] == true ? ' (pending)' : ''}: ${m2((p['amount'] as num).toDouble())}');
  }
  l..add('Customer balance: ${m2((doc['balance'] as num).toDouble())} AED')..add('')..add('Verify: http://$host/vs/verify/${doc['token']}');
  return thermal ? l.expand((s) => s.split('\n')).toList() : l;
}

// ============================================================================
// 8. HTTP layer
// ============================================================================

class Req {
  final HttpRequest raw;
  final J body;
  final List<String> segs;
  Session? session;
  Req(this.raw, this.body, this.segs);
  String get method => raw.method;
  String get host => raw.headers.value('host') ?? 'localhost';
  String get lang => (raw.headers.value('accept-language') ?? 'en').toLowerCase().startsWith('ar') ? 'ar' : 'en';
  Van get van => db.vans[session!.user.vanCode]!;
}

class Resp {
  final int status;
  final String type;
  final List<int> bytes;
  Resp(this.status, this.type, this.bytes);
  factory Resp.json(Object? o, [int status = 200]) => Resp(status, 'application/json; charset=utf-8', utf8.encode(jsonEncode(o)));
  factory Resp.html(String s, [int status = 200]) => Resp(status, 'text/html; charset=utf-8', utf8.encode(s));
}

String _esc(Object? s) => const HtmlEscape(HtmlEscapeMode.element).convert('$s');

Resp verifyPage(String token, String host) {
  final id = db.verifyTokens[token];
  final doc = id == null ? null : db.docs[id];
  const style = 'body{font-family:system-ui,sans-serif;max-width:480px;margin:40px auto;padding:0 16px;color:#222}'
      '.ok{color:#0a7d33}.bad{color:#b3261e}table{width:100%;border-collapse:collapse}td{padding:8px 0;border-bottom:1px solid #ddd}td:last-child{text-align:right}';
  if (doc == null) {
    return Resp.html('<!doctype html><meta charset=utf-8><meta name=viewport content="width=device-width"><title>Not found</title><style>$style</style>'
        '<h1 class=bad>Document not found</h1><p>This verification code is unknown.</p>', 404);
  }
  final partner = db.partners[doc['partner_id']]!;
  final kind = doc['type'] == 'return' ? 'Credit note' : doc['type'] == 'booking' ? 'Order' : 'Invoice';
  return Resp.html('<!doctype html><meta charset=utf-8><meta name=viewport content="width=device-width"><title>$kind verified</title><style>$style</style>'
      '<h1 class=ok>$kind verified</h1><p>This document was issued by Gulf Fresh Distribution LLC (TRN 100234567800003).<br>تم التحقق من المستند</p><table>'
      '<tr><td>Number</td><td>${_esc(doc['invoice_name'] != '' ? doc['invoice_name'] : doc['order_name'])}</td></tr>'
      '<tr><td>Receipt</td><td>${_esc(doc['receipt_no'])}</td></tr><tr><td>Date</td><td>${_esc(doc['date'])}</td></tr>'
      '<tr><td>Customer</td><td>${_esc(partner.data['name'])}</td></tr>'
      '<tr><td>Total</td><td><b>${m2((doc['totals']['total'] as num).toDouble())} AED</b></td></tr></table>');
}

J receiptOf(J doc, String host) {
  final p = db.partners[doc['partner_id']]!;
  return {
    'number': doc['receipt_no'], 'type': doc['type'], 'invoice_name': doc['invoice_name'], 'order_name': doc['order_name'], 'date': doc['date'],
    'partner': {'id': p.id, 'name': p.data['name'], 'ref': p.data['ref'], 'vat': p.data['vat'], 'phone': p.data['phone'], 'street': p.data['street'], 'city': p.data['city']},
    'lines': doc['lines'], 'totals': doc['totals'], 'payments': doc['payments'], 'balance': doc['balance'], 'verify_url': 'http://$host/vs/verify/${doc['token']}',
  };
}

J? _docFor(Req r, String id) {
  final doc = db.docs[int.tryParse(id)];
  return doc != null && doc['van'] == r.van.code ? doc : null;
}

Resp login(Req r) {
  final b = r.body;
  final dev = b['device'] is Map ? (b['device'] as Map).cast<String, dynamic>() : null;
  if (b['login'] is! String || b['password'] is! String || dev == null || dev['id'] is! String) {
    throw ApiError(400, 'bad_request', 'login, password and device.id are required');
  }
  final u = users.where((u) => u.email == b['login'] && u.password == b['password']).firstOrNull;
  if (u == null) throw ApiError(401, 'unauthorized', tr(r.lang, 'bad_credentials'));
  if (!u.salesman) throw ApiError(403, 'not_salesman', tr(r.lang, 'not_salesman'));
  if (u.vanCode == null) throw ApiError(403, 'no_van', tr(r.lang, 'no_van'));
  final s = Session(randHex(16), u, dev['id'] as String, dev);
  sessions[s.token] = s;
  final van = db.vans[u.vanCode]!;
  return Resp.json({'token': s.token, 'user': u.toJson(), 'van': van.toJson(), 'config': configFor(van), 'last_local_seq': db.devices[s.deviceId] ?? 0});
}

Resp tracking(Req r) {
  final pts = listOf(r.body['points'], 'points');
  if (pts.length > 500) throw ApiError(400, 'bad_request', 'At most 500 points per call');
  var acc = 0, dup = 0, rej = 0;
  var moving = true;
  for (final x in pts) {
    if (x is! Map || x['uuid'] is! String || x['lat'] is! num || x['lng'] is! num) {
      rej++;
    } else if (!db.trackingUuids.add(x['uuid'] as String)) {
      dup++;
    } else {
      acc++;
      moving = x['moving'] != false;
      db.tracking.add({...x.cast<String, dynamic>(), 'van': r.van.code});
      if (db.tracking.length > 500) db.tracking.removeAt(0);
    }
  }
  return Resp.json({'accepted': acc, 'duplicates': dup, 'rejected': rej, 'next_interval_s': moving ? 30 : 300});
}

Resp api(Req r) {
  final s = r.segs, m = r.method;
  bool is_(String method, List<String> pat) {
    if (m != method || s.length != pat.length) return false;
    for (var i = 0; i < pat.length; i++) {
      if (pat[i] != '*' && pat[i] != s[i]) return false;
    }
    return true;
  }

  if (is_('GET', ['ping'])) return Resp.json({'ok': true, 'api_version': 1, 'server_time': iso(utcNow())});
  if (is_('POST', ['auth', 'login'])) return login(r);
  final token = RegExp(r'^Bearer (.+)$').firstMatch(r.raw.headers.value('authorization') ?? '')?.group(1);
  r.session = sessions[token];
  if (r.session == null) throw ApiError(401, 'unauthorized', tr(r.lang, 'unauthorized'));
  if (is_('POST', ['auth', 'logout'])) {
    sessions.remove(token);
    return Resp.json({'ok': true});
  }
  if (is_('POST', ['auth', 'push-token'])) {
    r.session!.device['push_token'] = r.body['push_token'];
    return Resp.json({'ok': true});
  }
  if (is_('GET', ['auth', 'me'])) return Resp.json({'user': r.session!.user.toJson(), 'van': r.van.toJson(), 'config': configFor(r.van)});
  if (is_('GET', ['config'])) return Resp.json(configFor(r.van));
  if (is_('POST', ['sync'])) return Resp.json(syncAnswer(r.session!, r.body, r.host, r.lang));
  if (is_('POST', ['tracking', 'batch'])) return tracking(r);
  if (is_('GET', ['products', '*', 'image'])) {
    final prod = db.products[int.tryParse(s[1])];
    if (prod == null) throw ApiError(404, 'not_found', 'Unknown product');
    final initial = (prod['name'] as String).replaceAll(RegExp(r'[^A-Za-z]'), '').substring(0, 1);
    return Resp(200, 'image/png', letterPng(initial, 96, 96, _hueRgb(prod['id'] as int), 8));
  }
  if (is_('GET', ['company', 'logo'])) return Resp(200, 'image/png', letterPng('GF', 200, 100, [18, 92, 74], 12));
  if (m == 'GET' && s.length == 3 && s[0] == 'orders') {
    final doc = _docFor(r, s[1]);
    if (doc == null) throw ApiError(404, 'not_found', 'Unknown order');
    switch (s[2]) {
      case 'receipt':
        return Resp.json(receiptOf(doc, r.host));
      case 'invoice.pdf':
        return Resp(200, 'application/pdf', makePdf(documentLines(doc, thermal: false, host: r.host), size: 7.5, margin: 30));
      case 'receipt.pdf':
        final lines = documentLines(doc, thermal: true, host: r.host);
        return Resp(200, 'application/pdf', makePdf(lines, w: 226, h: max(300, lines.length * 9.0 + 60), size: 7, margin: 12));
    }
  }
  throw ApiError(404, 'not_found', 'No such endpoint: $m /${s.join('/')}');
}

Resp debug(Req r) {
  final s = r.segs;
  final van = r.raw.uri.queryParameters['van'] ?? 'VAN-01';
  switch (s.length > 1 ? s[1] : '') {
    case 'reset':
      db = seedDb();
      if (r.raw.uri.queryParameters['sessions'] == '1') sessions.clear();
      return Resp.json({'ok': true, 'reset': true});
    case 'state':
      final out = {
        'today': today(), 'sessions': sessions.length, 'tracking_points': db.tracking.length, 'tracking_uuids_seen': db.trackingUuids.length,
        'ops_seen': db.opResults.length, 'devices': db.devices, 'counters': db.counters,
        'vans': {
          for (final v in db.vans.values) v.code: {'stock': {for (final e in v.stock.entries) '${e.key}': e.value}, 'quarantine': {for (final e in v.quarantine.entries) '${e.key}': e.value}, 'loads': [for (final l in v.loads) '${l['name']} ${l['state']}'], 'settlements': v.settlements},
        },
        'partners': [for (final p in db.partners.values) {'id': p.id, 'name': p.data['name'], 'van': p.van, 'credit': p.toJson()['credit'], 'unallocated': p.unallocated}],
        'invoices': [for (final i in db.invoices.values) {...i.toJson(), 'partner_id': i.partnerId, 'credit_note': i.creditNote}],
        'docs': [for (final d in db.docs.values) {'id': d['id'], 'type': d['type'], 'name': d['invoice_name'] != '' ? d['invoice_name'] : d['order_name'], 'total': d['totals']['total'], 'flags': d['flags'], 'token': d['token']}],
        'pdcs': db.pdcs, 'ledger': db.ledger, 'visits': db.visits.length,
      };
      return Resp(200, 'application/json; charset=utf-8', utf8.encode(const JsonEncoder.withIndent('  ').convert(out)));
    case 'loads':
      final v = db.vans[van];
      if (v == null) throw ApiError(404, 'not_found', 'Unknown van');
      final rnd = Random();
      final ids = (db.products.keys.toList()..shuffle(rnd)).take(8);
      final lines = [
        for (final id in ids)
          () {
            final uoms = (db.products[id]!['uoms'] as List).cast<J>();
            return {'product_id': id, 'uom_id': uoms[rnd.nextInt(uoms.length)]['id'], 'qty': (5 + rnd.nextInt(30)).toDouble()};
          }(),
      ];
      final id = db.nextId('load');
      final load = {'id': id, 'name': 'WH/INT/${pad(db.nextId('loadname'), 4)}', 'date': iso(utcNow()), 'state': 'pending', 'note': '', 'lines': lines};
      v.loads.add(load);
      return Resp.json(load);
    case 'settlement':
      final v = db.vans[van];
      final state = s.length > 2 ? s[2] : '';
      if (v == null || v.settlements.isEmpty) throw ApiError(404, 'not_found', 'No settlement for $van');
      if (!['approved', 'rejected', 'submitted'].contains(state)) throw ApiError(400, 'bad_request', 'state must be approved|rejected|submitted');
      v.settlements.last..['state'] = state..['note'] = state == 'rejected' ? 'Rejected by supervisor (debug): please recount' : '';
      return Resp.json(settlementPublic(v));
    case 'remove-partner':
      final id = int.tryParse(s.length > 2 ? s[2] : '');
      final p = db.partners[id];
      if (p == null) throw ApiError(404, 'not_found', 'Unknown partner');
      db.removedPartners.add({'id': p.id, 'van': p.van, 'at': iso(utcNow())});
      return Resp.json({'ok': true});
    case 'delete-product':
      final p = db.products[int.tryParse(s.length > 2 ? s[2] : '')];
      if (p == null) throw ApiError(404, 'not_found', 'Unknown product');
      p..['active'] = false..['updated_at'] = iso(utcNow());
      db.deletedProducts.add({'id': p['id'], 'at': iso(utcNow())});
      return Resp.json({'ok': true});
  }
  throw ApiError(404, 'not_found', 'Unknown debug endpoint');
}

Resp route(Req r) {
  final s = r.segs;
  if (s.isEmpty) {
    return Resp.html('<!doctype html><meta charset=utf-8><title>Fake Van Sales server</title><h1>Fake Van Sales server</h1>'
        '<p>Development helper, not part of the app. API base: <code>$apiPrefix</code>. <a href="/_debug/state">/_debug/state</a></p>');
  }
  if (s[0] == '_debug') return debug(r);
  if (s.length == 3 && s[0] == 'vs' && s[1] == 'verify' && r.method == 'GET') return verifyPage(s[2], r.host);
  if (s.length >= 3 && s[0] == 'api' && s[1] == 'vs' && s[2] == 'v1') {
    r.segs.removeRange(0, 3);
    return api(r);
  }
  throw ApiError(404, 'not_found', 'Not found');
}

Future<void> handle(HttpRequest req) async {
  final started = DateTime.now();
  Resp resp;
  try {
    final text = await utf8.decoder.bind(req).join();
    J body = {};
    if (text.trim().isNotEmpty) {
      try {
        final v = jsonDecode(text);
        if (v is Map) body = v.cast<String, dynamic>();
      } on FormatException {
        throw ApiError(400, 'bad_request', 'Body is not valid JSON');
      }
    }
    try {
      resp = route(Req(req, body, req.uri.pathSegments.where((x) => x.isNotEmpty).toList()));
    } on Reject catch (e) {
      throw ApiError(400, 'bad_request', e.message);
    }
  } on ApiError catch (e) {
    resp = Resp.json({'error': {'code': e.code, 'message': e.message}}, e.status);
  } catch (e, st) {
    stderr.writeln('internal error: $e\n$st');
    resp = Resp.json({'error': {'code': 'server_error', 'message': '$e'}}, 500);
  }
  req.response
    ..statusCode = resp.status
    ..headers.contentType = ContentType.parse(resp.type)
    ..contentLength = resp.bytes.length
    ..add(resp.bytes);
  await req.response.close();
  print('${req.method} ${req.uri.path} -> ${resp.status} (${DateTime.now().difference(started).inMilliseconds} ms)');
}

Future<void> main(List<String> args) async {
  var port = 8199, host = '127.0.0.1';
  for (var i = 0; i < args.length; i++) {
    if (args[i] == '--port' && i + 1 < args.length) port = int.parse(args[++i]);
    if (args[i] == '--host' && i + 1 < args.length) host = args[++i];
  }
  if ({8069, 8077, 8078, 8079, 8080, 8187, 8191, 8197}.contains(port)) {
    stderr.writeln('Refusing to use port $port (reserved for other services).');
    exit(2);
  }
  db = seedDb();
  final server = await HttpServer.bind(host, port);
  print('Fake Van Sales server (DEV HELPER) on http://$host:$port$apiPrefix');
  print('Accounts: ahmed@vanco.example / ahmed-pass-1, bilal@vanco.example / bilal-pass-1');
  await for (final req in server) {
    handle(req);
  }
}
