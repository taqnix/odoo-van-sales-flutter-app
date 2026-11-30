import '../../../core/constants/app_config.dart';
import '../../../core/utils/json_utils.dart';
import '../../../core/utils/money.dart';

/// Server-side configuration (`config` of API.md section 1). Every reader is tolerant: a missing block falls
/// back to a sensible default so the app keeps working with an older or partial server.
class RemoteConfig {
  const RemoteConfig({
    this.company = const CompanyConfig(),
    this.features = const FeaturesConfig(),
    this.geofence = const GeofenceConfig(),
    this.credit = const CreditConfig(),
    this.paymentModes = const [],
    this.returnReasons = const [],
    this.noSaleReasons = const [],
    this.receipt = const ReceiptConfig(),
    this.settlement = const SettlementConfig(),
    this.tracking = const TrackingConfig(),
    this.sync = const SyncConfig(),
    this.map = const MapConfig(),
    this.firebase = const FirebaseConfig(),
  });

  final CompanyConfig company;
  final FeaturesConfig features;
  final GeofenceConfig geofence;
  final CreditConfig credit;
  final List<PaymentMode> paymentModes;
  final List<ReturnReason> returnReasons;
  final List<NoSaleReason> noSaleReasons;
  final ReceiptConfig receipt;
  final SettlementConfig settlement;
  final TrackingConfig tracking;
  final SyncConfig sync;
  final MapConfig map;
  final FirebaseConfig firebase;

  static const RemoteConfig defaults = RemoteConfig();

  MoneyFormat get currency => company.currency;
  String get companyName => company.name;

  factory RemoteConfig.fromJson(Object? raw) {
    final j = asMap(raw);
    return RemoteConfig(
      company: CompanyConfig.fromJson(j['company']),
      features: FeaturesConfig.fromJson(j['features']),
      geofence: GeofenceConfig.fromJson(j['geofence']),
      credit: CreditConfig.fromJson(j['credit']),
      paymentModes: asMapList(j['payment_modes']).map(PaymentMode.fromJson).toList(growable: false),
      returnReasons: asMapList(j['return_reasons']).map(ReturnReason.fromJson).toList(growable: false),
      noSaleReasons: asMapList(j['no_sale_reasons']).map(NoSaleReason.fromJson).toList(growable: false),
      receipt: ReceiptConfig.fromJson(j['receipt']),
      settlement: SettlementConfig.fromJson(j['settlement']),
      tracking: TrackingConfig.fromJson(j['tracking']),
      sync: SyncConfig.fromJson(j['sync']),
      map: MapConfig.fromJson(j['map']),
      firebase: FirebaseConfig.fromJson(j['firebase']),
    );
  }

  PaymentMode? paymentMode(int? id) {
    for (final m in paymentModes) {
      if (m.id == id) return m;
    }
    return null;
  }

  /// First payment mode of a type (`cash`, `digital`, `pdc`, `credit`).
  PaymentMode? modeOfType(String type) {
    for (final m in paymentModes) {
      if (m.type == type) return m;
    }
    return null;
  }

  ReturnReason? returnReason(int? id) {
    for (final r in returnReasons) {
      if (r.id == id) return r;
    }
    return null;
  }

  NoSaleReason? noSaleReason(int? id) {
    for (final r in noSaleReasons) {
      if (r.id == id) return r;
    }
    return null;
  }
}

class CompanyConfig {
  const CompanyConfig({
    this.name = '',
    this.vat = '',
    this.vatLabel = 'TRN',
    this.street = '',
    this.city = '',
    this.phone = '',
    this.email = '',
    this.logoUrl = '',
    this.currency = const MoneyFormat(),
  });

  final String name;
  final String vat;
  final String vatLabel;
  final String street;
  final String city;
  final String phone;
  final String email;
  final String logoUrl;
  final MoneyFormat currency;

  factory CompanyConfig.fromJson(Object? raw) {
    final j = asMap(raw);
    return CompanyConfig(
      name: asString(j['name']),
      vat: asString(j['vat']),
      vatLabel: asString(j['vat_label'], 'TRN'),
      street: asString(j['street']),
      city: asString(j['city']),
      phone: asString(j['phone']),
      email: asString(j['email']),
      logoUrl: asString(j['logo_url']),
      currency: MoneyFormat.fromJson(j['currency']),
    );
  }
}

class FeaturesConfig {
  const FeaturesConfig({
    this.allowUnplanned = true,
    this.allowNewCustomers = false,
    this.allowBooking = false,
    this.allowPriceEdit = false,
    this.maxDiscountPct = 0,
    this.priceTolerancePct = 1,
    this.requireSignatureOnSale = false,
    this.requireSignatureOnLoad = false,
    this.allowReturns = true,
    this.returnRequiresPhotoForDamage = true,
    this.allowCreditSales = true,
    this.showCost = false,
  });

  final bool allowUnplanned;
  final bool allowNewCustomers;
  final bool allowBooking;
  final bool allowPriceEdit;
  final double maxDiscountPct;
  final double priceTolerancePct;
  final bool requireSignatureOnSale;
  final bool requireSignatureOnLoad;
  final bool allowReturns;
  final bool returnRequiresPhotoForDamage;
  final bool allowCreditSales;
  final bool showCost;

  factory FeaturesConfig.fromJson(Object? raw) {
    final j = asMap(raw);
    return FeaturesConfig(
      allowUnplanned: asBool(j['allow_unplanned'], true),
      allowNewCustomers: asBool(j['allow_new_customers']),
      allowBooking: asBool(j['allow_booking']),
      allowPriceEdit: asBool(j['allow_price_edit']),
      maxDiscountPct: asDouble(j['max_discount_pct']),
      priceTolerancePct: asDouble(j['price_tolerance_pct'], 1),
      requireSignatureOnSale: asBool(j['require_signature_on_sale']),
      requireSignatureOnLoad: asBool(j['require_signature_on_load']),
      allowReturns: asBool(j['allow_returns'], true),
      returnRequiresPhotoForDamage: asBool(j['return_requires_photo_for_damage'], true),
      allowCreditSales: asBool(j['allow_credit_sales'], true),
      showCost: asBool(j['show_cost']),
    );
  }
}

class GeofenceConfig {
  const GeofenceConfig({
    this.enforce = false,
    this.radiusMeters = AppConfig.defaultGeofenceRadiusM,
    this.maxAccuracyMeters = AppConfig.defaultGeofenceMaxAccuracyM,
    this.allowOverrideReason = true,
  });

  final bool enforce;
  final int radiusMeters;
  final int maxAccuracyMeters;
  final bool allowOverrideReason;

  factory GeofenceConfig.fromJson(Object? raw) {
    final j = asMap(raw);
    return GeofenceConfig(
      enforce: asBool(j['enforce']),
      radiusMeters: asInt(j['radius_m'], AppConfig.defaultGeofenceRadiusM).clamp(10, 5000),
      maxAccuracyMeters: asInt(j['max_accuracy_m'], AppConfig.defaultGeofenceMaxAccuracyM).clamp(5, 1000),
      allowOverrideReason: asBool(j['allow_override_reason'], true),
    );
  }
}

class CreditConfig {
  const CreditConfig({this.defaultMode = 'soft', this.blockWhenOverdueDays = 0});

  final String defaultMode;
  final int blockWhenOverdueDays;

  factory CreditConfig.fromJson(Object? raw) {
    final j = asMap(raw);
    return CreditConfig(defaultMode: asString(j['default_mode'], 'soft'), blockWhenOverdueDays: asInt(j['block_when_overdue_days']));
  }
}

/// `cash`, `digital`, `pdc` or `credit` (the type decides the behaviour; ids and names come from Odoo).
class PaymentMode {
  const PaymentMode({
    required this.id,
    required this.code,
    required this.name,
    required this.type,
    this.requiresReference = false,
    this.requiresPhoto = false,
  });

  final int id;
  final String code;
  final String name;
  final String type;
  final bool requiresReference;
  final bool requiresPhoto;

  bool get isCash => type == 'cash';
  bool get isDigital => type == 'digital';
  bool get isPdc => type == 'pdc';
  bool get isCredit => type == 'credit';

  factory PaymentMode.fromJson(Map<String, dynamic> j) => PaymentMode(
        id: asInt(j['id']),
        code: asString(j['code']),
        name: asString(j['name']),
        type: asString(j['type'], 'cash'),
        requiresReference: asBool(j['requires_reference']),
        requiresPhoto: asBool(j['requires_photo']),
      );
}

/// `condition` is `resellable`, `damaged` or `expired`.
class ReturnReason {
  const ReturnReason({required this.id, required this.name, this.condition = 'resellable', this.requiresPhoto = false});

  final int id;
  final String name;
  final String condition;
  final bool requiresPhoto;

  bool get isResellable => condition == 'resellable';

  factory ReturnReason.fromJson(Map<String, dynamic> j) => ReturnReason(
        id: asInt(j['id']),
        name: asString(j['name']),
        condition: asString(j['condition'], 'resellable'),
        requiresPhoto: asBool(j['requires_photo']),
      );
}

class NoSaleReason {
  const NoSaleReason({required this.id, required this.name});
  final int id;
  final String name;

  factory NoSaleReason.fromJson(Map<String, dynamic> j) => NoSaleReason(id: asInt(j['id']), name: asString(j['name']));
}

class ReceiptConfig {
  const ReceiptConfig({
    this.paperMm = 58,
    this.copies = 1,
    this.header = const [],
    this.footer = const [],
    this.showTaxColumn = true,
    this.showBalance = true,
    this.qr = 'verify',
    this.language = 'auto',
    this.printMode = 'raster',
  });

  final int paperMm;
  final int copies;
  final List<String> header;
  final List<String> footer;
  final bool showTaxColumn;
  final bool showBalance;

  /// `verify` or `none`.
  final String qr;
  final String language;

  /// `raster` (default) or `text`.
  final String printMode;

  bool get qrEnabled => qr == 'verify';

  factory ReceiptConfig.fromJson(Object? raw) {
    final j = asMap(raw);
    return ReceiptConfig(
      paperMm: asInt(j['paper_mm'], 58) >= 80 ? 80 : 58,
      copies: asInt(j['copies'], 1).clamp(1, 5),
      header: asList(j['header']).map((e) => asString(e)).where((e) => e.isNotEmpty).toList(growable: false),
      footer: asList(j['footer']).map((e) => asString(e)).where((e) => e.isNotEmpty).toList(growable: false),
      showTaxColumn: asBool(j['show_tax_column'], true),
      showBalance: asBool(j['show_balance'], true),
      qr: asString(j['qr'], 'verify'),
      language: asString(j['language'], 'auto'),
      printMode: asString(j['print_mode'], 'raster') == 'text' ? 'text' : 'raster',
    );
  }
}

class SettlementConfig {
  const SettlementConfig({this.enforceEmptyVan = false, this.cashTolerance = 0, this.stockTolerancePct = 0, this.requireCount = true});

  final bool enforceEmptyVan;
  final double cashTolerance;
  final double stockTolerancePct;
  final bool requireCount;

  factory SettlementConfig.fromJson(Object? raw) {
    final j = asMap(raw);
    return SettlementConfig(
      enforceEmptyVan: asBool(j['enforce_empty_van']),
      cashTolerance: asDouble(j['cash_tolerance']),
      stockTolerancePct: asDouble(j['stock_tolerance_pct']),
      requireCount: asBool(j['require_count'], true),
    );
  }
}

enum TrackingMode { off, onJob, onShift }

class TrackingConfig {
  const TrackingConfig({
    this.mode = TrackingMode.off,
    this.intervalMovingSeconds = 30,
    this.intervalIdleSeconds = 300,
    this.distanceFilterMeters = 25,
    this.lowBatteryPercent = 20,
    this.workStart = 7.0,
    this.workEnd = 19.0,
    this.batchSize = AppConfig.defaultTrackingBatchSize,
    this.privacyText = '',
  });

  final TrackingMode mode;
  final int intervalMovingSeconds;
  final int intervalIdleSeconds;
  final int distanceFilterMeters;
  final int lowBatteryPercent;

  /// Work hours as decimal hours of the local day (7.5 = 07:30).
  final double workStart;
  final double workEnd;
  final int batchSize;
  final String privacyText;

  factory TrackingConfig.fromJson(Object? raw) {
    final j = asMap(raw);
    final mode = switch (asString(j['mode'], 'off')) {
      'on_job' || 'on_visit' => TrackingMode.onJob,
      'on_shift' => TrackingMode.onShift,
      _ => TrackingMode.off,
    };
    return TrackingConfig(
      mode: mode,
      intervalMovingSeconds: asInt(j['interval_moving_s'], 30).clamp(5, 3600),
      intervalIdleSeconds: asInt(j['interval_idle_s'], 300).clamp(10, 7200),
      distanceFilterMeters: asInt(j['distance_filter_m'], 25).clamp(0, 5000),
      lowBatteryPercent: asInt(j['low_battery_pct'], 20).clamp(0, 100),
      workStart: asDouble(j['work_start'], 7),
      workEnd: asDouble(j['work_end'], 19),
      batchSize: asInt(j['batch_size'], AppConfig.defaultTrackingBatchSize).clamp(1, 500),
      privacyText: asString(j['privacy_text']),
    );
  }

  bool get enabled => mode != TrackingMode.off;

  /// True when [now] (local time) lies in the configured work hours.
  bool isWithinWorkHours(DateTime now) {
    final hour = now.hour + now.minute / 60.0;
    if (workStart <= workEnd) return hour >= workStart && hour < workEnd;
    return hour >= workStart || hour < workEnd; // overnight shift
  }
}

class SyncConfig {
  const SyncConfig({
    this.pollIntervalSeconds = AppConfig.defaultPollIntervalSeconds,
    this.photoMaxPx = AppConfig.defaultPhotoMaxPx,
    this.photoQuality = AppConfig.defaultPhotoQuality,
    this.planDays = 7,
  });

  final int pollIntervalSeconds;
  final int photoMaxPx;
  final int photoQuality;
  final int planDays;

  factory SyncConfig.fromJson(Object? raw) {
    final j = asMap(raw);
    return SyncConfig(
      pollIntervalSeconds: asInt(j['poll_interval_s'], AppConfig.defaultPollIntervalSeconds).clamp(15, 3600),
      photoMaxPx: asInt(j['photo_max_px'], AppConfig.defaultPhotoMaxPx).clamp(320, 6000),
      photoQuality: asInt(j['photo_quality'], AppConfig.defaultPhotoQuality).clamp(10, 100),
      planDays: asInt(j['plan_days'], 7),
    );
  }
}

class MapConfig {
  const MapConfig({
    this.tileUrl = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
    this.attribution = '© OpenStreetMap contributors',
  });

  final String tileUrl;
  final String attribution;

  factory MapConfig.fromJson(Object? raw) {
    final j = asMap(raw);
    final defaults = const MapConfig();
    final url = asString(j['tile_url']);
    return MapConfig(
      tileUrl: url.contains('{z}') ? url : defaults.tileUrl,
      attribution: asString(j['attribution'], defaults.attribution),
    );
  }
}

class FirebaseConfig {
  const FirebaseConfig({this.apiKey = '', this.projectId = '', this.androidAppId = '', this.iosAppId = '', this.senderId = ''});

  final String apiKey;
  final String projectId;
  final String androidAppId;
  final String iosAppId;
  final String senderId;

  factory FirebaseConfig.fromJson(Object? raw) {
    final j = asMap(raw);
    return FirebaseConfig(
      apiKey: asString(j['api_key']).trim(),
      projectId: asString(j['project_id']).trim(),
      androidAppId: asString(j['android_app_id']).trim(),
      iosAppId: asString(j['ios_app_id']).trim(),
      senderId: asString(j['sender_id']).trim(),
    );
  }

  Map<String, dynamic> toJson() => {
        'api_key': apiKey,
        'project_id': projectId,
        'android_app_id': androidAppId,
        'ios_app_id': iosAppId,
        'sender_id': senderId,
      };

  String appIdFor(String platform) => platform == 'ios' ? iosAppId : androidAppId;

  /// An app id looks like `1:123456789:android:abcdef`; the platform segment must match the running platform.
  bool isUsableOn(String platform) {
    final id = appIdFor(platform);
    if (apiKey.isEmpty || projectId.isEmpty || senderId.isEmpty || id.isEmpty) return false;
    final parts = id.split(':');
    return parts.length == 4 && parts[2] == platform;
  }
}
