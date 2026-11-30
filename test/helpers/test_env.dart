import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:taqnix_van_sales_app/core/api/api_client.dart';
import 'package:taqnix_van_sales_app/core/db/app_database.dart';
import 'package:taqnix_van_sales_app/core/db/key_value_store.dart';
import 'package:taqnix_van_sales_app/features/customers/data/customer_service.dart';
import 'package:taqnix_van_sales_app/features/ledger/data/ledger_repository.dart';
import 'package:taqnix_van_sales_app/features/loads/data/load_service.dart';
import 'package:taqnix_van_sales_app/features/master/data/master_repository.dart';
import 'package:taqnix_van_sales_app/features/payments/data/collection_service.dart';
import 'package:taqnix_van_sales_app/features/returns/data/returns_service.dart';
import 'package:taqnix_van_sales_app/features/sales/data/sales_service.dart';
import 'package:taqnix_van_sales_app/features/session/models/remote_config.dart';
import 'package:taqnix_van_sales_app/features/settlement/data/day_state.dart';
import 'package:taqnix_van_sales_app/features/settlement/data/settlement_service.dart';
import 'package:taqnix_van_sales_app/features/sync/data/outbox_repository.dart';
import 'package:taqnix_van_sales_app/features/sync/data/sync_engine.dart';
import 'package:taqnix_van_sales_app/features/tracking/data/tracking_repository.dart';
import 'package:taqnix_van_sales_app/features/tracking/data/tracking_uploader.dart';
import 'package:taqnix_van_sales_app/features/visits/data/visit_service.dart';

import 'fake_http.dart';

/// The config used in tests (AED-like currency, geofence on, 5 % max discount, cash/digital/pdc/credit modes).
Map<String, dynamic> sampleConfigJson({Map<String, dynamic>? features, Map<String, dynamic>? geofence, Map<String, dynamic>? credit, Map<String, dynamic>? settlement}) => {
      'company': {
        'name': 'Gulf Fresh Distribution LLC',
        'vat': '100234567800003',
        'vat_label': 'TRN',
        'street': 'Warehouse 4, Al Quoz',
        'city': 'Dubai',
        'phone': '+971 4 000 0000',
        'currency': {'symbol': 'AED', 'position': 'after', 'decimals': 2, 'code': 'AED'},
      },
      'features': {
        'allow_unplanned': true,
        'allow_new_customers': true,
        'allow_booking': true,
        'allow_price_edit': false,
        'max_discount_pct': 5.0,
        'price_tolerance_pct': 1.0,
        'require_signature_on_sale': false,
        'require_signature_on_load': false,
        'allow_returns': true,
        'return_requires_photo_for_damage': true,
        'allow_credit_sales': true,
        ...?features,
      },
      'geofence': {'enforce': true, 'radius_m': 100, 'max_accuracy_m': 50, 'allow_override_reason': true, ...?geofence},
      'credit': {'default_mode': 'soft', 'block_when_overdue_days': 0, ...?credit},
      'payment_modes': [
        {'id': 1, 'code': 'cash', 'name': 'Cash', 'type': 'cash', 'requires_reference': false, 'requires_photo': false},
        {'id': 2, 'code': 'digital', 'name': 'Digital', 'type': 'digital', 'requires_reference': true, 'requires_photo': false},
        {'id': 3, 'code': 'pdc', 'name': 'Post-dated check', 'type': 'pdc', 'requires_reference': true, 'requires_photo': true},
        {'id': 4, 'code': 'credit', 'name': 'On credit', 'type': 'credit', 'requires_reference': false, 'requires_photo': false},
      ],
      'return_reasons': [
        {'id': 1, 'name': 'Damaged', 'condition': 'damaged', 'requires_photo': true},
        {'id': 2, 'name': 'Expired', 'condition': 'expired', 'requires_photo': false},
        {'id': 3, 'name': 'Wrong item', 'condition': 'resellable', 'requires_photo': false},
      ],
      'no_sale_reasons': [
        {'id': 1, 'name': 'Shop closed'},
        {'id': 2, 'name': 'Enough stock'},
      ],
      'receipt': {'paper_mm': 58, 'copies': 1, 'header': ['Fresh to your door'], 'footer': ['Thank you'], 'show_tax_column': true, 'show_balance': true, 'qr': 'verify', 'print_mode': 'raster'},
      'settlement': {'enforce_empty_van': false, 'cash_tolerance': 1.0, 'stock_tolerance_pct': 0.0, 'require_count': true, ...?settlement},
      'tracking': {'mode': 'off'},
      'sync': {'poll_interval_s': 120, 'photo_max_px': 800, 'photo_quality': 60, 'plan_days': 7},
    };

final testVan = {
  'id': 1,
  'name': 'Van 1',
  'code': 'VAN-01',
  'location_id': 12,
  'location_name': 'WH/VAN-01',
  'pricelist_id': 2,
  'allow_unplanned': true,
  'allow_new_customers': true,
  'device_prefix': 'V01',
};

/// Master data of a small van-sales world: 3 outlets, 3 products, VAT 5 %, one pricelist with tiers.
Map<String, dynamic> partnerJson(int id, {String name = 'Al Noor Mini Market', Map<String, dynamic>? extra}) => {
      'id': id,
      'name': name,
      'ref': 'C000$id',
      'phone': '+971 50 000 000$id',
      'street': 'Street $id',
      'city': 'Dubai',
      'vat': '',
      'latitude': 25.2048,
      'longitude': 55.2708,
      'geofence_radius_m': 100,
      'pricelist_id': 2,
      'fiscal_position_id': null,
      'blocked': false,
      'blocked_reason': '',
      'credit': {'limit': 5000.0, 'mode': 'soft', 'balance': 1250.0, 'overdue': 300.0, 'pdc_pending': 500.0, 'exposure': 1750.0},
      'open_invoices': [
        {'id': 31, 'name': 'INV/2026/0031', 'ref': 'V01-000102', 'date': '2026-10-01', 'due': '2026-10-10', 'total': 800.0, 'residual': 450.0},
        {'id': 32, 'name': 'INV/2026/0032', 'ref': 'V01-000110', 'date': '2026-10-20', 'due': '2026-11-20', 'total': 800.0, 'residual': 800.0},
      ],
      'routes': [
        {'route_id': 1, 'sequence': id, 'weekdays': [0, 1, 2, 3, 4, 5]}
      ],
      'last_visit': '2026-10-20',
      'tags': ['Grocery'],
      'updated_at': '2026-10-26T08:00:00Z',
      ...?extra,
    };

Map<String, dynamic> productJson(int id, {String name = 'Sparkling Water 500 ml', double price = 1.25, List<int> taxIds = const [3], String? barcode}) => {
      'id': id,
      'name': name,
      'code': 'P-$id',
      'barcode': barcode ?? '62910030000$id',
      'category_id': 4,
      'category': 'Beverages',
      'uom': {'id': 1, 'name': 'Units'},
      'uoms': [
        {'id': 1, 'name': 'Units', 'factor': 1.0, 'barcode': null},
        {'id': 5, 'name': 'Case of 24', 'factor': 24.0, 'barcode': '1629100300$id'},
      ],
      'list_price': price,
      'tax_ids': taxIds,
      'image_url': '/api/vs/v1/products/$id/image',
      'active': true,
      'updated_at': '2026-10-26T08:00:00Z',
    };

Map<String, dynamic> masterAnswer({
  List<Map<String, dynamic>> results = const [],
  List<Map<String, dynamic>>? partners,
  List<Map<String, dynamic>>? products,
  List<Map<String, dynamic>>? vanStock,
  List<Map<String, dynamic>>? loads,
  String cursor = '2026-10-26T09:00:05Z',
  int lastLocalSeq = 0,
  Map<String, dynamic>? settlement,
  String planDate = '2026-10-26',
}) =>
    {
      'server_time': cursor,
      'cursor': cursor,
      'results': results,
      'partners': partners ?? [partnerJson(7), partnerJson(8, name: 'Palm Convenience'), partnerJson(9, name: 'Marina Fresh Mart')],
      'removed_partner_ids': <int>[],
      'products': products ??
          [
            productJson(9),
            productJson(10, name: 'Orange Juice 1 L', price: 3.0),
            productJson(11, name: 'Rice 5 kg', price: 22.0, taxIds: const []),
          ],
      'deleted_product_ids': <int>[],
      'taxes': [
        {'id': 3, 'name': 'VAT 5%', 'amount': 5.0, 'price_include': false}
      ],
      'fiscal_positions': [
        {'id': 1, 'name': 'Exempt', 'tax_map': {'3': <int>[]}}
      ],
      'pricelists': [
        {
          'id': 2,
          'name': 'Retail',
          'version': 'v1',
          'tiers': {
            '9': [
              [1, 1.25],
              [10, 1.2],
              [100, 1.1]
            ]
          }
        }
      ],
      'plan': [
        {
          'date': planDate,
          'visits': [
            {'partner_id': 7, 'sequence': 1, 'route_id': 1, 'done': false},
            {'partner_id': 8, 'sequence': 2, 'route_id': 1, 'done': false},
            {'partner_id': 9, 'sequence': 3, 'route_id': 1, 'done': false},
          ]
        }
      ],
      'loads': loads ?? <Map<String, dynamic>>[],
      'van_stock': vanStock ??
          [
            {'product_id': 9, 'qty': 240.0},
            {'product_id': 10, 'qty': 50.0},
            {'product_id': 11, 'qty': 0.0},
          ],
      'van_stock_at': cursor,
      'settlement': settlement ?? {'state': 'none', 'date': '2026-10-26', 'name': '', 'note': '', 'expected_cash': 0.0, 'variance_cash': 0.0, 'lines': <dynamic>[]},
      'summary': {'date': '2026-10-26', 'orders': 0, 'sales_total': 0.0, 'cash_collected': 0.0, 'visits_done': 0, 'visits_planned': 3},
      'last_local_seq': lastLocalSeq,
    };

/// Everything a data-layer test needs: in-memory database, repositories, services, fake HTTP and an engine.
class TestEnv {
  TestEnv({DateTime Function()? clock, bool online = true, AppDatabase? database, Map<String, dynamic>? config}) {
    this.clock = clock ?? () => DateTime(2026, 10, 26, 9, 0, 0);
    this.config = RemoteConfig.fromJson(config ?? sampleConfigJson());
    db = database ?? AppDatabase(NativeDatabase.memory());
    kv = KeyValueStore(db);
    outbox = OutboxRepository(db, clock: this.clock);
    master = MasterRepository(db, kv);
    ledger = LedgerRepository(db, master);
    dayState = DayStateRepository(db, kv);
    tracking = TrackingRepository(db);
    http = FakeAdapter();
    final dio = Dio()..httpClientAdapter = http;
    api = ApiClient(ApiSettings.fixed('http://server.test', token: 'tok'), dio: dio);
    this.online = online; // ignore: prefer_initializing_formals
    engine = SyncEngine(
      api: api,
      db: db,
      outbox: outbox,
      master: master,
      ledger: ledger,
      kv: kv,
      deviceId: () => 'device-1',
      isOnline: () => this.online,
      clock: this.clock,
      location: () async => (lat: 25.2, lng: 55.27),
    );
    uploader = TrackingUploader(api: api, repo: tracking, kv: kv);
    visits = VisitService(db, outbox, clock: this.clock);
    sales = SalesService(
        db: db, outbox: outbox, ledger: ledger, dayState: dayState, config: () => this.config, devicePrefix: () => 'V01', clock: this.clock);
    returns = ReturnsService(
        db: db, outbox: outbox, ledger: ledger, dayState: dayState, config: () => this.config, devicePrefix: () => 'V01', clock: this.clock);
    collections = CollectionService(
        db: db, outbox: outbox, ledger: ledger, dayState: dayState, config: () => this.config, devicePrefix: () => 'V01', clock: this.clock);
    loads = LoadService(db: db, outbox: outbox, master: master, clock: this.clock);
    settlement = SettlementService(
        db: db, outbox: outbox, ledger: ledger, master: master, dayState: dayState, config: () => this.config, clock: this.clock);
    customers = CustomerService(db: db, outbox: outbox, master: master, clock: this.clock);
  }

  /// A TestEnv on an existing database (widget tests).
  factory TestEnv.on(AppDatabase db, {DateTime Function()? clock, Map<String, dynamic>? config}) =>
      TestEnv(database: db, clock: clock ?? DateTime.now, config: config);

  late final DateTime Function() clock;
  late final RemoteConfig config;
  late final AppDatabase db;
  late final KeyValueStore kv;
  late final OutboxRepository outbox;
  late final MasterRepository master;
  late final LedgerRepository ledger;
  late final DayStateRepository dayState;
  late final TrackingRepository tracking;
  late final FakeAdapter http;
  late final ApiClient api;
  late final SyncEngine engine;
  late final TrackingUploader uploader;
  late final VisitService visits;
  late final SalesService sales;
  late final ReturnsService returns;
  late final CollectionService collections;
  late final LoadService loads;
  late final SettlementService settlement;
  late final CustomerService customers;
  late bool online;

  /// Answers `POST /sync` with the master data and `applied` for every op that arrives (data per type in [data]).
  void serveSync({Map<String, Map<String, dynamic>> data = const {}, List<Map<String, dynamic>> Function(Map<String, dynamic> body)? results, Map<String, dynamic> Function()? answer}) {
    http.on('POST', '/sync', (req) {
      final body = req.body as Map<String, dynamic>;
      final ops = (body['ops'] as List).cast<Map<String, dynamic>>();
      final r = results != null
          ? results(body)
          : [
              for (final op in ops) {'uuid': op['uuid'], 'status': 'applied', 'code': null, 'message': null, 'data': data[op['type']] ?? <String, dynamic>{}}
            ];
      return FakeResponse.ok({...(answer?.call() ?? masterAnswer()), 'results': r});
    });
  }

  Future<void> initialSync() async {
    serveSync();
    await engine.run(fullRefresh: true);
  }

  Future<void> dispose() async {
    engine.dispose();
    await db.close();
  }
}
