// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PartnersTable extends Partners
    with TableInfo<$PartnersTable, PartnerRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PartnersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refMeta = const VerificationMeta('ref');
  @override
  late final GeneratedColumn<String> ref = GeneratedColumn<String>(
    'ref',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _streetMeta = const VerificationMeta('street');
  @override
  late final GeneratedColumn<String> street = GeneratedColumn<String>(
    'street',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _vatMeta = const VerificationMeta('vat');
  @override
  late final GeneratedColumn<String> vat = GeneratedColumn<String>(
    'vat',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _geofenceRadiusMMeta = const VerificationMeta(
    'geofenceRadiusM',
  );
  @override
  late final GeneratedColumn<int> geofenceRadiusM = GeneratedColumn<int>(
    'geofence_radius_m',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pricelistIdMeta = const VerificationMeta(
    'pricelistId',
  );
  @override
  late final GeneratedColumn<int> pricelistId = GeneratedColumn<int>(
    'pricelist_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fiscalPositionIdMeta = const VerificationMeta(
    'fiscalPositionId',
  );
  @override
  late final GeneratedColumn<int> fiscalPositionId = GeneratedColumn<int>(
    'fiscal_position_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paymentTermMeta = const VerificationMeta(
    'paymentTerm',
  );
  @override
  late final GeneratedColumn<String> paymentTerm = GeneratedColumn<String>(
    'payment_term',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _blockedMeta = const VerificationMeta(
    'blocked',
  );
  @override
  late final GeneratedColumn<bool> blocked = GeneratedColumn<bool>(
    'blocked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("blocked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _blockedReasonMeta = const VerificationMeta(
    'blockedReason',
  );
  @override
  late final GeneratedColumn<String> blockedReason = GeneratedColumn<String>(
    'blocked_reason',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _creditModeMeta = const VerificationMeta(
    'creditMode',
  );
  @override
  late final GeneratedColumn<String> creditMode = GeneratedColumn<String>(
    'credit_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('soft'),
  );
  static const VerificationMeta _creditLimitMeta = const VerificationMeta(
    'creditLimit',
  );
  @override
  late final GeneratedColumn<double> creditLimit = GeneratedColumn<double>(
    'credit_limit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditBalanceMeta = const VerificationMeta(
    'creditBalance',
  );
  @override
  late final GeneratedColumn<double> creditBalance = GeneratedColumn<double>(
    'credit_balance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditOverdueMeta = const VerificationMeta(
    'creditOverdue',
  );
  @override
  late final GeneratedColumn<double> creditOverdue = GeneratedColumn<double>(
    'credit_overdue',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditPdcPendingMeta = const VerificationMeta(
    'creditPdcPending',
  );
  @override
  late final GeneratedColumn<double> creditPdcPending = GeneratedColumn<double>(
    'credit_pdc_pending',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditExposureMeta = const VerificationMeta(
    'creditExposure',
  );
  @override
  late final GeneratedColumn<double> creditExposure = GeneratedColumn<double>(
    'credit_exposure',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _openInvoicesMeta = const VerificationMeta(
    'openInvoices',
  );
  @override
  late final GeneratedColumn<String> openInvoices = GeneratedColumn<String>(
    'open_invoices',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _routesMeta = const VerificationMeta('routes');
  @override
  late final GeneratedColumn<String> routes = GeneratedColumn<String>(
    'routes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _lastVisitMeta = const VerificationMeta(
    'lastVisit',
  );
  @override
  late final GeneratedColumn<String> lastVisit = GeneratedColumn<String>(
    'last_visit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tagsMeta = const VerificationMeta('tags');
  @override
  late final GeneratedColumn<String> tags = GeneratedColumn<String>(
    'tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _searchTextMeta = const VerificationMeta(
    'searchText',
  );
  @override
  late final GeneratedColumn<String> searchText = GeneratedColumn<String>(
    'search_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    ref,
    phone,
    email,
    street,
    city,
    vat,
    latitude,
    longitude,
    geofenceRadiusM,
    pricelistId,
    fiscalPositionId,
    paymentTerm,
    blocked,
    blockedReason,
    creditMode,
    creditLimit,
    creditBalance,
    creditOverdue,
    creditPdcPending,
    creditExposure,
    openInvoices,
    routes,
    lastVisit,
    tags,
    searchText,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'partners';
  @override
  VerificationContext validateIntegrity(
    Insertable<PartnerRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('ref')) {
      context.handle(
        _refMeta,
        ref.isAcceptableOrUnknown(data['ref']!, _refMeta),
      );
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('street')) {
      context.handle(
        _streetMeta,
        street.isAcceptableOrUnknown(data['street']!, _streetMeta),
      );
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    }
    if (data.containsKey('vat')) {
      context.handle(
        _vatMeta,
        vat.isAcceptableOrUnknown(data['vat']!, _vatMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('geofence_radius_m')) {
      context.handle(
        _geofenceRadiusMMeta,
        geofenceRadiusM.isAcceptableOrUnknown(
          data['geofence_radius_m']!,
          _geofenceRadiusMMeta,
        ),
      );
    }
    if (data.containsKey('pricelist_id')) {
      context.handle(
        _pricelistIdMeta,
        pricelistId.isAcceptableOrUnknown(
          data['pricelist_id']!,
          _pricelistIdMeta,
        ),
      );
    }
    if (data.containsKey('fiscal_position_id')) {
      context.handle(
        _fiscalPositionIdMeta,
        fiscalPositionId.isAcceptableOrUnknown(
          data['fiscal_position_id']!,
          _fiscalPositionIdMeta,
        ),
      );
    }
    if (data.containsKey('payment_term')) {
      context.handle(
        _paymentTermMeta,
        paymentTerm.isAcceptableOrUnknown(
          data['payment_term']!,
          _paymentTermMeta,
        ),
      );
    }
    if (data.containsKey('blocked')) {
      context.handle(
        _blockedMeta,
        blocked.isAcceptableOrUnknown(data['blocked']!, _blockedMeta),
      );
    }
    if (data.containsKey('blocked_reason')) {
      context.handle(
        _blockedReasonMeta,
        blockedReason.isAcceptableOrUnknown(
          data['blocked_reason']!,
          _blockedReasonMeta,
        ),
      );
    }
    if (data.containsKey('credit_mode')) {
      context.handle(
        _creditModeMeta,
        creditMode.isAcceptableOrUnknown(data['credit_mode']!, _creditModeMeta),
      );
    }
    if (data.containsKey('credit_limit')) {
      context.handle(
        _creditLimitMeta,
        creditLimit.isAcceptableOrUnknown(
          data['credit_limit']!,
          _creditLimitMeta,
        ),
      );
    }
    if (data.containsKey('credit_balance')) {
      context.handle(
        _creditBalanceMeta,
        creditBalance.isAcceptableOrUnknown(
          data['credit_balance']!,
          _creditBalanceMeta,
        ),
      );
    }
    if (data.containsKey('credit_overdue')) {
      context.handle(
        _creditOverdueMeta,
        creditOverdue.isAcceptableOrUnknown(
          data['credit_overdue']!,
          _creditOverdueMeta,
        ),
      );
    }
    if (data.containsKey('credit_pdc_pending')) {
      context.handle(
        _creditPdcPendingMeta,
        creditPdcPending.isAcceptableOrUnknown(
          data['credit_pdc_pending']!,
          _creditPdcPendingMeta,
        ),
      );
    }
    if (data.containsKey('credit_exposure')) {
      context.handle(
        _creditExposureMeta,
        creditExposure.isAcceptableOrUnknown(
          data['credit_exposure']!,
          _creditExposureMeta,
        ),
      );
    }
    if (data.containsKey('open_invoices')) {
      context.handle(
        _openInvoicesMeta,
        openInvoices.isAcceptableOrUnknown(
          data['open_invoices']!,
          _openInvoicesMeta,
        ),
      );
    }
    if (data.containsKey('routes')) {
      context.handle(
        _routesMeta,
        routes.isAcceptableOrUnknown(data['routes']!, _routesMeta),
      );
    }
    if (data.containsKey('last_visit')) {
      context.handle(
        _lastVisitMeta,
        lastVisit.isAcceptableOrUnknown(data['last_visit']!, _lastVisitMeta),
      );
    }
    if (data.containsKey('tags')) {
      context.handle(
        _tagsMeta,
        tags.isAcceptableOrUnknown(data['tags']!, _tagsMeta),
      );
    }
    if (data.containsKey('search_text')) {
      context.handle(
        _searchTextMeta,
        searchText.isAcceptableOrUnknown(data['search_text']!, _searchTextMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PartnerRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PartnerRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      ref: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      street: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}street'],
      )!,
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      )!,
      vat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}vat'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      geofenceRadiusM: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}geofence_radius_m'],
      ),
      pricelistId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pricelist_id'],
      ),
      fiscalPositionId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fiscal_position_id'],
      ),
      paymentTerm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_term'],
      )!,
      blocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}blocked'],
      )!,
      blockedReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}blocked_reason'],
      )!,
      creditMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}credit_mode'],
      )!,
      creditLimit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_limit'],
      )!,
      creditBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_balance'],
      )!,
      creditOverdue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_overdue'],
      )!,
      creditPdcPending: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_pdc_pending'],
      )!,
      creditExposure: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_exposure'],
      )!,
      openInvoices: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}open_invoices'],
      )!,
      routes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}routes'],
      )!,
      lastVisit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_visit'],
      )!,
      tags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags'],
      )!,
      searchText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PartnersTable createAlias(String alias) {
    return $PartnersTable(attachedDatabase, alias);
  }
}

class PartnerRow extends DataClass implements Insertable<PartnerRow> {
  /// Server id. Negative ids are customers created on this device that the server has not confirmed yet.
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
  final String creditMode;
  final double creditLimit;
  final double creditBalance;
  final double creditOverdue;
  final double creditPdcPending;
  final double creditExposure;

  /// JSON list of `{id, name, ref, date, due, total, residual}`.
  final String openInvoices;

  /// JSON list of `{route_id, sequence, weekdays}`.
  final String routes;
  final String lastVisit;
  final String tags;

  /// Lower-case name, code, phone and city for the offline search.
  final String searchText;
  final String updatedAt;
  const PartnerRow({
    required this.id,
    required this.name,
    required this.ref,
    required this.phone,
    required this.email,
    required this.street,
    required this.city,
    required this.vat,
    this.latitude,
    this.longitude,
    this.geofenceRadiusM,
    this.pricelistId,
    this.fiscalPositionId,
    required this.paymentTerm,
    required this.blocked,
    required this.blockedReason,
    required this.creditMode,
    required this.creditLimit,
    required this.creditBalance,
    required this.creditOverdue,
    required this.creditPdcPending,
    required this.creditExposure,
    required this.openInvoices,
    required this.routes,
    required this.lastVisit,
    required this.tags,
    required this.searchText,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['ref'] = Variable<String>(ref);
    map['phone'] = Variable<String>(phone);
    map['email'] = Variable<String>(email);
    map['street'] = Variable<String>(street);
    map['city'] = Variable<String>(city);
    map['vat'] = Variable<String>(vat);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || geofenceRadiusM != null) {
      map['geofence_radius_m'] = Variable<int>(geofenceRadiusM);
    }
    if (!nullToAbsent || pricelistId != null) {
      map['pricelist_id'] = Variable<int>(pricelistId);
    }
    if (!nullToAbsent || fiscalPositionId != null) {
      map['fiscal_position_id'] = Variable<int>(fiscalPositionId);
    }
    map['payment_term'] = Variable<String>(paymentTerm);
    map['blocked'] = Variable<bool>(blocked);
    map['blocked_reason'] = Variable<String>(blockedReason);
    map['credit_mode'] = Variable<String>(creditMode);
    map['credit_limit'] = Variable<double>(creditLimit);
    map['credit_balance'] = Variable<double>(creditBalance);
    map['credit_overdue'] = Variable<double>(creditOverdue);
    map['credit_pdc_pending'] = Variable<double>(creditPdcPending);
    map['credit_exposure'] = Variable<double>(creditExposure);
    map['open_invoices'] = Variable<String>(openInvoices);
    map['routes'] = Variable<String>(routes);
    map['last_visit'] = Variable<String>(lastVisit);
    map['tags'] = Variable<String>(tags);
    map['search_text'] = Variable<String>(searchText);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  PartnersCompanion toCompanion(bool nullToAbsent) {
    return PartnersCompanion(
      id: Value(id),
      name: Value(name),
      ref: Value(ref),
      phone: Value(phone),
      email: Value(email),
      street: Value(street),
      city: Value(city),
      vat: Value(vat),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      geofenceRadiusM: geofenceRadiusM == null && nullToAbsent
          ? const Value.absent()
          : Value(geofenceRadiusM),
      pricelistId: pricelistId == null && nullToAbsent
          ? const Value.absent()
          : Value(pricelistId),
      fiscalPositionId: fiscalPositionId == null && nullToAbsent
          ? const Value.absent()
          : Value(fiscalPositionId),
      paymentTerm: Value(paymentTerm),
      blocked: Value(blocked),
      blockedReason: Value(blockedReason),
      creditMode: Value(creditMode),
      creditLimit: Value(creditLimit),
      creditBalance: Value(creditBalance),
      creditOverdue: Value(creditOverdue),
      creditPdcPending: Value(creditPdcPending),
      creditExposure: Value(creditExposure),
      openInvoices: Value(openInvoices),
      routes: Value(routes),
      lastVisit: Value(lastVisit),
      tags: Value(tags),
      searchText: Value(searchText),
      updatedAt: Value(updatedAt),
    );
  }

  factory PartnerRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PartnerRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      ref: serializer.fromJson<String>(json['ref']),
      phone: serializer.fromJson<String>(json['phone']),
      email: serializer.fromJson<String>(json['email']),
      street: serializer.fromJson<String>(json['street']),
      city: serializer.fromJson<String>(json['city']),
      vat: serializer.fromJson<String>(json['vat']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      geofenceRadiusM: serializer.fromJson<int?>(json['geofenceRadiusM']),
      pricelistId: serializer.fromJson<int?>(json['pricelistId']),
      fiscalPositionId: serializer.fromJson<int?>(json['fiscalPositionId']),
      paymentTerm: serializer.fromJson<String>(json['paymentTerm']),
      blocked: serializer.fromJson<bool>(json['blocked']),
      blockedReason: serializer.fromJson<String>(json['blockedReason']),
      creditMode: serializer.fromJson<String>(json['creditMode']),
      creditLimit: serializer.fromJson<double>(json['creditLimit']),
      creditBalance: serializer.fromJson<double>(json['creditBalance']),
      creditOverdue: serializer.fromJson<double>(json['creditOverdue']),
      creditPdcPending: serializer.fromJson<double>(json['creditPdcPending']),
      creditExposure: serializer.fromJson<double>(json['creditExposure']),
      openInvoices: serializer.fromJson<String>(json['openInvoices']),
      routes: serializer.fromJson<String>(json['routes']),
      lastVisit: serializer.fromJson<String>(json['lastVisit']),
      tags: serializer.fromJson<String>(json['tags']),
      searchText: serializer.fromJson<String>(json['searchText']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'ref': serializer.toJson<String>(ref),
      'phone': serializer.toJson<String>(phone),
      'email': serializer.toJson<String>(email),
      'street': serializer.toJson<String>(street),
      'city': serializer.toJson<String>(city),
      'vat': serializer.toJson<String>(vat),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'geofenceRadiusM': serializer.toJson<int?>(geofenceRadiusM),
      'pricelistId': serializer.toJson<int?>(pricelistId),
      'fiscalPositionId': serializer.toJson<int?>(fiscalPositionId),
      'paymentTerm': serializer.toJson<String>(paymentTerm),
      'blocked': serializer.toJson<bool>(blocked),
      'blockedReason': serializer.toJson<String>(blockedReason),
      'creditMode': serializer.toJson<String>(creditMode),
      'creditLimit': serializer.toJson<double>(creditLimit),
      'creditBalance': serializer.toJson<double>(creditBalance),
      'creditOverdue': serializer.toJson<double>(creditOverdue),
      'creditPdcPending': serializer.toJson<double>(creditPdcPending),
      'creditExposure': serializer.toJson<double>(creditExposure),
      'openInvoices': serializer.toJson<String>(openInvoices),
      'routes': serializer.toJson<String>(routes),
      'lastVisit': serializer.toJson<String>(lastVisit),
      'tags': serializer.toJson<String>(tags),
      'searchText': serializer.toJson<String>(searchText),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  PartnerRow copyWith({
    int? id,
    String? name,
    String? ref,
    String? phone,
    String? email,
    String? street,
    String? city,
    String? vat,
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    Value<int?> geofenceRadiusM = const Value.absent(),
    Value<int?> pricelistId = const Value.absent(),
    Value<int?> fiscalPositionId = const Value.absent(),
    String? paymentTerm,
    bool? blocked,
    String? blockedReason,
    String? creditMode,
    double? creditLimit,
    double? creditBalance,
    double? creditOverdue,
    double? creditPdcPending,
    double? creditExposure,
    String? openInvoices,
    String? routes,
    String? lastVisit,
    String? tags,
    String? searchText,
    String? updatedAt,
  }) => PartnerRow(
    id: id ?? this.id,
    name: name ?? this.name,
    ref: ref ?? this.ref,
    phone: phone ?? this.phone,
    email: email ?? this.email,
    street: street ?? this.street,
    city: city ?? this.city,
    vat: vat ?? this.vat,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    geofenceRadiusM: geofenceRadiusM.present
        ? geofenceRadiusM.value
        : this.geofenceRadiusM,
    pricelistId: pricelistId.present ? pricelistId.value : this.pricelistId,
    fiscalPositionId: fiscalPositionId.present
        ? fiscalPositionId.value
        : this.fiscalPositionId,
    paymentTerm: paymentTerm ?? this.paymentTerm,
    blocked: blocked ?? this.blocked,
    blockedReason: blockedReason ?? this.blockedReason,
    creditMode: creditMode ?? this.creditMode,
    creditLimit: creditLimit ?? this.creditLimit,
    creditBalance: creditBalance ?? this.creditBalance,
    creditOverdue: creditOverdue ?? this.creditOverdue,
    creditPdcPending: creditPdcPending ?? this.creditPdcPending,
    creditExposure: creditExposure ?? this.creditExposure,
    openInvoices: openInvoices ?? this.openInvoices,
    routes: routes ?? this.routes,
    lastVisit: lastVisit ?? this.lastVisit,
    tags: tags ?? this.tags,
    searchText: searchText ?? this.searchText,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PartnerRow copyWithCompanion(PartnersCompanion data) {
    return PartnerRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      ref: data.ref.present ? data.ref.value : this.ref,
      phone: data.phone.present ? data.phone.value : this.phone,
      email: data.email.present ? data.email.value : this.email,
      street: data.street.present ? data.street.value : this.street,
      city: data.city.present ? data.city.value : this.city,
      vat: data.vat.present ? data.vat.value : this.vat,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      geofenceRadiusM: data.geofenceRadiusM.present
          ? data.geofenceRadiusM.value
          : this.geofenceRadiusM,
      pricelistId: data.pricelistId.present
          ? data.pricelistId.value
          : this.pricelistId,
      fiscalPositionId: data.fiscalPositionId.present
          ? data.fiscalPositionId.value
          : this.fiscalPositionId,
      paymentTerm: data.paymentTerm.present
          ? data.paymentTerm.value
          : this.paymentTerm,
      blocked: data.blocked.present ? data.blocked.value : this.blocked,
      blockedReason: data.blockedReason.present
          ? data.blockedReason.value
          : this.blockedReason,
      creditMode: data.creditMode.present
          ? data.creditMode.value
          : this.creditMode,
      creditLimit: data.creditLimit.present
          ? data.creditLimit.value
          : this.creditLimit,
      creditBalance: data.creditBalance.present
          ? data.creditBalance.value
          : this.creditBalance,
      creditOverdue: data.creditOverdue.present
          ? data.creditOverdue.value
          : this.creditOverdue,
      creditPdcPending: data.creditPdcPending.present
          ? data.creditPdcPending.value
          : this.creditPdcPending,
      creditExposure: data.creditExposure.present
          ? data.creditExposure.value
          : this.creditExposure,
      openInvoices: data.openInvoices.present
          ? data.openInvoices.value
          : this.openInvoices,
      routes: data.routes.present ? data.routes.value : this.routes,
      lastVisit: data.lastVisit.present ? data.lastVisit.value : this.lastVisit,
      tags: data.tags.present ? data.tags.value : this.tags,
      searchText: data.searchText.present
          ? data.searchText.value
          : this.searchText,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PartnerRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('ref: $ref, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('street: $street, ')
          ..write('city: $city, ')
          ..write('vat: $vat, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('geofenceRadiusM: $geofenceRadiusM, ')
          ..write('pricelistId: $pricelistId, ')
          ..write('fiscalPositionId: $fiscalPositionId, ')
          ..write('paymentTerm: $paymentTerm, ')
          ..write('blocked: $blocked, ')
          ..write('blockedReason: $blockedReason, ')
          ..write('creditMode: $creditMode, ')
          ..write('creditLimit: $creditLimit, ')
          ..write('creditBalance: $creditBalance, ')
          ..write('creditOverdue: $creditOverdue, ')
          ..write('creditPdcPending: $creditPdcPending, ')
          ..write('creditExposure: $creditExposure, ')
          ..write('openInvoices: $openInvoices, ')
          ..write('routes: $routes, ')
          ..write('lastVisit: $lastVisit, ')
          ..write('tags: $tags, ')
          ..write('searchText: $searchText, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    ref,
    phone,
    email,
    street,
    city,
    vat,
    latitude,
    longitude,
    geofenceRadiusM,
    pricelistId,
    fiscalPositionId,
    paymentTerm,
    blocked,
    blockedReason,
    creditMode,
    creditLimit,
    creditBalance,
    creditOverdue,
    creditPdcPending,
    creditExposure,
    openInvoices,
    routes,
    lastVisit,
    tags,
    searchText,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PartnerRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.ref == this.ref &&
          other.phone == this.phone &&
          other.email == this.email &&
          other.street == this.street &&
          other.city == this.city &&
          other.vat == this.vat &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.geofenceRadiusM == this.geofenceRadiusM &&
          other.pricelistId == this.pricelistId &&
          other.fiscalPositionId == this.fiscalPositionId &&
          other.paymentTerm == this.paymentTerm &&
          other.blocked == this.blocked &&
          other.blockedReason == this.blockedReason &&
          other.creditMode == this.creditMode &&
          other.creditLimit == this.creditLimit &&
          other.creditBalance == this.creditBalance &&
          other.creditOverdue == this.creditOverdue &&
          other.creditPdcPending == this.creditPdcPending &&
          other.creditExposure == this.creditExposure &&
          other.openInvoices == this.openInvoices &&
          other.routes == this.routes &&
          other.lastVisit == this.lastVisit &&
          other.tags == this.tags &&
          other.searchText == this.searchText &&
          other.updatedAt == this.updatedAt);
}

class PartnersCompanion extends UpdateCompanion<PartnerRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> ref;
  final Value<String> phone;
  final Value<String> email;
  final Value<String> street;
  final Value<String> city;
  final Value<String> vat;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<int?> geofenceRadiusM;
  final Value<int?> pricelistId;
  final Value<int?> fiscalPositionId;
  final Value<String> paymentTerm;
  final Value<bool> blocked;
  final Value<String> blockedReason;
  final Value<String> creditMode;
  final Value<double> creditLimit;
  final Value<double> creditBalance;
  final Value<double> creditOverdue;
  final Value<double> creditPdcPending;
  final Value<double> creditExposure;
  final Value<String> openInvoices;
  final Value<String> routes;
  final Value<String> lastVisit;
  final Value<String> tags;
  final Value<String> searchText;
  final Value<String> updatedAt;
  const PartnersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.ref = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.street = const Value.absent(),
    this.city = const Value.absent(),
    this.vat = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.geofenceRadiusM = const Value.absent(),
    this.pricelistId = const Value.absent(),
    this.fiscalPositionId = const Value.absent(),
    this.paymentTerm = const Value.absent(),
    this.blocked = const Value.absent(),
    this.blockedReason = const Value.absent(),
    this.creditMode = const Value.absent(),
    this.creditLimit = const Value.absent(),
    this.creditBalance = const Value.absent(),
    this.creditOverdue = const Value.absent(),
    this.creditPdcPending = const Value.absent(),
    this.creditExposure = const Value.absent(),
    this.openInvoices = const Value.absent(),
    this.routes = const Value.absent(),
    this.lastVisit = const Value.absent(),
    this.tags = const Value.absent(),
    this.searchText = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PartnersCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.ref = const Value.absent(),
    this.phone = const Value.absent(),
    this.email = const Value.absent(),
    this.street = const Value.absent(),
    this.city = const Value.absent(),
    this.vat = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.geofenceRadiusM = const Value.absent(),
    this.pricelistId = const Value.absent(),
    this.fiscalPositionId = const Value.absent(),
    this.paymentTerm = const Value.absent(),
    this.blocked = const Value.absent(),
    this.blockedReason = const Value.absent(),
    this.creditMode = const Value.absent(),
    this.creditLimit = const Value.absent(),
    this.creditBalance = const Value.absent(),
    this.creditOverdue = const Value.absent(),
    this.creditPdcPending = const Value.absent(),
    this.creditExposure = const Value.absent(),
    this.openInvoices = const Value.absent(),
    this.routes = const Value.absent(),
    this.lastVisit = const Value.absent(),
    this.tags = const Value.absent(),
    this.searchText = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<PartnerRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? ref,
    Expression<String>? phone,
    Expression<String>? email,
    Expression<String>? street,
    Expression<String>? city,
    Expression<String>? vat,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<int>? geofenceRadiusM,
    Expression<int>? pricelistId,
    Expression<int>? fiscalPositionId,
    Expression<String>? paymentTerm,
    Expression<bool>? blocked,
    Expression<String>? blockedReason,
    Expression<String>? creditMode,
    Expression<double>? creditLimit,
    Expression<double>? creditBalance,
    Expression<double>? creditOverdue,
    Expression<double>? creditPdcPending,
    Expression<double>? creditExposure,
    Expression<String>? openInvoices,
    Expression<String>? routes,
    Expression<String>? lastVisit,
    Expression<String>? tags,
    Expression<String>? searchText,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (ref != null) 'ref': ref,
      if (phone != null) 'phone': phone,
      if (email != null) 'email': email,
      if (street != null) 'street': street,
      if (city != null) 'city': city,
      if (vat != null) 'vat': vat,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (geofenceRadiusM != null) 'geofence_radius_m': geofenceRadiusM,
      if (pricelistId != null) 'pricelist_id': pricelistId,
      if (fiscalPositionId != null) 'fiscal_position_id': fiscalPositionId,
      if (paymentTerm != null) 'payment_term': paymentTerm,
      if (blocked != null) 'blocked': blocked,
      if (blockedReason != null) 'blocked_reason': blockedReason,
      if (creditMode != null) 'credit_mode': creditMode,
      if (creditLimit != null) 'credit_limit': creditLimit,
      if (creditBalance != null) 'credit_balance': creditBalance,
      if (creditOverdue != null) 'credit_overdue': creditOverdue,
      if (creditPdcPending != null) 'credit_pdc_pending': creditPdcPending,
      if (creditExposure != null) 'credit_exposure': creditExposure,
      if (openInvoices != null) 'open_invoices': openInvoices,
      if (routes != null) 'routes': routes,
      if (lastVisit != null) 'last_visit': lastVisit,
      if (tags != null) 'tags': tags,
      if (searchText != null) 'search_text': searchText,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PartnersCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? ref,
    Value<String>? phone,
    Value<String>? email,
    Value<String>? street,
    Value<String>? city,
    Value<String>? vat,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<int?>? geofenceRadiusM,
    Value<int?>? pricelistId,
    Value<int?>? fiscalPositionId,
    Value<String>? paymentTerm,
    Value<bool>? blocked,
    Value<String>? blockedReason,
    Value<String>? creditMode,
    Value<double>? creditLimit,
    Value<double>? creditBalance,
    Value<double>? creditOverdue,
    Value<double>? creditPdcPending,
    Value<double>? creditExposure,
    Value<String>? openInvoices,
    Value<String>? routes,
    Value<String>? lastVisit,
    Value<String>? tags,
    Value<String>? searchText,
    Value<String>? updatedAt,
  }) {
    return PartnersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      ref: ref ?? this.ref,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      street: street ?? this.street,
      city: city ?? this.city,
      vat: vat ?? this.vat,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      geofenceRadiusM: geofenceRadiusM ?? this.geofenceRadiusM,
      pricelistId: pricelistId ?? this.pricelistId,
      fiscalPositionId: fiscalPositionId ?? this.fiscalPositionId,
      paymentTerm: paymentTerm ?? this.paymentTerm,
      blocked: blocked ?? this.blocked,
      blockedReason: blockedReason ?? this.blockedReason,
      creditMode: creditMode ?? this.creditMode,
      creditLimit: creditLimit ?? this.creditLimit,
      creditBalance: creditBalance ?? this.creditBalance,
      creditOverdue: creditOverdue ?? this.creditOverdue,
      creditPdcPending: creditPdcPending ?? this.creditPdcPending,
      creditExposure: creditExposure ?? this.creditExposure,
      openInvoices: openInvoices ?? this.openInvoices,
      routes: routes ?? this.routes,
      lastVisit: lastVisit ?? this.lastVisit,
      tags: tags ?? this.tags,
      searchText: searchText ?? this.searchText,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (ref.present) {
      map['ref'] = Variable<String>(ref.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (street.present) {
      map['street'] = Variable<String>(street.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (vat.present) {
      map['vat'] = Variable<String>(vat.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (geofenceRadiusM.present) {
      map['geofence_radius_m'] = Variable<int>(geofenceRadiusM.value);
    }
    if (pricelistId.present) {
      map['pricelist_id'] = Variable<int>(pricelistId.value);
    }
    if (fiscalPositionId.present) {
      map['fiscal_position_id'] = Variable<int>(fiscalPositionId.value);
    }
    if (paymentTerm.present) {
      map['payment_term'] = Variable<String>(paymentTerm.value);
    }
    if (blocked.present) {
      map['blocked'] = Variable<bool>(blocked.value);
    }
    if (blockedReason.present) {
      map['blocked_reason'] = Variable<String>(blockedReason.value);
    }
    if (creditMode.present) {
      map['credit_mode'] = Variable<String>(creditMode.value);
    }
    if (creditLimit.present) {
      map['credit_limit'] = Variable<double>(creditLimit.value);
    }
    if (creditBalance.present) {
      map['credit_balance'] = Variable<double>(creditBalance.value);
    }
    if (creditOverdue.present) {
      map['credit_overdue'] = Variable<double>(creditOverdue.value);
    }
    if (creditPdcPending.present) {
      map['credit_pdc_pending'] = Variable<double>(creditPdcPending.value);
    }
    if (creditExposure.present) {
      map['credit_exposure'] = Variable<double>(creditExposure.value);
    }
    if (openInvoices.present) {
      map['open_invoices'] = Variable<String>(openInvoices.value);
    }
    if (routes.present) {
      map['routes'] = Variable<String>(routes.value);
    }
    if (lastVisit.present) {
      map['last_visit'] = Variable<String>(lastVisit.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(tags.value);
    }
    if (searchText.present) {
      map['search_text'] = Variable<String>(searchText.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PartnersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('ref: $ref, ')
          ..write('phone: $phone, ')
          ..write('email: $email, ')
          ..write('street: $street, ')
          ..write('city: $city, ')
          ..write('vat: $vat, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('geofenceRadiusM: $geofenceRadiusM, ')
          ..write('pricelistId: $pricelistId, ')
          ..write('fiscalPositionId: $fiscalPositionId, ')
          ..write('paymentTerm: $paymentTerm, ')
          ..write('blocked: $blocked, ')
          ..write('blockedReason: $blockedReason, ')
          ..write('creditMode: $creditMode, ')
          ..write('creditLimit: $creditLimit, ')
          ..write('creditBalance: $creditBalance, ')
          ..write('creditOverdue: $creditOverdue, ')
          ..write('creditPdcPending: $creditPdcPending, ')
          ..write('creditExposure: $creditExposure, ')
          ..write('openInvoices: $openInvoices, ')
          ..write('routes: $routes, ')
          ..write('lastVisit: $lastVisit, ')
          ..write('tags: $tags, ')
          ..write('searchText: $searchText, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ProductsTable extends Products
    with TableInfo<$ProductsTable, ProductRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _barcodeMeta = const VerificationMeta(
    'barcode',
  );
  @override
  late final GeneratedColumn<String> barcode = GeneratedColumn<String>(
    'barcode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _uomIdMeta = const VerificationMeta('uomId');
  @override
  late final GeneratedColumn<int> uomId = GeneratedColumn<int>(
    'uom_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uomNameMeta = const VerificationMeta(
    'uomName',
  );
  @override
  late final GeneratedColumn<String> uomName = GeneratedColumn<String>(
    'uom_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _uomsMeta = const VerificationMeta('uoms');
  @override
  late final GeneratedColumn<String> uoms = GeneratedColumn<String>(
    'uoms',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _listPriceMeta = const VerificationMeta(
    'listPrice',
  );
  @override
  late final GeneratedColumn<double> listPrice = GeneratedColumn<double>(
    'list_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _taxIdsMeta = const VerificationMeta('taxIds');
  @override
  late final GeneratedColumn<String> taxIds = GeneratedColumn<String>(
    'tax_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _imageUrlMeta = const VerificationMeta(
    'imageUrl',
  );
  @override
  late final GeneratedColumn<String> imageUrl = GeneratedColumn<String>(
    'image_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _searchTextMeta = const VerificationMeta(
    'searchText',
  );
  @override
  late final GeneratedColumn<String> searchText = GeneratedColumn<String>(
    'search_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    code,
    barcode,
    categoryId,
    category,
    uomId,
    uomName,
    uoms,
    listPrice,
    taxIds,
    imageUrl,
    active,
    searchText,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    }
    if (data.containsKey('barcode')) {
      context.handle(
        _barcodeMeta,
        barcode.isAcceptableOrUnknown(data['barcode']!, _barcodeMeta),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('uom_id')) {
      context.handle(
        _uomIdMeta,
        uomId.isAcceptableOrUnknown(data['uom_id']!, _uomIdMeta),
      );
    }
    if (data.containsKey('uom_name')) {
      context.handle(
        _uomNameMeta,
        uomName.isAcceptableOrUnknown(data['uom_name']!, _uomNameMeta),
      );
    }
    if (data.containsKey('uoms')) {
      context.handle(
        _uomsMeta,
        uoms.isAcceptableOrUnknown(data['uoms']!, _uomsMeta),
      );
    }
    if (data.containsKey('list_price')) {
      context.handle(
        _listPriceMeta,
        listPrice.isAcceptableOrUnknown(data['list_price']!, _listPriceMeta),
      );
    }
    if (data.containsKey('tax_ids')) {
      context.handle(
        _taxIdsMeta,
        taxIds.isAcceptableOrUnknown(data['tax_ids']!, _taxIdsMeta),
      );
    }
    if (data.containsKey('image_url')) {
      context.handle(
        _imageUrlMeta,
        imageUrl.isAcceptableOrUnknown(data['image_url']!, _imageUrlMeta),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    if (data.containsKey('search_text')) {
      context.handle(
        _searchTextMeta,
        searchText.isAcceptableOrUnknown(data['search_text']!, _searchTextMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      barcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}barcode'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      ),
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      uomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}uom_id'],
      ),
      uomName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uom_name'],
      )!,
      uoms: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uoms'],
      )!,
      listPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}list_price'],
      )!,
      taxIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tax_ids'],
      )!,
      imageUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_url'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
      searchText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class ProductRow extends DataClass implements Insertable<ProductRow> {
  final int id;
  final String name;
  final String code;
  final String barcode;
  final int? categoryId;
  final String category;
  final int? uomId;
  final String uomName;

  /// JSON list of `{id, name, factor, barcode}` (the base unit has factor 1).
  final String uoms;

  /// Price of one base unit when no pricelist tier applies.
  final double listPrice;
  final String taxIds;
  final String imageUrl;
  final bool active;
  final String searchText;
  final String updatedAt;
  const ProductRow({
    required this.id,
    required this.name,
    required this.code,
    required this.barcode,
    this.categoryId,
    required this.category,
    this.uomId,
    required this.uomName,
    required this.uoms,
    required this.listPrice,
    required this.taxIds,
    required this.imageUrl,
    required this.active,
    required this.searchText,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['code'] = Variable<String>(code);
    map['barcode'] = Variable<String>(barcode);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || uomId != null) {
      map['uom_id'] = Variable<int>(uomId);
    }
    map['uom_name'] = Variable<String>(uomName);
    map['uoms'] = Variable<String>(uoms);
    map['list_price'] = Variable<double>(listPrice);
    map['tax_ids'] = Variable<String>(taxIds);
    map['image_url'] = Variable<String>(imageUrl);
    map['active'] = Variable<bool>(active);
    map['search_text'] = Variable<String>(searchText);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      name: Value(name),
      code: Value(code),
      barcode: Value(barcode),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      category: Value(category),
      uomId: uomId == null && nullToAbsent
          ? const Value.absent()
          : Value(uomId),
      uomName: Value(uomName),
      uoms: Value(uoms),
      listPrice: Value(listPrice),
      taxIds: Value(taxIds),
      imageUrl: Value(imageUrl),
      active: Value(active),
      searchText: Value(searchText),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProductRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      code: serializer.fromJson<String>(json['code']),
      barcode: serializer.fromJson<String>(json['barcode']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      category: serializer.fromJson<String>(json['category']),
      uomId: serializer.fromJson<int?>(json['uomId']),
      uomName: serializer.fromJson<String>(json['uomName']),
      uoms: serializer.fromJson<String>(json['uoms']),
      listPrice: serializer.fromJson<double>(json['listPrice']),
      taxIds: serializer.fromJson<String>(json['taxIds']),
      imageUrl: serializer.fromJson<String>(json['imageUrl']),
      active: serializer.fromJson<bool>(json['active']),
      searchText: serializer.fromJson<String>(json['searchText']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'code': serializer.toJson<String>(code),
      'barcode': serializer.toJson<String>(barcode),
      'categoryId': serializer.toJson<int?>(categoryId),
      'category': serializer.toJson<String>(category),
      'uomId': serializer.toJson<int?>(uomId),
      'uomName': serializer.toJson<String>(uomName),
      'uoms': serializer.toJson<String>(uoms),
      'listPrice': serializer.toJson<double>(listPrice),
      'taxIds': serializer.toJson<String>(taxIds),
      'imageUrl': serializer.toJson<String>(imageUrl),
      'active': serializer.toJson<bool>(active),
      'searchText': serializer.toJson<String>(searchText),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  ProductRow copyWith({
    int? id,
    String? name,
    String? code,
    String? barcode,
    Value<int?> categoryId = const Value.absent(),
    String? category,
    Value<int?> uomId = const Value.absent(),
    String? uomName,
    String? uoms,
    double? listPrice,
    String? taxIds,
    String? imageUrl,
    bool? active,
    String? searchText,
    String? updatedAt,
  }) => ProductRow(
    id: id ?? this.id,
    name: name ?? this.name,
    code: code ?? this.code,
    barcode: barcode ?? this.barcode,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    category: category ?? this.category,
    uomId: uomId.present ? uomId.value : this.uomId,
    uomName: uomName ?? this.uomName,
    uoms: uoms ?? this.uoms,
    listPrice: listPrice ?? this.listPrice,
    taxIds: taxIds ?? this.taxIds,
    imageUrl: imageUrl ?? this.imageUrl,
    active: active ?? this.active,
    searchText: searchText ?? this.searchText,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProductRow copyWithCompanion(ProductsCompanion data) {
    return ProductRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      code: data.code.present ? data.code.value : this.code,
      barcode: data.barcode.present ? data.barcode.value : this.barcode,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      category: data.category.present ? data.category.value : this.category,
      uomId: data.uomId.present ? data.uomId.value : this.uomId,
      uomName: data.uomName.present ? data.uomName.value : this.uomName,
      uoms: data.uoms.present ? data.uoms.value : this.uoms,
      listPrice: data.listPrice.present ? data.listPrice.value : this.listPrice,
      taxIds: data.taxIds.present ? data.taxIds.value : this.taxIds,
      imageUrl: data.imageUrl.present ? data.imageUrl.value : this.imageUrl,
      active: data.active.present ? data.active.value : this.active,
      searchText: data.searchText.present
          ? data.searchText.value
          : this.searchText,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('barcode: $barcode, ')
          ..write('categoryId: $categoryId, ')
          ..write('category: $category, ')
          ..write('uomId: $uomId, ')
          ..write('uomName: $uomName, ')
          ..write('uoms: $uoms, ')
          ..write('listPrice: $listPrice, ')
          ..write('taxIds: $taxIds, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('active: $active, ')
          ..write('searchText: $searchText, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    code,
    barcode,
    categoryId,
    category,
    uomId,
    uomName,
    uoms,
    listPrice,
    taxIds,
    imageUrl,
    active,
    searchText,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.code == this.code &&
          other.barcode == this.barcode &&
          other.categoryId == this.categoryId &&
          other.category == this.category &&
          other.uomId == this.uomId &&
          other.uomName == this.uomName &&
          other.uoms == this.uoms &&
          other.listPrice == this.listPrice &&
          other.taxIds == this.taxIds &&
          other.imageUrl == this.imageUrl &&
          other.active == this.active &&
          other.searchText == this.searchText &&
          other.updatedAt == this.updatedAt);
}

class ProductsCompanion extends UpdateCompanion<ProductRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> code;
  final Value<String> barcode;
  final Value<int?> categoryId;
  final Value<String> category;
  final Value<int?> uomId;
  final Value<String> uomName;
  final Value<String> uoms;
  final Value<double> listPrice;
  final Value<String> taxIds;
  final Value<String> imageUrl;
  final Value<bool> active;
  final Value<String> searchText;
  final Value<String> updatedAt;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.code = const Value.absent(),
    this.barcode = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.category = const Value.absent(),
    this.uomId = const Value.absent(),
    this.uomName = const Value.absent(),
    this.uoms = const Value.absent(),
    this.listPrice = const Value.absent(),
    this.taxIds = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.active = const Value.absent(),
    this.searchText = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProductsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.code = const Value.absent(),
    this.barcode = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.category = const Value.absent(),
    this.uomId = const Value.absent(),
    this.uomName = const Value.absent(),
    this.uoms = const Value.absent(),
    this.listPrice = const Value.absent(),
    this.taxIds = const Value.absent(),
    this.imageUrl = const Value.absent(),
    this.active = const Value.absent(),
    this.searchText = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name);
  static Insertable<ProductRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? code,
    Expression<String>? barcode,
    Expression<int>? categoryId,
    Expression<String>? category,
    Expression<int>? uomId,
    Expression<String>? uomName,
    Expression<String>? uoms,
    Expression<double>? listPrice,
    Expression<String>? taxIds,
    Expression<String>? imageUrl,
    Expression<bool>? active,
    Expression<String>? searchText,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (code != null) 'code': code,
      if (barcode != null) 'barcode': barcode,
      if (categoryId != null) 'category_id': categoryId,
      if (category != null) 'category': category,
      if (uomId != null) 'uom_id': uomId,
      if (uomName != null) 'uom_name': uomName,
      if (uoms != null) 'uoms': uoms,
      if (listPrice != null) 'list_price': listPrice,
      if (taxIds != null) 'tax_ids': taxIds,
      if (imageUrl != null) 'image_url': imageUrl,
      if (active != null) 'active': active,
      if (searchText != null) 'search_text': searchText,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProductsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? code,
    Value<String>? barcode,
    Value<int?>? categoryId,
    Value<String>? category,
    Value<int?>? uomId,
    Value<String>? uomName,
    Value<String>? uoms,
    Value<double>? listPrice,
    Value<String>? taxIds,
    Value<String>? imageUrl,
    Value<bool>? active,
    Value<String>? searchText,
    Value<String>? updatedAt,
  }) {
    return ProductsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      code: code ?? this.code,
      barcode: barcode ?? this.barcode,
      categoryId: categoryId ?? this.categoryId,
      category: category ?? this.category,
      uomId: uomId ?? this.uomId,
      uomName: uomName ?? this.uomName,
      uoms: uoms ?? this.uoms,
      listPrice: listPrice ?? this.listPrice,
      taxIds: taxIds ?? this.taxIds,
      imageUrl: imageUrl ?? this.imageUrl,
      active: active ?? this.active,
      searchText: searchText ?? this.searchText,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (barcode.present) {
      map['barcode'] = Variable<String>(barcode.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (uomId.present) {
      map['uom_id'] = Variable<int>(uomId.value);
    }
    if (uomName.present) {
      map['uom_name'] = Variable<String>(uomName.value);
    }
    if (uoms.present) {
      map['uoms'] = Variable<String>(uoms.value);
    }
    if (listPrice.present) {
      map['list_price'] = Variable<double>(listPrice.value);
    }
    if (taxIds.present) {
      map['tax_ids'] = Variable<String>(taxIds.value);
    }
    if (imageUrl.present) {
      map['image_url'] = Variable<String>(imageUrl.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (searchText.present) {
      map['search_text'] = Variable<String>(searchText.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('barcode: $barcode, ')
          ..write('categoryId: $categoryId, ')
          ..write('category: $category, ')
          ..write('uomId: $uomId, ')
          ..write('uomName: $uomName, ')
          ..write('uoms: $uoms, ')
          ..write('listPrice: $listPrice, ')
          ..write('taxIds: $taxIds, ')
          ..write('imageUrl: $imageUrl, ')
          ..write('active: $active, ')
          ..write('searchText: $searchText, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ProductBarcodesTable extends ProductBarcodes
    with TableInfo<$ProductBarcodesTable, ProductBarcodeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductBarcodesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _barcodeMeta = const VerificationMeta(
    'barcode',
  );
  @override
  late final GeneratedColumn<String> barcode = GeneratedColumn<String>(
    'barcode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uomIdMeta = const VerificationMeta('uomId');
  @override
  late final GeneratedColumn<int> uomId = GeneratedColumn<int>(
    'uom_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _factorMeta = const VerificationMeta('factor');
  @override
  late final GeneratedColumn<double> factor = GeneratedColumn<double>(
    'factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  @override
  List<GeneratedColumn> get $columns => [barcode, productId, uomId, factor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_barcodes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductBarcodeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('barcode')) {
      context.handle(
        _barcodeMeta,
        barcode.isAcceptableOrUnknown(data['barcode']!, _barcodeMeta),
      );
    } else if (isInserting) {
      context.missing(_barcodeMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('uom_id')) {
      context.handle(
        _uomIdMeta,
        uomId.isAcceptableOrUnknown(data['uom_id']!, _uomIdMeta),
      );
    }
    if (data.containsKey('factor')) {
      context.handle(
        _factorMeta,
        factor.isAcceptableOrUnknown(data['factor']!, _factorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {barcode};
  @override
  ProductBarcodeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductBarcodeRow(
      barcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}barcode'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      uomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}uom_id'],
      ),
      factor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}factor'],
      )!,
    );
  }

  @override
  $ProductBarcodesTable createAlias(String alias) {
    return $ProductBarcodesTable(attachedDatabase, alias);
  }
}

class ProductBarcodeRow extends DataClass
    implements Insertable<ProductBarcodeRow> {
  final String barcode;
  final int productId;
  final int? uomId;
  final double factor;
  const ProductBarcodeRow({
    required this.barcode,
    required this.productId,
    this.uomId,
    required this.factor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['barcode'] = Variable<String>(barcode);
    map['product_id'] = Variable<int>(productId);
    if (!nullToAbsent || uomId != null) {
      map['uom_id'] = Variable<int>(uomId);
    }
    map['factor'] = Variable<double>(factor);
    return map;
  }

  ProductBarcodesCompanion toCompanion(bool nullToAbsent) {
    return ProductBarcodesCompanion(
      barcode: Value(barcode),
      productId: Value(productId),
      uomId: uomId == null && nullToAbsent
          ? const Value.absent()
          : Value(uomId),
      factor: Value(factor),
    );
  }

  factory ProductBarcodeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductBarcodeRow(
      barcode: serializer.fromJson<String>(json['barcode']),
      productId: serializer.fromJson<int>(json['productId']),
      uomId: serializer.fromJson<int?>(json['uomId']),
      factor: serializer.fromJson<double>(json['factor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'barcode': serializer.toJson<String>(barcode),
      'productId': serializer.toJson<int>(productId),
      'uomId': serializer.toJson<int?>(uomId),
      'factor': serializer.toJson<double>(factor),
    };
  }

  ProductBarcodeRow copyWith({
    String? barcode,
    int? productId,
    Value<int?> uomId = const Value.absent(),
    double? factor,
  }) => ProductBarcodeRow(
    barcode: barcode ?? this.barcode,
    productId: productId ?? this.productId,
    uomId: uomId.present ? uomId.value : this.uomId,
    factor: factor ?? this.factor,
  );
  ProductBarcodeRow copyWithCompanion(ProductBarcodesCompanion data) {
    return ProductBarcodeRow(
      barcode: data.barcode.present ? data.barcode.value : this.barcode,
      productId: data.productId.present ? data.productId.value : this.productId,
      uomId: data.uomId.present ? data.uomId.value : this.uomId,
      factor: data.factor.present ? data.factor.value : this.factor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductBarcodeRow(')
          ..write('barcode: $barcode, ')
          ..write('productId: $productId, ')
          ..write('uomId: $uomId, ')
          ..write('factor: $factor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(barcode, productId, uomId, factor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductBarcodeRow &&
          other.barcode == this.barcode &&
          other.productId == this.productId &&
          other.uomId == this.uomId &&
          other.factor == this.factor);
}

class ProductBarcodesCompanion extends UpdateCompanion<ProductBarcodeRow> {
  final Value<String> barcode;
  final Value<int> productId;
  final Value<int?> uomId;
  final Value<double> factor;
  final Value<int> rowid;
  const ProductBarcodesCompanion({
    this.barcode = const Value.absent(),
    this.productId = const Value.absent(),
    this.uomId = const Value.absent(),
    this.factor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductBarcodesCompanion.insert({
    required String barcode,
    required int productId,
    this.uomId = const Value.absent(),
    this.factor = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : barcode = Value(barcode),
       productId = Value(productId);
  static Insertable<ProductBarcodeRow> custom({
    Expression<String>? barcode,
    Expression<int>? productId,
    Expression<int>? uomId,
    Expression<double>? factor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (barcode != null) 'barcode': barcode,
      if (productId != null) 'product_id': productId,
      if (uomId != null) 'uom_id': uomId,
      if (factor != null) 'factor': factor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductBarcodesCompanion copyWith({
    Value<String>? barcode,
    Value<int>? productId,
    Value<int?>? uomId,
    Value<double>? factor,
    Value<int>? rowid,
  }) {
    return ProductBarcodesCompanion(
      barcode: barcode ?? this.barcode,
      productId: productId ?? this.productId,
      uomId: uomId ?? this.uomId,
      factor: factor ?? this.factor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (barcode.present) {
      map['barcode'] = Variable<String>(barcode.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (uomId.present) {
      map['uom_id'] = Variable<int>(uomId.value);
    }
    if (factor.present) {
      map['factor'] = Variable<double>(factor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductBarcodesCompanion(')
          ..write('barcode: $barcode, ')
          ..write('productId: $productId, ')
          ..write('uomId: $uomId, ')
          ..write('factor: $factor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TaxesTable extends Taxes with TableInfo<$TaxesTable, TaxRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TaxesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _priceIncludeMeta = const VerificationMeta(
    'priceInclude',
  );
  @override
  late final GeneratedColumn<bool> priceInclude = GeneratedColumn<bool>(
    'price_include',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("price_include" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, amount, priceInclude];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'taxes';
  @override
  VerificationContext validateIntegrity(
    Insertable<TaxRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('price_include')) {
      context.handle(
        _priceIncludeMeta,
        priceInclude.isAcceptableOrUnknown(
          data['price_include']!,
          _priceIncludeMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TaxRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TaxRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      priceInclude: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}price_include'],
      )!,
    );
  }

  @override
  $TaxesTable createAlias(String alias) {
    return $TaxesTable(attachedDatabase, alias);
  }
}

class TaxRow extends DataClass implements Insertable<TaxRow> {
  final int id;
  final String name;
  final double amount;
  final bool priceInclude;
  const TaxRow({
    required this.id,
    required this.name,
    required this.amount,
    required this.priceInclude,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['amount'] = Variable<double>(amount);
    map['price_include'] = Variable<bool>(priceInclude);
    return map;
  }

  TaxesCompanion toCompanion(bool nullToAbsent) {
    return TaxesCompanion(
      id: Value(id),
      name: Value(name),
      amount: Value(amount),
      priceInclude: Value(priceInclude),
    );
  }

  factory TaxRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TaxRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      amount: serializer.fromJson<double>(json['amount']),
      priceInclude: serializer.fromJson<bool>(json['priceInclude']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'amount': serializer.toJson<double>(amount),
      'priceInclude': serializer.toJson<bool>(priceInclude),
    };
  }

  TaxRow copyWith({
    int? id,
    String? name,
    double? amount,
    bool? priceInclude,
  }) => TaxRow(
    id: id ?? this.id,
    name: name ?? this.name,
    amount: amount ?? this.amount,
    priceInclude: priceInclude ?? this.priceInclude,
  );
  TaxRow copyWithCompanion(TaxesCompanion data) {
    return TaxRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      amount: data.amount.present ? data.amount.value : this.amount,
      priceInclude: data.priceInclude.present
          ? data.priceInclude.value
          : this.priceInclude,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TaxRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('priceInclude: $priceInclude')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, amount, priceInclude);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TaxRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.amount == this.amount &&
          other.priceInclude == this.priceInclude);
}

class TaxesCompanion extends UpdateCompanion<TaxRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> amount;
  final Value<bool> priceInclude;
  const TaxesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.priceInclude = const Value.absent(),
  });
  TaxesCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.amount = const Value.absent(),
    this.priceInclude = const Value.absent(),
  });
  static Insertable<TaxRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? amount,
    Expression<bool>? priceInclude,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (amount != null) 'amount': amount,
      if (priceInclude != null) 'price_include': priceInclude,
    });
  }

  TaxesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? amount,
    Value<bool>? priceInclude,
  }) {
    return TaxesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      priceInclude: priceInclude ?? this.priceInclude,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (priceInclude.present) {
      map['price_include'] = Variable<bool>(priceInclude.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TaxesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('amount: $amount, ')
          ..write('priceInclude: $priceInclude')
          ..write(')'))
        .toString();
  }
}

class $FiscalPositionsTable extends FiscalPositions
    with TableInfo<$FiscalPositionsTable, FiscalPositionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FiscalPositionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _taxMapMeta = const VerificationMeta('taxMap');
  @override
  late final GeneratedColumn<String> taxMap = GeneratedColumn<String>(
    'tax_map',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, taxMap];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fiscal_positions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FiscalPositionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('tax_map')) {
      context.handle(
        _taxMapMeta,
        taxMap.isAcceptableOrUnknown(data['tax_map']!, _taxMapMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FiscalPositionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FiscalPositionRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      taxMap: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tax_map'],
      )!,
    );
  }

  @override
  $FiscalPositionsTable createAlias(String alias) {
    return $FiscalPositionsTable(attachedDatabase, alias);
  }
}

class FiscalPositionRow extends DataClass
    implements Insertable<FiscalPositionRow> {
  final int id;
  final String name;

  /// JSON `{"3": []}`: source tax id to replacement ids.
  final String taxMap;
  const FiscalPositionRow({
    required this.id,
    required this.name,
    required this.taxMap,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['tax_map'] = Variable<String>(taxMap);
    return map;
  }

  FiscalPositionsCompanion toCompanion(bool nullToAbsent) {
    return FiscalPositionsCompanion(
      id: Value(id),
      name: Value(name),
      taxMap: Value(taxMap),
    );
  }

  factory FiscalPositionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FiscalPositionRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      taxMap: serializer.fromJson<String>(json['taxMap']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'taxMap': serializer.toJson<String>(taxMap),
    };
  }

  FiscalPositionRow copyWith({int? id, String? name, String? taxMap}) =>
      FiscalPositionRow(
        id: id ?? this.id,
        name: name ?? this.name,
        taxMap: taxMap ?? this.taxMap,
      );
  FiscalPositionRow copyWithCompanion(FiscalPositionsCompanion data) {
    return FiscalPositionRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      taxMap: data.taxMap.present ? data.taxMap.value : this.taxMap,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FiscalPositionRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('taxMap: $taxMap')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, taxMap);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FiscalPositionRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.taxMap == this.taxMap);
}

class FiscalPositionsCompanion extends UpdateCompanion<FiscalPositionRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> taxMap;
  const FiscalPositionsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.taxMap = const Value.absent(),
  });
  FiscalPositionsCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.taxMap = const Value.absent(),
  });
  static Insertable<FiscalPositionRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? taxMap,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (taxMap != null) 'tax_map': taxMap,
    });
  }

  FiscalPositionsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? taxMap,
  }) {
    return FiscalPositionsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      taxMap: taxMap ?? this.taxMap,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (taxMap.present) {
      map['tax_map'] = Variable<String>(taxMap.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FiscalPositionsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('taxMap: $taxMap')
          ..write(')'))
        .toString();
  }
}

class $PricelistsTable extends Pricelists
    with TableInfo<$PricelistsTable, PricelistRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PricelistsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _versionMeta = const VerificationMeta(
    'version',
  );
  @override
  late final GeneratedColumn<String> version = GeneratedColumn<String>(
    'version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, version];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pricelists';
  @override
  VerificationContext validateIntegrity(
    Insertable<PricelistRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('version')) {
      context.handle(
        _versionMeta,
        version.isAcceptableOrUnknown(data['version']!, _versionMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PricelistRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PricelistRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      version: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}version'],
      )!,
    );
  }

  @override
  $PricelistsTable createAlias(String alias) {
    return $PricelistsTable(attachedDatabase, alias);
  }
}

class PricelistRow extends DataClass implements Insertable<PricelistRow> {
  final int id;
  final String name;
  final String version;
  const PricelistRow({
    required this.id,
    required this.name,
    required this.version,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['version'] = Variable<String>(version);
    return map;
  }

  PricelistsCompanion toCompanion(bool nullToAbsent) {
    return PricelistsCompanion(
      id: Value(id),
      name: Value(name),
      version: Value(version),
    );
  }

  factory PricelistRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PricelistRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      version: serializer.fromJson<String>(json['version']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'version': serializer.toJson<String>(version),
    };
  }

  PricelistRow copyWith({int? id, String? name, String? version}) =>
      PricelistRow(
        id: id ?? this.id,
        name: name ?? this.name,
        version: version ?? this.version,
      );
  PricelistRow copyWithCompanion(PricelistsCompanion data) {
    return PricelistRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      version: data.version.present ? data.version.value : this.version,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PricelistRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('version: $version')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, version);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PricelistRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.version == this.version);
}

class PricelistsCompanion extends UpdateCompanion<PricelistRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> version;
  const PricelistsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.version = const Value.absent(),
  });
  PricelistsCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.version = const Value.absent(),
  });
  static Insertable<PricelistRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? version,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (version != null) 'version': version,
    });
  }

  PricelistsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? version,
  }) {
    return PricelistsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      version: version ?? this.version,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (version.present) {
      map['version'] = Variable<String>(version.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PricelistsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('version: $version')
          ..write(')'))
        .toString();
  }
}

class $PricelistTiersTable extends PricelistTiers
    with TableInfo<$PricelistTiersTable, PricelistTierRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PricelistTiersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pricelistIdMeta = const VerificationMeta(
    'pricelistId',
  );
  @override
  late final GeneratedColumn<int> pricelistId = GeneratedColumn<int>(
    'pricelist_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _minQtyMeta = const VerificationMeta('minQty');
  @override
  late final GeneratedColumn<double> minQty = GeneratedColumn<double>(
    'min_qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [pricelistId, productId, minQty, price];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pricelist_tiers';
  @override
  VerificationContext validateIntegrity(
    Insertable<PricelistTierRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pricelist_id')) {
      context.handle(
        _pricelistIdMeta,
        pricelistId.isAcceptableOrUnknown(
          data['pricelist_id']!,
          _pricelistIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pricelistIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('min_qty')) {
      context.handle(
        _minQtyMeta,
        minQty.isAcceptableOrUnknown(data['min_qty']!, _minQtyMeta),
      );
    } else if (isInserting) {
      context.missing(_minQtyMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pricelistId, productId, minQty};
  @override
  PricelistTierRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PricelistTierRow(
      pricelistId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pricelist_id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      minQty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}min_qty'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price'],
      )!,
    );
  }

  @override
  $PricelistTiersTable createAlias(String alias) {
    return $PricelistTiersTable(attachedDatabase, alias);
  }
}

class PricelistTierRow extends DataClass
    implements Insertable<PricelistTierRow> {
  final int pricelistId;
  final int productId;
  final double minQty;
  final double price;
  const PricelistTierRow({
    required this.pricelistId,
    required this.productId,
    required this.minQty,
    required this.price,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pricelist_id'] = Variable<int>(pricelistId);
    map['product_id'] = Variable<int>(productId);
    map['min_qty'] = Variable<double>(minQty);
    map['price'] = Variable<double>(price);
    return map;
  }

  PricelistTiersCompanion toCompanion(bool nullToAbsent) {
    return PricelistTiersCompanion(
      pricelistId: Value(pricelistId),
      productId: Value(productId),
      minQty: Value(minQty),
      price: Value(price),
    );
  }

  factory PricelistTierRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PricelistTierRow(
      pricelistId: serializer.fromJson<int>(json['pricelistId']),
      productId: serializer.fromJson<int>(json['productId']),
      minQty: serializer.fromJson<double>(json['minQty']),
      price: serializer.fromJson<double>(json['price']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pricelistId': serializer.toJson<int>(pricelistId),
      'productId': serializer.toJson<int>(productId),
      'minQty': serializer.toJson<double>(minQty),
      'price': serializer.toJson<double>(price),
    };
  }

  PricelistTierRow copyWith({
    int? pricelistId,
    int? productId,
    double? minQty,
    double? price,
  }) => PricelistTierRow(
    pricelistId: pricelistId ?? this.pricelistId,
    productId: productId ?? this.productId,
    minQty: minQty ?? this.minQty,
    price: price ?? this.price,
  );
  PricelistTierRow copyWithCompanion(PricelistTiersCompanion data) {
    return PricelistTierRow(
      pricelistId: data.pricelistId.present
          ? data.pricelistId.value
          : this.pricelistId,
      productId: data.productId.present ? data.productId.value : this.productId,
      minQty: data.minQty.present ? data.minQty.value : this.minQty,
      price: data.price.present ? data.price.value : this.price,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PricelistTierRow(')
          ..write('pricelistId: $pricelistId, ')
          ..write('productId: $productId, ')
          ..write('minQty: $minQty, ')
          ..write('price: $price')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(pricelistId, productId, minQty, price);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PricelistTierRow &&
          other.pricelistId == this.pricelistId &&
          other.productId == this.productId &&
          other.minQty == this.minQty &&
          other.price == this.price);
}

class PricelistTiersCompanion extends UpdateCompanion<PricelistTierRow> {
  final Value<int> pricelistId;
  final Value<int> productId;
  final Value<double> minQty;
  final Value<double> price;
  final Value<int> rowid;
  const PricelistTiersCompanion({
    this.pricelistId = const Value.absent(),
    this.productId = const Value.absent(),
    this.minQty = const Value.absent(),
    this.price = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PricelistTiersCompanion.insert({
    required int pricelistId,
    required int productId,
    required double minQty,
    required double price,
    this.rowid = const Value.absent(),
  }) : pricelistId = Value(pricelistId),
       productId = Value(productId),
       minQty = Value(minQty),
       price = Value(price);
  static Insertable<PricelistTierRow> custom({
    Expression<int>? pricelistId,
    Expression<int>? productId,
    Expression<double>? minQty,
    Expression<double>? price,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (pricelistId != null) 'pricelist_id': pricelistId,
      if (productId != null) 'product_id': productId,
      if (minQty != null) 'min_qty': minQty,
      if (price != null) 'price': price,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PricelistTiersCompanion copyWith({
    Value<int>? pricelistId,
    Value<int>? productId,
    Value<double>? minQty,
    Value<double>? price,
    Value<int>? rowid,
  }) {
    return PricelistTiersCompanion(
      pricelistId: pricelistId ?? this.pricelistId,
      productId: productId ?? this.productId,
      minQty: minQty ?? this.minQty,
      price: price ?? this.price,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pricelistId.present) {
      map['pricelist_id'] = Variable<int>(pricelistId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (minQty.present) {
      map['min_qty'] = Variable<double>(minQty.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PricelistTiersCompanion(')
          ..write('pricelistId: $pricelistId, ')
          ..write('productId: $productId, ')
          ..write('minQty: $minQty, ')
          ..write('price: $price, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlanDaysTable extends PlanDays with TableInfo<$PlanDaysTable, PlanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanDaysTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<String> date = GeneratedColumn<String>(
    'date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partnerIdMeta = const VerificationMeta(
    'partnerId',
  );
  @override
  late final GeneratedColumn<int> partnerId = GeneratedColumn<int>(
    'partner_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sequenceMeta = const VerificationMeta(
    'sequence',
  );
  @override
  late final GeneratedColumn<int> sequence = GeneratedColumn<int>(
    'sequence',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _routeIdMeta = const VerificationMeta(
    'routeId',
  );
  @override
  late final GeneratedColumn<int> routeId = GeneratedColumn<int>(
    'route_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doneMeta = const VerificationMeta('done');
  @override
  late final GeneratedColumn<bool> done = GeneratedColumn<bool>(
    'done',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("done" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    date,
    partnerId,
    sequence,
    routeId,
    done,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plan_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('partner_id')) {
      context.handle(
        _partnerIdMeta,
        partnerId.isAcceptableOrUnknown(data['partner_id']!, _partnerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partnerIdMeta);
    }
    if (data.containsKey('sequence')) {
      context.handle(
        _sequenceMeta,
        sequence.isAcceptableOrUnknown(data['sequence']!, _sequenceMeta),
      );
    }
    if (data.containsKey('route_id')) {
      context.handle(
        _routeIdMeta,
        routeId.isAcceptableOrUnknown(data['route_id']!, _routeIdMeta),
      );
    }
    if (data.containsKey('done')) {
      context.handle(
        _doneMeta,
        done.isAcceptableOrUnknown(data['done']!, _doneMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {date, partnerId};
  @override
  PlanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanRow(
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date'],
      )!,
      partnerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}partner_id'],
      )!,
      sequence: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence'],
      )!,
      routeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}route_id'],
      ),
      done: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}done'],
      )!,
    );
  }

  @override
  $PlanDaysTable createAlias(String alias) {
    return $PlanDaysTable(attachedDatabase, alias);
  }
}

class PlanRow extends DataClass implements Insertable<PlanRow> {
  /// `YYYY-MM-DD`.
  final String date;
  final int partnerId;
  final int sequence;
  final int? routeId;

  /// The server says the visit already happened.
  final bool done;
  const PlanRow({
    required this.date,
    required this.partnerId,
    required this.sequence,
    this.routeId,
    required this.done,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['date'] = Variable<String>(date);
    map['partner_id'] = Variable<int>(partnerId);
    map['sequence'] = Variable<int>(sequence);
    if (!nullToAbsent || routeId != null) {
      map['route_id'] = Variable<int>(routeId);
    }
    map['done'] = Variable<bool>(done);
    return map;
  }

  PlanDaysCompanion toCompanion(bool nullToAbsent) {
    return PlanDaysCompanion(
      date: Value(date),
      partnerId: Value(partnerId),
      sequence: Value(sequence),
      routeId: routeId == null && nullToAbsent
          ? const Value.absent()
          : Value(routeId),
      done: Value(done),
    );
  }

  factory PlanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanRow(
      date: serializer.fromJson<String>(json['date']),
      partnerId: serializer.fromJson<int>(json['partnerId']),
      sequence: serializer.fromJson<int>(json['sequence']),
      routeId: serializer.fromJson<int?>(json['routeId']),
      done: serializer.fromJson<bool>(json['done']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'date': serializer.toJson<String>(date),
      'partnerId': serializer.toJson<int>(partnerId),
      'sequence': serializer.toJson<int>(sequence),
      'routeId': serializer.toJson<int?>(routeId),
      'done': serializer.toJson<bool>(done),
    };
  }

  PlanRow copyWith({
    String? date,
    int? partnerId,
    int? sequence,
    Value<int?> routeId = const Value.absent(),
    bool? done,
  }) => PlanRow(
    date: date ?? this.date,
    partnerId: partnerId ?? this.partnerId,
    sequence: sequence ?? this.sequence,
    routeId: routeId.present ? routeId.value : this.routeId,
    done: done ?? this.done,
  );
  PlanRow copyWithCompanion(PlanDaysCompanion data) {
    return PlanRow(
      date: data.date.present ? data.date.value : this.date,
      partnerId: data.partnerId.present ? data.partnerId.value : this.partnerId,
      sequence: data.sequence.present ? data.sequence.value : this.sequence,
      routeId: data.routeId.present ? data.routeId.value : this.routeId,
      done: data.done.present ? data.done.value : this.done,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanRow(')
          ..write('date: $date, ')
          ..write('partnerId: $partnerId, ')
          ..write('sequence: $sequence, ')
          ..write('routeId: $routeId, ')
          ..write('done: $done')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(date, partnerId, sequence, routeId, done);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanRow &&
          other.date == this.date &&
          other.partnerId == this.partnerId &&
          other.sequence == this.sequence &&
          other.routeId == this.routeId &&
          other.done == this.done);
}

class PlanDaysCompanion extends UpdateCompanion<PlanRow> {
  final Value<String> date;
  final Value<int> partnerId;
  final Value<int> sequence;
  final Value<int?> routeId;
  final Value<bool> done;
  final Value<int> rowid;
  const PlanDaysCompanion({
    this.date = const Value.absent(),
    this.partnerId = const Value.absent(),
    this.sequence = const Value.absent(),
    this.routeId = const Value.absent(),
    this.done = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlanDaysCompanion.insert({
    required String date,
    required int partnerId,
    this.sequence = const Value.absent(),
    this.routeId = const Value.absent(),
    this.done = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : date = Value(date),
       partnerId = Value(partnerId);
  static Insertable<PlanRow> custom({
    Expression<String>? date,
    Expression<int>? partnerId,
    Expression<int>? sequence,
    Expression<int>? routeId,
    Expression<bool>? done,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (date != null) 'date': date,
      if (partnerId != null) 'partner_id': partnerId,
      if (sequence != null) 'sequence': sequence,
      if (routeId != null) 'route_id': routeId,
      if (done != null) 'done': done,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlanDaysCompanion copyWith({
    Value<String>? date,
    Value<int>? partnerId,
    Value<int>? sequence,
    Value<int?>? routeId,
    Value<bool>? done,
    Value<int>? rowid,
  }) {
    return PlanDaysCompanion(
      date: date ?? this.date,
      partnerId: partnerId ?? this.partnerId,
      sequence: sequence ?? this.sequence,
      routeId: routeId ?? this.routeId,
      done: done ?? this.done,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (date.present) {
      map['date'] = Variable<String>(date.value);
    }
    if (partnerId.present) {
      map['partner_id'] = Variable<int>(partnerId.value);
    }
    if (sequence.present) {
      map['sequence'] = Variable<int>(sequence.value);
    }
    if (routeId.present) {
      map['route_id'] = Variable<int>(routeId.value);
    }
    if (done.present) {
      map['done'] = Variable<bool>(done.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlanDaysCompanion(')
          ..write('date: $date, ')
          ..write('partnerId: $partnerId, ')
          ..write('sequence: $sequence, ')
          ..write('routeId: $routeId, ')
          ..write('done: $done, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LoadsTable extends Loads with TableInfo<$LoadsTable, LoadRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LoadsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
    'date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _linesMeta = const VerificationMeta('lines');
  @override
  late final GeneratedColumn<String> lines = GeneratedColumn<String>(
    'lines',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _localStateMeta = const VerificationMeta(
    'localState',
  );
  @override
  late final GeneratedColumn<String> localState = GeneratedColumn<String>(
    'local_state',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _receivedMeta = const VerificationMeta(
    'received',
  );
  @override
  late final GeneratedColumn<String> received = GeneratedColumn<String>(
    'received',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _localNoteMeta = const VerificationMeta(
    'localNote',
  );
  @override
  late final GeneratedColumn<String> localNote = GeneratedColumn<String>(
    'local_note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    date,
    state,
    note,
    lines,
    localState,
    received,
    localNote,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'loads';
  @override
  VerificationContext validateIntegrity(
    Insertable<LoadRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('date')) {
      context.handle(
        _dateMeta,
        date.isAcceptableOrUnknown(data['date']!, _dateMeta),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('lines')) {
      context.handle(
        _linesMeta,
        lines.isAcceptableOrUnknown(data['lines']!, _linesMeta),
      );
    }
    if (data.containsKey('local_state')) {
      context.handle(
        _localStateMeta,
        localState.isAcceptableOrUnknown(data['local_state']!, _localStateMeta),
      );
    }
    if (data.containsKey('received')) {
      context.handle(
        _receivedMeta,
        received.isAcceptableOrUnknown(data['received']!, _receivedMeta),
      );
    }
    if (data.containsKey('local_note')) {
      context.handle(
        _localNoteMeta,
        localNote.isAcceptableOrUnknown(data['local_note']!, _localNoteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LoadRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LoadRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      date: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date'],
      ),
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      lines: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lines'],
      )!,
      localState: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_state'],
      ),
      received: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}received'],
      )!,
      localNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_note'],
      )!,
    );
  }

  @override
  $LoadsTable createAlias(String alias) {
    return $LoadsTable(attachedDatabase, alias);
  }
}

class LoadRow extends DataClass implements Insertable<LoadRow> {
  final int id;
  final String name;
  final DateTime? date;

  /// Server state: `pending`, `accepted`, `disputed`.
  final String state;
  final String note;

  /// JSON list of `{product_id, uom_id, qty}`.
  final String lines;

  /// Set when this device accepted the load and the server has not confirmed yet: `accepted` or `disputed`.
  final String? localState;

  /// JSON list of `{product_id, uom_id, qty_received, qty_base}` accepted on this device.
  final String received;
  final String localNote;
  const LoadRow({
    required this.id,
    required this.name,
    this.date,
    required this.state,
    required this.note,
    required this.lines,
    this.localState,
    required this.received,
    required this.localNote,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || date != null) {
      map['date'] = Variable<DateTime>(date);
    }
    map['state'] = Variable<String>(state);
    map['note'] = Variable<String>(note);
    map['lines'] = Variable<String>(lines);
    if (!nullToAbsent || localState != null) {
      map['local_state'] = Variable<String>(localState);
    }
    map['received'] = Variable<String>(received);
    map['local_note'] = Variable<String>(localNote);
    return map;
  }

  LoadsCompanion toCompanion(bool nullToAbsent) {
    return LoadsCompanion(
      id: Value(id),
      name: Value(name),
      date: date == null && nullToAbsent ? const Value.absent() : Value(date),
      state: Value(state),
      note: Value(note),
      lines: Value(lines),
      localState: localState == null && nullToAbsent
          ? const Value.absent()
          : Value(localState),
      received: Value(received),
      localNote: Value(localNote),
    );
  }

  factory LoadRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LoadRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      date: serializer.fromJson<DateTime?>(json['date']),
      state: serializer.fromJson<String>(json['state']),
      note: serializer.fromJson<String>(json['note']),
      lines: serializer.fromJson<String>(json['lines']),
      localState: serializer.fromJson<String?>(json['localState']),
      received: serializer.fromJson<String>(json['received']),
      localNote: serializer.fromJson<String>(json['localNote']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'date': serializer.toJson<DateTime?>(date),
      'state': serializer.toJson<String>(state),
      'note': serializer.toJson<String>(note),
      'lines': serializer.toJson<String>(lines),
      'localState': serializer.toJson<String?>(localState),
      'received': serializer.toJson<String>(received),
      'localNote': serializer.toJson<String>(localNote),
    };
  }

  LoadRow copyWith({
    int? id,
    String? name,
    Value<DateTime?> date = const Value.absent(),
    String? state,
    String? note,
    String? lines,
    Value<String?> localState = const Value.absent(),
    String? received,
    String? localNote,
  }) => LoadRow(
    id: id ?? this.id,
    name: name ?? this.name,
    date: date.present ? date.value : this.date,
    state: state ?? this.state,
    note: note ?? this.note,
    lines: lines ?? this.lines,
    localState: localState.present ? localState.value : this.localState,
    received: received ?? this.received,
    localNote: localNote ?? this.localNote,
  );
  LoadRow copyWithCompanion(LoadsCompanion data) {
    return LoadRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      date: data.date.present ? data.date.value : this.date,
      state: data.state.present ? data.state.value : this.state,
      note: data.note.present ? data.note.value : this.note,
      lines: data.lines.present ? data.lines.value : this.lines,
      localState: data.localState.present
          ? data.localState.value
          : this.localState,
      received: data.received.present ? data.received.value : this.received,
      localNote: data.localNote.present ? data.localNote.value : this.localNote,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LoadRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('date: $date, ')
          ..write('state: $state, ')
          ..write('note: $note, ')
          ..write('lines: $lines, ')
          ..write('localState: $localState, ')
          ..write('received: $received, ')
          ..write('localNote: $localNote')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    date,
    state,
    note,
    lines,
    localState,
    received,
    localNote,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LoadRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.date == this.date &&
          other.state == this.state &&
          other.note == this.note &&
          other.lines == this.lines &&
          other.localState == this.localState &&
          other.received == this.received &&
          other.localNote == this.localNote);
}

class LoadsCompanion extends UpdateCompanion<LoadRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime?> date;
  final Value<String> state;
  final Value<String> note;
  final Value<String> lines;
  final Value<String?> localState;
  final Value<String> received;
  final Value<String> localNote;
  const LoadsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.date = const Value.absent(),
    this.state = const Value.absent(),
    this.note = const Value.absent(),
    this.lines = const Value.absent(),
    this.localState = const Value.absent(),
    this.received = const Value.absent(),
    this.localNote = const Value.absent(),
  });
  LoadsCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.date = const Value.absent(),
    this.state = const Value.absent(),
    this.note = const Value.absent(),
    this.lines = const Value.absent(),
    this.localState = const Value.absent(),
    this.received = const Value.absent(),
    this.localNote = const Value.absent(),
  });
  static Insertable<LoadRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? date,
    Expression<String>? state,
    Expression<String>? note,
    Expression<String>? lines,
    Expression<String>? localState,
    Expression<String>? received,
    Expression<String>? localNote,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (date != null) 'date': date,
      if (state != null) 'state': state,
      if (note != null) 'note': note,
      if (lines != null) 'lines': lines,
      if (localState != null) 'local_state': localState,
      if (received != null) 'received': received,
      if (localNote != null) 'local_note': localNote,
    });
  }

  LoadsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime?>? date,
    Value<String>? state,
    Value<String>? note,
    Value<String>? lines,
    Value<String?>? localState,
    Value<String>? received,
    Value<String>? localNote,
  }) {
    return LoadsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      date: date ?? this.date,
      state: state ?? this.state,
      note: note ?? this.note,
      lines: lines ?? this.lines,
      localState: localState ?? this.localState,
      received: received ?? this.received,
      localNote: localNote ?? this.localNote,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (lines.present) {
      map['lines'] = Variable<String>(lines.value);
    }
    if (localState.present) {
      map['local_state'] = Variable<String>(localState.value);
    }
    if (received.present) {
      map['received'] = Variable<String>(received.value);
    }
    if (localNote.present) {
      map['local_note'] = Variable<String>(localNote.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LoadsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('date: $date, ')
          ..write('state: $state, ')
          ..write('note: $note, ')
          ..write('lines: $lines, ')
          ..write('localState: $localState, ')
          ..write('received: $received, ')
          ..write('localNote: $localNote')
          ..write(')'))
        .toString();
  }
}

class $VanStockTable extends VanStock
    with TableInfo<$VanStockTable, VanStockRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VanStockTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<double> qty = GeneratedColumn<double>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [productId, qty];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'van_stock';
  @override
  VerificationContext validateIntegrity(
    Insertable<VanStockRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {productId};
  @override
  VanStockRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VanStockRow(
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty'],
      )!,
    );
  }

  @override
  $VanStockTable createAlias(String alias) {
    return $VanStockTable(attachedDatabase, alias);
  }
}

class VanStockRow extends DataClass implements Insertable<VanStockRow> {
  final int productId;
  final double qty;
  const VanStockRow({required this.productId, required this.qty});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['product_id'] = Variable<int>(productId);
    map['qty'] = Variable<double>(qty);
    return map;
  }

  VanStockCompanion toCompanion(bool nullToAbsent) {
    return VanStockCompanion(productId: Value(productId), qty: Value(qty));
  }

  factory VanStockRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VanStockRow(
      productId: serializer.fromJson<int>(json['productId']),
      qty: serializer.fromJson<double>(json['qty']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'productId': serializer.toJson<int>(productId),
      'qty': serializer.toJson<double>(qty),
    };
  }

  VanStockRow copyWith({int? productId, double? qty}) =>
      VanStockRow(productId: productId ?? this.productId, qty: qty ?? this.qty);
  VanStockRow copyWithCompanion(VanStockCompanion data) {
    return VanStockRow(
      productId: data.productId.present ? data.productId.value : this.productId,
      qty: data.qty.present ? data.qty.value : this.qty,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VanStockRow(')
          ..write('productId: $productId, ')
          ..write('qty: $qty')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(productId, qty);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VanStockRow &&
          other.productId == this.productId &&
          other.qty == this.qty);
}

class VanStockCompanion extends UpdateCompanion<VanStockRow> {
  final Value<int> productId;
  final Value<double> qty;
  const VanStockCompanion({
    this.productId = const Value.absent(),
    this.qty = const Value.absent(),
  });
  VanStockCompanion.insert({
    this.productId = const Value.absent(),
    this.qty = const Value.absent(),
  });
  static Insertable<VanStockRow> custom({
    Expression<int>? productId,
    Expression<double>? qty,
  }) {
    return RawValuesInsertable({
      if (productId != null) 'product_id': productId,
      if (qty != null) 'qty': qty,
    });
  }

  VanStockCompanion copyWith({Value<int>? productId, Value<double>? qty}) {
    return VanStockCompanion(
      productId: productId ?? this.productId,
      qty: qty ?? this.qty,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (qty.present) {
      map['qty'] = Variable<double>(qty.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VanStockCompanion(')
          ..write('productId: $productId, ')
          ..write('qty: $qty')
          ..write(')'))
        .toString();
  }
}

class $VisitsTable extends Visits with TableInfo<$VisitsTable, VisitRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VisitsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partnerIdMeta = const VerificationMeta(
    'partnerId',
  );
  @override
  late final GeneratedColumn<int> partnerId = GeneratedColumn<int>(
    'partner_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partnerNameMeta = const VerificationMeta(
    'partnerName',
  );
  @override
  late final GeneratedColumn<String> partnerName = GeneratedColumn<String>(
    'partner_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _businessDateMeta = const VerificationMeta(
    'businessDate',
  );
  @override
  late final GeneratedColumn<String> businessDate = GeneratedColumn<String>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _plannedMeta = const VerificationMeta(
    'planned',
  );
  @override
  late final GeneratedColumn<bool> planned = GeneratedColumn<bool>(
    'planned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("planned" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtMeta = const VerificationMeta(
    'endedAt',
  );
  @override
  late final GeneratedColumn<DateTime> endedAt = GeneratedColumn<DateTime>(
    'ended_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _outcomeMeta = const VerificationMeta(
    'outcome',
  );
  @override
  late final GeneratedColumn<String> outcome = GeneratedColumn<String>(
    'outcome',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noSaleReasonIdMeta = const VerificationMeta(
    'noSaleReasonId',
  );
  @override
  late final GeneratedColumn<int> noSaleReasonId = GeneratedColumn<int>(
    'no_sale_reason_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _accuracyMeta = const VerificationMeta(
    'accuracy',
  );
  @override
  late final GeneratedColumn<double> accuracy = GeneratedColumn<double>(
    'accuracy',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _distanceMMeta = const VerificationMeta(
    'distanceM',
  );
  @override
  late final GeneratedColumn<double> distanceM = GeneratedColumn<double>(
    'distance_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _inGeofenceMeta = const VerificationMeta(
    'inGeofence',
  );
  @override
  late final GeneratedColumn<bool> inGeofence = GeneratedColumn<bool>(
    'in_geofence',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("in_geofence" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _overrideReasonMeta = const VerificationMeta(
    'overrideReason',
  );
  @override
  late final GeneratedColumn<String> overrideReason = GeneratedColumn<String>(
    'override_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startOpUuidMeta = const VerificationMeta(
    'startOpUuid',
  );
  @override
  late final GeneratedColumn<String> startOpUuid = GeneratedColumn<String>(
    'start_op_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endOpUuidMeta = const VerificationMeta(
    'endOpUuid',
  );
  @override
  late final GeneratedColumn<String> endOpUuid = GeneratedColumn<String>(
    'end_op_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverVisitIdMeta = const VerificationMeta(
    'serverVisitId',
  );
  @override
  late final GeneratedColumn<int> serverVisitId = GeneratedColumn<int>(
    'server_visit_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    partnerId,
    partnerName,
    businessDate,
    planned,
    startedAt,
    endedAt,
    outcome,
    noSaleReasonId,
    note,
    latitude,
    longitude,
    accuracy,
    distanceM,
    inGeofence,
    overrideReason,
    startOpUuid,
    endOpUuid,
    serverVisitId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'visits';
  @override
  VerificationContext validateIntegrity(
    Insertable<VisitRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('partner_id')) {
      context.handle(
        _partnerIdMeta,
        partnerId.isAcceptableOrUnknown(data['partner_id']!, _partnerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partnerIdMeta);
    }
    if (data.containsKey('partner_name')) {
      context.handle(
        _partnerNameMeta,
        partnerName.isAcceptableOrUnknown(
          data['partner_name']!,
          _partnerNameMeta,
        ),
      );
    }
    if (data.containsKey('business_date')) {
      context.handle(
        _businessDateMeta,
        businessDate.isAcceptableOrUnknown(
          data['business_date']!,
          _businessDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_businessDateMeta);
    }
    if (data.containsKey('planned')) {
      context.handle(
        _plannedMeta,
        planned.isAcceptableOrUnknown(data['planned']!, _plannedMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('ended_at')) {
      context.handle(
        _endedAtMeta,
        endedAt.isAcceptableOrUnknown(data['ended_at']!, _endedAtMeta),
      );
    }
    if (data.containsKey('outcome')) {
      context.handle(
        _outcomeMeta,
        outcome.isAcceptableOrUnknown(data['outcome']!, _outcomeMeta),
      );
    }
    if (data.containsKey('no_sale_reason_id')) {
      context.handle(
        _noSaleReasonIdMeta,
        noSaleReasonId.isAcceptableOrUnknown(
          data['no_sale_reason_id']!,
          _noSaleReasonIdMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('accuracy')) {
      context.handle(
        _accuracyMeta,
        accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta),
      );
    }
    if (data.containsKey('distance_m')) {
      context.handle(
        _distanceMMeta,
        distanceM.isAcceptableOrUnknown(data['distance_m']!, _distanceMMeta),
      );
    }
    if (data.containsKey('in_geofence')) {
      context.handle(
        _inGeofenceMeta,
        inGeofence.isAcceptableOrUnknown(data['in_geofence']!, _inGeofenceMeta),
      );
    }
    if (data.containsKey('override_reason')) {
      context.handle(
        _overrideReasonMeta,
        overrideReason.isAcceptableOrUnknown(
          data['override_reason']!,
          _overrideReasonMeta,
        ),
      );
    }
    if (data.containsKey('start_op_uuid')) {
      context.handle(
        _startOpUuidMeta,
        startOpUuid.isAcceptableOrUnknown(
          data['start_op_uuid']!,
          _startOpUuidMeta,
        ),
      );
    }
    if (data.containsKey('end_op_uuid')) {
      context.handle(
        _endOpUuidMeta,
        endOpUuid.isAcceptableOrUnknown(data['end_op_uuid']!, _endOpUuidMeta),
      );
    }
    if (data.containsKey('server_visit_id')) {
      context.handle(
        _serverVisitIdMeta,
        serverVisitId.isAcceptableOrUnknown(
          data['server_visit_id']!,
          _serverVisitIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  VisitRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return VisitRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      partnerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}partner_id'],
      )!,
      partnerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}partner_name'],
      )!,
      businessDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_date'],
      )!,
      planned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}planned'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      endedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ended_at'],
      ),
      outcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outcome'],
      ),
      noSaleReasonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}no_sale_reason_id'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      accuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy'],
      ),
      distanceM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}distance_m'],
      ),
      inGeofence: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}in_geofence'],
      )!,
      overrideReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}override_reason'],
      ),
      startOpUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}start_op_uuid'],
      ),
      endOpUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}end_op_uuid'],
      ),
      serverVisitId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_visit_id'],
      ),
    );
  }

  @override
  $VisitsTable createAlias(String alias) {
    return $VisitsTable(attachedDatabase, alias);
  }
}

class VisitRow extends DataClass implements Insertable<VisitRow> {
  final String uuid;
  final int partnerId;
  final String partnerName;
  final String businessDate;
  final bool planned;
  final DateTime startedAt;
  final DateTime? endedAt;

  /// `sale`, `no_sale`, `closed`, `skipped` (null while the visit is open).
  final String? outcome;
  final int? noSaleReasonId;
  final String note;
  final double? latitude;
  final double? longitude;
  final double? accuracy;
  final double? distanceM;
  final bool inGeofence;
  final String? overrideReason;
  final String? startOpUuid;
  final String? endOpUuid;
  final int? serverVisitId;
  const VisitRow({
    required this.uuid,
    required this.partnerId,
    required this.partnerName,
    required this.businessDate,
    required this.planned,
    required this.startedAt,
    this.endedAt,
    this.outcome,
    this.noSaleReasonId,
    required this.note,
    this.latitude,
    this.longitude,
    this.accuracy,
    this.distanceM,
    required this.inGeofence,
    this.overrideReason,
    this.startOpUuid,
    this.endOpUuid,
    this.serverVisitId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['partner_id'] = Variable<int>(partnerId);
    map['partner_name'] = Variable<String>(partnerName);
    map['business_date'] = Variable<String>(businessDate);
    map['planned'] = Variable<bool>(planned);
    map['started_at'] = Variable<DateTime>(startedAt);
    if (!nullToAbsent || endedAt != null) {
      map['ended_at'] = Variable<DateTime>(endedAt);
    }
    if (!nullToAbsent || outcome != null) {
      map['outcome'] = Variable<String>(outcome);
    }
    if (!nullToAbsent || noSaleReasonId != null) {
      map['no_sale_reason_id'] = Variable<int>(noSaleReasonId);
    }
    map['note'] = Variable<String>(note);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || accuracy != null) {
      map['accuracy'] = Variable<double>(accuracy);
    }
    if (!nullToAbsent || distanceM != null) {
      map['distance_m'] = Variable<double>(distanceM);
    }
    map['in_geofence'] = Variable<bool>(inGeofence);
    if (!nullToAbsent || overrideReason != null) {
      map['override_reason'] = Variable<String>(overrideReason);
    }
    if (!nullToAbsent || startOpUuid != null) {
      map['start_op_uuid'] = Variable<String>(startOpUuid);
    }
    if (!nullToAbsent || endOpUuid != null) {
      map['end_op_uuid'] = Variable<String>(endOpUuid);
    }
    if (!nullToAbsent || serverVisitId != null) {
      map['server_visit_id'] = Variable<int>(serverVisitId);
    }
    return map;
  }

  VisitsCompanion toCompanion(bool nullToAbsent) {
    return VisitsCompanion(
      uuid: Value(uuid),
      partnerId: Value(partnerId),
      partnerName: Value(partnerName),
      businessDate: Value(businessDate),
      planned: Value(planned),
      startedAt: Value(startedAt),
      endedAt: endedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAt),
      outcome: outcome == null && nullToAbsent
          ? const Value.absent()
          : Value(outcome),
      noSaleReasonId: noSaleReasonId == null && nullToAbsent
          ? const Value.absent()
          : Value(noSaleReasonId),
      note: Value(note),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      accuracy: accuracy == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracy),
      distanceM: distanceM == null && nullToAbsent
          ? const Value.absent()
          : Value(distanceM),
      inGeofence: Value(inGeofence),
      overrideReason: overrideReason == null && nullToAbsent
          ? const Value.absent()
          : Value(overrideReason),
      startOpUuid: startOpUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(startOpUuid),
      endOpUuid: endOpUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(endOpUuid),
      serverVisitId: serverVisitId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverVisitId),
    );
  }

  factory VisitRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return VisitRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      partnerId: serializer.fromJson<int>(json['partnerId']),
      partnerName: serializer.fromJson<String>(json['partnerName']),
      businessDate: serializer.fromJson<String>(json['businessDate']),
      planned: serializer.fromJson<bool>(json['planned']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      endedAt: serializer.fromJson<DateTime?>(json['endedAt']),
      outcome: serializer.fromJson<String?>(json['outcome']),
      noSaleReasonId: serializer.fromJson<int?>(json['noSaleReasonId']),
      note: serializer.fromJson<String>(json['note']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      accuracy: serializer.fromJson<double?>(json['accuracy']),
      distanceM: serializer.fromJson<double?>(json['distanceM']),
      inGeofence: serializer.fromJson<bool>(json['inGeofence']),
      overrideReason: serializer.fromJson<String?>(json['overrideReason']),
      startOpUuid: serializer.fromJson<String?>(json['startOpUuid']),
      endOpUuid: serializer.fromJson<String?>(json['endOpUuid']),
      serverVisitId: serializer.fromJson<int?>(json['serverVisitId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'partnerId': serializer.toJson<int>(partnerId),
      'partnerName': serializer.toJson<String>(partnerName),
      'businessDate': serializer.toJson<String>(businessDate),
      'planned': serializer.toJson<bool>(planned),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'endedAt': serializer.toJson<DateTime?>(endedAt),
      'outcome': serializer.toJson<String?>(outcome),
      'noSaleReasonId': serializer.toJson<int?>(noSaleReasonId),
      'note': serializer.toJson<String>(note),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'accuracy': serializer.toJson<double?>(accuracy),
      'distanceM': serializer.toJson<double?>(distanceM),
      'inGeofence': serializer.toJson<bool>(inGeofence),
      'overrideReason': serializer.toJson<String?>(overrideReason),
      'startOpUuid': serializer.toJson<String?>(startOpUuid),
      'endOpUuid': serializer.toJson<String?>(endOpUuid),
      'serverVisitId': serializer.toJson<int?>(serverVisitId),
    };
  }

  VisitRow copyWith({
    String? uuid,
    int? partnerId,
    String? partnerName,
    String? businessDate,
    bool? planned,
    DateTime? startedAt,
    Value<DateTime?> endedAt = const Value.absent(),
    Value<String?> outcome = const Value.absent(),
    Value<int?> noSaleReasonId = const Value.absent(),
    String? note,
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    Value<double?> accuracy = const Value.absent(),
    Value<double?> distanceM = const Value.absent(),
    bool? inGeofence,
    Value<String?> overrideReason = const Value.absent(),
    Value<String?> startOpUuid = const Value.absent(),
    Value<String?> endOpUuid = const Value.absent(),
    Value<int?> serverVisitId = const Value.absent(),
  }) => VisitRow(
    uuid: uuid ?? this.uuid,
    partnerId: partnerId ?? this.partnerId,
    partnerName: partnerName ?? this.partnerName,
    businessDate: businessDate ?? this.businessDate,
    planned: planned ?? this.planned,
    startedAt: startedAt ?? this.startedAt,
    endedAt: endedAt.present ? endedAt.value : this.endedAt,
    outcome: outcome.present ? outcome.value : this.outcome,
    noSaleReasonId: noSaleReasonId.present
        ? noSaleReasonId.value
        : this.noSaleReasonId,
    note: note ?? this.note,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    accuracy: accuracy.present ? accuracy.value : this.accuracy,
    distanceM: distanceM.present ? distanceM.value : this.distanceM,
    inGeofence: inGeofence ?? this.inGeofence,
    overrideReason: overrideReason.present
        ? overrideReason.value
        : this.overrideReason,
    startOpUuid: startOpUuid.present ? startOpUuid.value : this.startOpUuid,
    endOpUuid: endOpUuid.present ? endOpUuid.value : this.endOpUuid,
    serverVisitId: serverVisitId.present
        ? serverVisitId.value
        : this.serverVisitId,
  );
  VisitRow copyWithCompanion(VisitsCompanion data) {
    return VisitRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      partnerId: data.partnerId.present ? data.partnerId.value : this.partnerId,
      partnerName: data.partnerName.present
          ? data.partnerName.value
          : this.partnerName,
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      planned: data.planned.present ? data.planned.value : this.planned,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      endedAt: data.endedAt.present ? data.endedAt.value : this.endedAt,
      outcome: data.outcome.present ? data.outcome.value : this.outcome,
      noSaleReasonId: data.noSaleReasonId.present
          ? data.noSaleReasonId.value
          : this.noSaleReasonId,
      note: data.note.present ? data.note.value : this.note,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      distanceM: data.distanceM.present ? data.distanceM.value : this.distanceM,
      inGeofence: data.inGeofence.present
          ? data.inGeofence.value
          : this.inGeofence,
      overrideReason: data.overrideReason.present
          ? data.overrideReason.value
          : this.overrideReason,
      startOpUuid: data.startOpUuid.present
          ? data.startOpUuid.value
          : this.startOpUuid,
      endOpUuid: data.endOpUuid.present ? data.endOpUuid.value : this.endOpUuid,
      serverVisitId: data.serverVisitId.present
          ? data.serverVisitId.value
          : this.serverVisitId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('VisitRow(')
          ..write('uuid: $uuid, ')
          ..write('partnerId: $partnerId, ')
          ..write('partnerName: $partnerName, ')
          ..write('businessDate: $businessDate, ')
          ..write('planned: $planned, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('outcome: $outcome, ')
          ..write('noSaleReasonId: $noSaleReasonId, ')
          ..write('note: $note, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('accuracy: $accuracy, ')
          ..write('distanceM: $distanceM, ')
          ..write('inGeofence: $inGeofence, ')
          ..write('overrideReason: $overrideReason, ')
          ..write('startOpUuid: $startOpUuid, ')
          ..write('endOpUuid: $endOpUuid, ')
          ..write('serverVisitId: $serverVisitId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    partnerId,
    partnerName,
    businessDate,
    planned,
    startedAt,
    endedAt,
    outcome,
    noSaleReasonId,
    note,
    latitude,
    longitude,
    accuracy,
    distanceM,
    inGeofence,
    overrideReason,
    startOpUuid,
    endOpUuid,
    serverVisitId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is VisitRow &&
          other.uuid == this.uuid &&
          other.partnerId == this.partnerId &&
          other.partnerName == this.partnerName &&
          other.businessDate == this.businessDate &&
          other.planned == this.planned &&
          other.startedAt == this.startedAt &&
          other.endedAt == this.endedAt &&
          other.outcome == this.outcome &&
          other.noSaleReasonId == this.noSaleReasonId &&
          other.note == this.note &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.accuracy == this.accuracy &&
          other.distanceM == this.distanceM &&
          other.inGeofence == this.inGeofence &&
          other.overrideReason == this.overrideReason &&
          other.startOpUuid == this.startOpUuid &&
          other.endOpUuid == this.endOpUuid &&
          other.serverVisitId == this.serverVisitId);
}

class VisitsCompanion extends UpdateCompanion<VisitRow> {
  final Value<String> uuid;
  final Value<int> partnerId;
  final Value<String> partnerName;
  final Value<String> businessDate;
  final Value<bool> planned;
  final Value<DateTime> startedAt;
  final Value<DateTime?> endedAt;
  final Value<String?> outcome;
  final Value<int?> noSaleReasonId;
  final Value<String> note;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<double?> accuracy;
  final Value<double?> distanceM;
  final Value<bool> inGeofence;
  final Value<String?> overrideReason;
  final Value<String?> startOpUuid;
  final Value<String?> endOpUuid;
  final Value<int?> serverVisitId;
  final Value<int> rowid;
  const VisitsCompanion({
    this.uuid = const Value.absent(),
    this.partnerId = const Value.absent(),
    this.partnerName = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.planned = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.endedAt = const Value.absent(),
    this.outcome = const Value.absent(),
    this.noSaleReasonId = const Value.absent(),
    this.note = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.inGeofence = const Value.absent(),
    this.overrideReason = const Value.absent(),
    this.startOpUuid = const Value.absent(),
    this.endOpUuid = const Value.absent(),
    this.serverVisitId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  VisitsCompanion.insert({
    required String uuid,
    required int partnerId,
    this.partnerName = const Value.absent(),
    required String businessDate,
    this.planned = const Value.absent(),
    required DateTime startedAt,
    this.endedAt = const Value.absent(),
    this.outcome = const Value.absent(),
    this.noSaleReasonId = const Value.absent(),
    this.note = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.distanceM = const Value.absent(),
    this.inGeofence = const Value.absent(),
    this.overrideReason = const Value.absent(),
    this.startOpUuid = const Value.absent(),
    this.endOpUuid = const Value.absent(),
    this.serverVisitId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       partnerId = Value(partnerId),
       businessDate = Value(businessDate),
       startedAt = Value(startedAt);
  static Insertable<VisitRow> custom({
    Expression<String>? uuid,
    Expression<int>? partnerId,
    Expression<String>? partnerName,
    Expression<String>? businessDate,
    Expression<bool>? planned,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? endedAt,
    Expression<String>? outcome,
    Expression<int>? noSaleReasonId,
    Expression<String>? note,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? accuracy,
    Expression<double>? distanceM,
    Expression<bool>? inGeofence,
    Expression<String>? overrideReason,
    Expression<String>? startOpUuid,
    Expression<String>? endOpUuid,
    Expression<int>? serverVisitId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (partnerId != null) 'partner_id': partnerId,
      if (partnerName != null) 'partner_name': partnerName,
      if (businessDate != null) 'business_date': businessDate,
      if (planned != null) 'planned': planned,
      if (startedAt != null) 'started_at': startedAt,
      if (endedAt != null) 'ended_at': endedAt,
      if (outcome != null) 'outcome': outcome,
      if (noSaleReasonId != null) 'no_sale_reason_id': noSaleReasonId,
      if (note != null) 'note': note,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (accuracy != null) 'accuracy': accuracy,
      if (distanceM != null) 'distance_m': distanceM,
      if (inGeofence != null) 'in_geofence': inGeofence,
      if (overrideReason != null) 'override_reason': overrideReason,
      if (startOpUuid != null) 'start_op_uuid': startOpUuid,
      if (endOpUuid != null) 'end_op_uuid': endOpUuid,
      if (serverVisitId != null) 'server_visit_id': serverVisitId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  VisitsCompanion copyWith({
    Value<String>? uuid,
    Value<int>? partnerId,
    Value<String>? partnerName,
    Value<String>? businessDate,
    Value<bool>? planned,
    Value<DateTime>? startedAt,
    Value<DateTime?>? endedAt,
    Value<String?>? outcome,
    Value<int?>? noSaleReasonId,
    Value<String>? note,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<double?>? accuracy,
    Value<double?>? distanceM,
    Value<bool>? inGeofence,
    Value<String?>? overrideReason,
    Value<String?>? startOpUuid,
    Value<String?>? endOpUuid,
    Value<int?>? serverVisitId,
    Value<int>? rowid,
  }) {
    return VisitsCompanion(
      uuid: uuid ?? this.uuid,
      partnerId: partnerId ?? this.partnerId,
      partnerName: partnerName ?? this.partnerName,
      businessDate: businessDate ?? this.businessDate,
      planned: planned ?? this.planned,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      outcome: outcome ?? this.outcome,
      noSaleReasonId: noSaleReasonId ?? this.noSaleReasonId,
      note: note ?? this.note,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracy: accuracy ?? this.accuracy,
      distanceM: distanceM ?? this.distanceM,
      inGeofence: inGeofence ?? this.inGeofence,
      overrideReason: overrideReason ?? this.overrideReason,
      startOpUuid: startOpUuid ?? this.startOpUuid,
      endOpUuid: endOpUuid ?? this.endOpUuid,
      serverVisitId: serverVisitId ?? this.serverVisitId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (partnerId.present) {
      map['partner_id'] = Variable<int>(partnerId.value);
    }
    if (partnerName.present) {
      map['partner_name'] = Variable<String>(partnerName.value);
    }
    if (businessDate.present) {
      map['business_date'] = Variable<String>(businessDate.value);
    }
    if (planned.present) {
      map['planned'] = Variable<bool>(planned.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (endedAt.present) {
      map['ended_at'] = Variable<DateTime>(endedAt.value);
    }
    if (outcome.present) {
      map['outcome'] = Variable<String>(outcome.value);
    }
    if (noSaleReasonId.present) {
      map['no_sale_reason_id'] = Variable<int>(noSaleReasonId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<double>(accuracy.value);
    }
    if (distanceM.present) {
      map['distance_m'] = Variable<double>(distanceM.value);
    }
    if (inGeofence.present) {
      map['in_geofence'] = Variable<bool>(inGeofence.value);
    }
    if (overrideReason.present) {
      map['override_reason'] = Variable<String>(overrideReason.value);
    }
    if (startOpUuid.present) {
      map['start_op_uuid'] = Variable<String>(startOpUuid.value);
    }
    if (endOpUuid.present) {
      map['end_op_uuid'] = Variable<String>(endOpUuid.value);
    }
    if (serverVisitId.present) {
      map['server_visit_id'] = Variable<int>(serverVisitId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VisitsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('partnerId: $partnerId, ')
          ..write('partnerName: $partnerName, ')
          ..write('businessDate: $businessDate, ')
          ..write('planned: $planned, ')
          ..write('startedAt: $startedAt, ')
          ..write('endedAt: $endedAt, ')
          ..write('outcome: $outcome, ')
          ..write('noSaleReasonId: $noSaleReasonId, ')
          ..write('note: $note, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('accuracy: $accuracy, ')
          ..write('distanceM: $distanceM, ')
          ..write('inGeofence: $inGeofence, ')
          ..write('overrideReason: $overrideReason, ')
          ..write('startOpUuid: $startOpUuid, ')
          ..write('endOpUuid: $endOpUuid, ')
          ..write('serverVisitId: $serverVisitId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SalesTable extends Sales with TableInfo<$SalesTable, SaleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opUuidMeta = const VerificationMeta('opUuid');
  @override
  late final GeneratedColumn<String> opUuid = GeneratedColumn<String>(
    'op_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('sale'),
  );
  static const VerificationMeta _localSeqMeta = const VerificationMeta(
    'localSeq',
  );
  @override
  late final GeneratedColumn<int> localSeq = GeneratedColumn<int>(
    'local_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receiptNoMeta = const VerificationMeta(
    'receiptNo',
  );
  @override
  late final GeneratedColumn<String> receiptNo = GeneratedColumn<String>(
    'receipt_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partnerIdMeta = const VerificationMeta(
    'partnerId',
  );
  @override
  late final GeneratedColumn<int> partnerId = GeneratedColumn<int>(
    'partner_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _customerCodeMeta = const VerificationMeta(
    'customerCode',
  );
  @override
  late final GeneratedColumn<String> customerCode = GeneratedColumn<String>(
    'customer_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _customerAddressMeta = const VerificationMeta(
    'customerAddress',
  );
  @override
  late final GeneratedColumn<String> customerAddress = GeneratedColumn<String>(
    'customer_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _customerVatMeta = const VerificationMeta(
    'customerVat',
  );
  @override
  late final GeneratedColumn<String> customerVat = GeneratedColumn<String>(
    'customer_vat',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _visitUuidMeta = const VerificationMeta(
    'visitUuid',
  );
  @override
  late final GeneratedColumn<String> visitUuid = GeneratedColumn<String>(
    'visit_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _businessDateMeta = const VerificationMeta(
    'businessDate',
  );
  @override
  late final GeneratedColumn<String> businessDate = GeneratedColumn<String>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _untaxedMeta = const VerificationMeta(
    'untaxed',
  );
  @override
  late final GeneratedColumn<double> untaxed = GeneratedColumn<double>(
    'untaxed',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _taxMeta = const VerificationMeta('tax');
  @override
  late final GeneratedColumn<double> tax = GeneratedColumn<double>(
    'tax',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _paidNowMeta = const VerificationMeta(
    'paidNow',
  );
  @override
  late final GeneratedColumn<double> paidNow = GeneratedColumn<double>(
    'paid_now',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _pdcAmountMeta = const VerificationMeta(
    'pdcAmount',
  );
  @override
  late final GeneratedColumn<double> pdcAmount = GeneratedColumn<double>(
    'pdc_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _creditAmountMeta = const VerificationMeta(
    'creditAmount',
  );
  @override
  late final GeneratedColumn<double> creditAmount = GeneratedColumn<double>(
    'credit_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _changeGivenMeta = const VerificationMeta(
    'changeGiven',
  );
  @override
  late final GeneratedColumn<double> changeGiven = GeneratedColumn<double>(
    'change_given',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _balanceAfterMeta = const VerificationMeta(
    'balanceAfter',
  );
  @override
  late final GeneratedColumn<double> balanceAfter = GeneratedColumn<double>(
    'balance_after',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _signaturePathMeta = const VerificationMeta(
    'signaturePath',
  );
  @override
  late final GeneratedColumn<String> signaturePath = GeneratedColumn<String>(
    'signature_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _invoiceNameMeta = const VerificationMeta(
    'invoiceName',
  );
  @override
  late final GeneratedColumn<String> invoiceName = GeneratedColumn<String>(
    'invoice_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _invoiceIdMeta = const VerificationMeta(
    'invoiceId',
  );
  @override
  late final GeneratedColumn<int> invoiceId = GeneratedColumn<int>(
    'invoice_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverOrderIdMeta = const VerificationMeta(
    'serverOrderId',
  );
  @override
  late final GeneratedColumn<int> serverOrderId = GeneratedColumn<int>(
    'server_order_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verifyUrlMeta = const VerificationMeta(
    'verifyUrl',
  );
  @override
  late final GeneratedColumn<String> verifyUrl = GeneratedColumn<String>(
    'verify_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _flagsMeta = const VerificationMeta('flags');
  @override
  late final GeneratedColumn<String> flags = GeneratedColumn<String>(
    'flags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    opUuid,
    kind,
    localSeq,
    receiptNo,
    partnerId,
    customerName,
    customerCode,
    customerAddress,
    customerVat,
    visitUuid,
    businessDate,
    createdAt,
    untaxed,
    tax,
    total,
    paidNow,
    pdcAmount,
    creditAmount,
    changeGiven,
    balanceAfter,
    note,
    latitude,
    longitude,
    signaturePath,
    status,
    invoiceName,
    invoiceId,
    serverOrderId,
    verifyUrl,
    flags,
    lastError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sales';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('op_uuid')) {
      context.handle(
        _opUuidMeta,
        opUuid.isAcceptableOrUnknown(data['op_uuid']!, _opUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_opUuidMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('local_seq')) {
      context.handle(
        _localSeqMeta,
        localSeq.isAcceptableOrUnknown(data['local_seq']!, _localSeqMeta),
      );
    } else if (isInserting) {
      context.missing(_localSeqMeta);
    }
    if (data.containsKey('receipt_no')) {
      context.handle(
        _receiptNoMeta,
        receiptNo.isAcceptableOrUnknown(data['receipt_no']!, _receiptNoMeta),
      );
    } else if (isInserting) {
      context.missing(_receiptNoMeta);
    }
    if (data.containsKey('partner_id')) {
      context.handle(
        _partnerIdMeta,
        partnerId.isAcceptableOrUnknown(data['partner_id']!, _partnerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partnerIdMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    }
    if (data.containsKey('customer_code')) {
      context.handle(
        _customerCodeMeta,
        customerCode.isAcceptableOrUnknown(
          data['customer_code']!,
          _customerCodeMeta,
        ),
      );
    }
    if (data.containsKey('customer_address')) {
      context.handle(
        _customerAddressMeta,
        customerAddress.isAcceptableOrUnknown(
          data['customer_address']!,
          _customerAddressMeta,
        ),
      );
    }
    if (data.containsKey('customer_vat')) {
      context.handle(
        _customerVatMeta,
        customerVat.isAcceptableOrUnknown(
          data['customer_vat']!,
          _customerVatMeta,
        ),
      );
    }
    if (data.containsKey('visit_uuid')) {
      context.handle(
        _visitUuidMeta,
        visitUuid.isAcceptableOrUnknown(data['visit_uuid']!, _visitUuidMeta),
      );
    }
    if (data.containsKey('business_date')) {
      context.handle(
        _businessDateMeta,
        businessDate.isAcceptableOrUnknown(
          data['business_date']!,
          _businessDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_businessDateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('untaxed')) {
      context.handle(
        _untaxedMeta,
        untaxed.isAcceptableOrUnknown(data['untaxed']!, _untaxedMeta),
      );
    }
    if (data.containsKey('tax')) {
      context.handle(
        _taxMeta,
        tax.isAcceptableOrUnknown(data['tax']!, _taxMeta),
      );
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    }
    if (data.containsKey('paid_now')) {
      context.handle(
        _paidNowMeta,
        paidNow.isAcceptableOrUnknown(data['paid_now']!, _paidNowMeta),
      );
    }
    if (data.containsKey('pdc_amount')) {
      context.handle(
        _pdcAmountMeta,
        pdcAmount.isAcceptableOrUnknown(data['pdc_amount']!, _pdcAmountMeta),
      );
    }
    if (data.containsKey('credit_amount')) {
      context.handle(
        _creditAmountMeta,
        creditAmount.isAcceptableOrUnknown(
          data['credit_amount']!,
          _creditAmountMeta,
        ),
      );
    }
    if (data.containsKey('change_given')) {
      context.handle(
        _changeGivenMeta,
        changeGiven.isAcceptableOrUnknown(
          data['change_given']!,
          _changeGivenMeta,
        ),
      );
    }
    if (data.containsKey('balance_after')) {
      context.handle(
        _balanceAfterMeta,
        balanceAfter.isAcceptableOrUnknown(
          data['balance_after']!,
          _balanceAfterMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('signature_path')) {
      context.handle(
        _signaturePathMeta,
        signaturePath.isAcceptableOrUnknown(
          data['signature_path']!,
          _signaturePathMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('invoice_name')) {
      context.handle(
        _invoiceNameMeta,
        invoiceName.isAcceptableOrUnknown(
          data['invoice_name']!,
          _invoiceNameMeta,
        ),
      );
    }
    if (data.containsKey('invoice_id')) {
      context.handle(
        _invoiceIdMeta,
        invoiceId.isAcceptableOrUnknown(data['invoice_id']!, _invoiceIdMeta),
      );
    }
    if (data.containsKey('server_order_id')) {
      context.handle(
        _serverOrderIdMeta,
        serverOrderId.isAcceptableOrUnknown(
          data['server_order_id']!,
          _serverOrderIdMeta,
        ),
      );
    }
    if (data.containsKey('verify_url')) {
      context.handle(
        _verifyUrlMeta,
        verifyUrl.isAcceptableOrUnknown(data['verify_url']!, _verifyUrlMeta),
      );
    }
    if (data.containsKey('flags')) {
      context.handle(
        _flagsMeta,
        flags.isAcceptableOrUnknown(data['flags']!, _flagsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  SaleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      opUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op_uuid'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      localSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_seq'],
      )!,
      receiptNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_no'],
      )!,
      partnerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}partner_id'],
      )!,
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      )!,
      customerCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_code'],
      )!,
      customerAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_address'],
      )!,
      customerVat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_vat'],
      )!,
      visitUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}visit_uuid'],
      ),
      businessDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      untaxed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}untaxed'],
      )!,
      tax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tax'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total'],
      )!,
      paidNow: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}paid_now'],
      )!,
      pdcAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pdc_amount'],
      )!,
      creditAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}credit_amount'],
      )!,
      changeGiven: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}change_given'],
      )!,
      balanceAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance_after'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      signaturePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signature_path'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      invoiceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}invoice_name'],
      )!,
      invoiceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}invoice_id'],
      ),
      serverOrderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_order_id'],
      ),
      verifyUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verify_url'],
      )!,
      flags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flags'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
    );
  }

  @override
  $SalesTable createAlias(String alias) {
    return $SalesTable(attachedDatabase, alias);
  }
}

class SaleRow extends DataClass implements Insertable<SaleRow> {
  final String uuid;
  final String opUuid;

  /// `sale` or `booking`.
  final String kind;
  final int localSeq;
  final String receiptNo;
  final int partnerId;
  final String customerName;
  final String customerCode;
  final String customerAddress;
  final String customerVat;
  final String? visitUuid;
  final String businessDate;
  final DateTime createdAt;
  final double untaxed;
  final double tax;
  final double total;

  /// Cash + digital received now.
  final double paidNow;

  /// Post-dated check amount (stays on the invoice until the check clears).
  final double pdcAmount;

  /// The unpaid remainder left on credit.
  final double creditAmount;

  /// Cash given back to the customer (not part of the payments).
  final double changeGiven;

  /// Customer balance printed on the receipt (server balance + pending effects + this document).
  final double? balanceAfter;
  final String note;
  final double? latitude;
  final double? longitude;
  final String? signaturePath;
  final String status;
  final String invoiceName;
  final int? invoiceId;
  final int? serverOrderId;
  final String verifyUrl;
  final String flags;
  final String? lastError;
  const SaleRow({
    required this.uuid,
    required this.opUuid,
    required this.kind,
    required this.localSeq,
    required this.receiptNo,
    required this.partnerId,
    required this.customerName,
    required this.customerCode,
    required this.customerAddress,
    required this.customerVat,
    this.visitUuid,
    required this.businessDate,
    required this.createdAt,
    required this.untaxed,
    required this.tax,
    required this.total,
    required this.paidNow,
    required this.pdcAmount,
    required this.creditAmount,
    required this.changeGiven,
    this.balanceAfter,
    required this.note,
    this.latitude,
    this.longitude,
    this.signaturePath,
    required this.status,
    required this.invoiceName,
    this.invoiceId,
    this.serverOrderId,
    required this.verifyUrl,
    required this.flags,
    this.lastError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['op_uuid'] = Variable<String>(opUuid);
    map['kind'] = Variable<String>(kind);
    map['local_seq'] = Variable<int>(localSeq);
    map['receipt_no'] = Variable<String>(receiptNo);
    map['partner_id'] = Variable<int>(partnerId);
    map['customer_name'] = Variable<String>(customerName);
    map['customer_code'] = Variable<String>(customerCode);
    map['customer_address'] = Variable<String>(customerAddress);
    map['customer_vat'] = Variable<String>(customerVat);
    if (!nullToAbsent || visitUuid != null) {
      map['visit_uuid'] = Variable<String>(visitUuid);
    }
    map['business_date'] = Variable<String>(businessDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['untaxed'] = Variable<double>(untaxed);
    map['tax'] = Variable<double>(tax);
    map['total'] = Variable<double>(total);
    map['paid_now'] = Variable<double>(paidNow);
    map['pdc_amount'] = Variable<double>(pdcAmount);
    map['credit_amount'] = Variable<double>(creditAmount);
    map['change_given'] = Variable<double>(changeGiven);
    if (!nullToAbsent || balanceAfter != null) {
      map['balance_after'] = Variable<double>(balanceAfter);
    }
    map['note'] = Variable<String>(note);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    if (!nullToAbsent || signaturePath != null) {
      map['signature_path'] = Variable<String>(signaturePath);
    }
    map['status'] = Variable<String>(status);
    map['invoice_name'] = Variable<String>(invoiceName);
    if (!nullToAbsent || invoiceId != null) {
      map['invoice_id'] = Variable<int>(invoiceId);
    }
    if (!nullToAbsent || serverOrderId != null) {
      map['server_order_id'] = Variable<int>(serverOrderId);
    }
    map['verify_url'] = Variable<String>(verifyUrl);
    map['flags'] = Variable<String>(flags);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  SalesCompanion toCompanion(bool nullToAbsent) {
    return SalesCompanion(
      uuid: Value(uuid),
      opUuid: Value(opUuid),
      kind: Value(kind),
      localSeq: Value(localSeq),
      receiptNo: Value(receiptNo),
      partnerId: Value(partnerId),
      customerName: Value(customerName),
      customerCode: Value(customerCode),
      customerAddress: Value(customerAddress),
      customerVat: Value(customerVat),
      visitUuid: visitUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(visitUuid),
      businessDate: Value(businessDate),
      createdAt: Value(createdAt),
      untaxed: Value(untaxed),
      tax: Value(tax),
      total: Value(total),
      paidNow: Value(paidNow),
      pdcAmount: Value(pdcAmount),
      creditAmount: Value(creditAmount),
      changeGiven: Value(changeGiven),
      balanceAfter: balanceAfter == null && nullToAbsent
          ? const Value.absent()
          : Value(balanceAfter),
      note: Value(note),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      signaturePath: signaturePath == null && nullToAbsent
          ? const Value.absent()
          : Value(signaturePath),
      status: Value(status),
      invoiceName: Value(invoiceName),
      invoiceId: invoiceId == null && nullToAbsent
          ? const Value.absent()
          : Value(invoiceId),
      serverOrderId: serverOrderId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverOrderId),
      verifyUrl: Value(verifyUrl),
      flags: Value(flags),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory SaleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      opUuid: serializer.fromJson<String>(json['opUuid']),
      kind: serializer.fromJson<String>(json['kind']),
      localSeq: serializer.fromJson<int>(json['localSeq']),
      receiptNo: serializer.fromJson<String>(json['receiptNo']),
      partnerId: serializer.fromJson<int>(json['partnerId']),
      customerName: serializer.fromJson<String>(json['customerName']),
      customerCode: serializer.fromJson<String>(json['customerCode']),
      customerAddress: serializer.fromJson<String>(json['customerAddress']),
      customerVat: serializer.fromJson<String>(json['customerVat']),
      visitUuid: serializer.fromJson<String?>(json['visitUuid']),
      businessDate: serializer.fromJson<String>(json['businessDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      untaxed: serializer.fromJson<double>(json['untaxed']),
      tax: serializer.fromJson<double>(json['tax']),
      total: serializer.fromJson<double>(json['total']),
      paidNow: serializer.fromJson<double>(json['paidNow']),
      pdcAmount: serializer.fromJson<double>(json['pdcAmount']),
      creditAmount: serializer.fromJson<double>(json['creditAmount']),
      changeGiven: serializer.fromJson<double>(json['changeGiven']),
      balanceAfter: serializer.fromJson<double?>(json['balanceAfter']),
      note: serializer.fromJson<String>(json['note']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      signaturePath: serializer.fromJson<String?>(json['signaturePath']),
      status: serializer.fromJson<String>(json['status']),
      invoiceName: serializer.fromJson<String>(json['invoiceName']),
      invoiceId: serializer.fromJson<int?>(json['invoiceId']),
      serverOrderId: serializer.fromJson<int?>(json['serverOrderId']),
      verifyUrl: serializer.fromJson<String>(json['verifyUrl']),
      flags: serializer.fromJson<String>(json['flags']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'opUuid': serializer.toJson<String>(opUuid),
      'kind': serializer.toJson<String>(kind),
      'localSeq': serializer.toJson<int>(localSeq),
      'receiptNo': serializer.toJson<String>(receiptNo),
      'partnerId': serializer.toJson<int>(partnerId),
      'customerName': serializer.toJson<String>(customerName),
      'customerCode': serializer.toJson<String>(customerCode),
      'customerAddress': serializer.toJson<String>(customerAddress),
      'customerVat': serializer.toJson<String>(customerVat),
      'visitUuid': serializer.toJson<String?>(visitUuid),
      'businessDate': serializer.toJson<String>(businessDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'untaxed': serializer.toJson<double>(untaxed),
      'tax': serializer.toJson<double>(tax),
      'total': serializer.toJson<double>(total),
      'paidNow': serializer.toJson<double>(paidNow),
      'pdcAmount': serializer.toJson<double>(pdcAmount),
      'creditAmount': serializer.toJson<double>(creditAmount),
      'changeGiven': serializer.toJson<double>(changeGiven),
      'balanceAfter': serializer.toJson<double?>(balanceAfter),
      'note': serializer.toJson<String>(note),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'signaturePath': serializer.toJson<String?>(signaturePath),
      'status': serializer.toJson<String>(status),
      'invoiceName': serializer.toJson<String>(invoiceName),
      'invoiceId': serializer.toJson<int?>(invoiceId),
      'serverOrderId': serializer.toJson<int?>(serverOrderId),
      'verifyUrl': serializer.toJson<String>(verifyUrl),
      'flags': serializer.toJson<String>(flags),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  SaleRow copyWith({
    String? uuid,
    String? opUuid,
    String? kind,
    int? localSeq,
    String? receiptNo,
    int? partnerId,
    String? customerName,
    String? customerCode,
    String? customerAddress,
    String? customerVat,
    Value<String?> visitUuid = const Value.absent(),
    String? businessDate,
    DateTime? createdAt,
    double? untaxed,
    double? tax,
    double? total,
    double? paidNow,
    double? pdcAmount,
    double? creditAmount,
    double? changeGiven,
    Value<double?> balanceAfter = const Value.absent(),
    String? note,
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    Value<String?> signaturePath = const Value.absent(),
    String? status,
    String? invoiceName,
    Value<int?> invoiceId = const Value.absent(),
    Value<int?> serverOrderId = const Value.absent(),
    String? verifyUrl,
    String? flags,
    Value<String?> lastError = const Value.absent(),
  }) => SaleRow(
    uuid: uuid ?? this.uuid,
    opUuid: opUuid ?? this.opUuid,
    kind: kind ?? this.kind,
    localSeq: localSeq ?? this.localSeq,
    receiptNo: receiptNo ?? this.receiptNo,
    partnerId: partnerId ?? this.partnerId,
    customerName: customerName ?? this.customerName,
    customerCode: customerCode ?? this.customerCode,
    customerAddress: customerAddress ?? this.customerAddress,
    customerVat: customerVat ?? this.customerVat,
    visitUuid: visitUuid.present ? visitUuid.value : this.visitUuid,
    businessDate: businessDate ?? this.businessDate,
    createdAt: createdAt ?? this.createdAt,
    untaxed: untaxed ?? this.untaxed,
    tax: tax ?? this.tax,
    total: total ?? this.total,
    paidNow: paidNow ?? this.paidNow,
    pdcAmount: pdcAmount ?? this.pdcAmount,
    creditAmount: creditAmount ?? this.creditAmount,
    changeGiven: changeGiven ?? this.changeGiven,
    balanceAfter: balanceAfter.present ? balanceAfter.value : this.balanceAfter,
    note: note ?? this.note,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    signaturePath: signaturePath.present
        ? signaturePath.value
        : this.signaturePath,
    status: status ?? this.status,
    invoiceName: invoiceName ?? this.invoiceName,
    invoiceId: invoiceId.present ? invoiceId.value : this.invoiceId,
    serverOrderId: serverOrderId.present
        ? serverOrderId.value
        : this.serverOrderId,
    verifyUrl: verifyUrl ?? this.verifyUrl,
    flags: flags ?? this.flags,
    lastError: lastError.present ? lastError.value : this.lastError,
  );
  SaleRow copyWithCompanion(SalesCompanion data) {
    return SaleRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      opUuid: data.opUuid.present ? data.opUuid.value : this.opUuid,
      kind: data.kind.present ? data.kind.value : this.kind,
      localSeq: data.localSeq.present ? data.localSeq.value : this.localSeq,
      receiptNo: data.receiptNo.present ? data.receiptNo.value : this.receiptNo,
      partnerId: data.partnerId.present ? data.partnerId.value : this.partnerId,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      customerCode: data.customerCode.present
          ? data.customerCode.value
          : this.customerCode,
      customerAddress: data.customerAddress.present
          ? data.customerAddress.value
          : this.customerAddress,
      customerVat: data.customerVat.present
          ? data.customerVat.value
          : this.customerVat,
      visitUuid: data.visitUuid.present ? data.visitUuid.value : this.visitUuid,
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      untaxed: data.untaxed.present ? data.untaxed.value : this.untaxed,
      tax: data.tax.present ? data.tax.value : this.tax,
      total: data.total.present ? data.total.value : this.total,
      paidNow: data.paidNow.present ? data.paidNow.value : this.paidNow,
      pdcAmount: data.pdcAmount.present ? data.pdcAmount.value : this.pdcAmount,
      creditAmount: data.creditAmount.present
          ? data.creditAmount.value
          : this.creditAmount,
      changeGiven: data.changeGiven.present
          ? data.changeGiven.value
          : this.changeGiven,
      balanceAfter: data.balanceAfter.present
          ? data.balanceAfter.value
          : this.balanceAfter,
      note: data.note.present ? data.note.value : this.note,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      signaturePath: data.signaturePath.present
          ? data.signaturePath.value
          : this.signaturePath,
      status: data.status.present ? data.status.value : this.status,
      invoiceName: data.invoiceName.present
          ? data.invoiceName.value
          : this.invoiceName,
      invoiceId: data.invoiceId.present ? data.invoiceId.value : this.invoiceId,
      serverOrderId: data.serverOrderId.present
          ? data.serverOrderId.value
          : this.serverOrderId,
      verifyUrl: data.verifyUrl.present ? data.verifyUrl.value : this.verifyUrl,
      flags: data.flags.present ? data.flags.value : this.flags,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleRow(')
          ..write('uuid: $uuid, ')
          ..write('opUuid: $opUuid, ')
          ..write('kind: $kind, ')
          ..write('localSeq: $localSeq, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('partnerId: $partnerId, ')
          ..write('customerName: $customerName, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerAddress: $customerAddress, ')
          ..write('customerVat: $customerVat, ')
          ..write('visitUuid: $visitUuid, ')
          ..write('businessDate: $businessDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('untaxed: $untaxed, ')
          ..write('tax: $tax, ')
          ..write('total: $total, ')
          ..write('paidNow: $paidNow, ')
          ..write('pdcAmount: $pdcAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('changeGiven: $changeGiven, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('note: $note, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('signaturePath: $signaturePath, ')
          ..write('status: $status, ')
          ..write('invoiceName: $invoiceName, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('serverOrderId: $serverOrderId, ')
          ..write('verifyUrl: $verifyUrl, ')
          ..write('flags: $flags, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    uuid,
    opUuid,
    kind,
    localSeq,
    receiptNo,
    partnerId,
    customerName,
    customerCode,
    customerAddress,
    customerVat,
    visitUuid,
    businessDate,
    createdAt,
    untaxed,
    tax,
    total,
    paidNow,
    pdcAmount,
    creditAmount,
    changeGiven,
    balanceAfter,
    note,
    latitude,
    longitude,
    signaturePath,
    status,
    invoiceName,
    invoiceId,
    serverOrderId,
    verifyUrl,
    flags,
    lastError,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleRow &&
          other.uuid == this.uuid &&
          other.opUuid == this.opUuid &&
          other.kind == this.kind &&
          other.localSeq == this.localSeq &&
          other.receiptNo == this.receiptNo &&
          other.partnerId == this.partnerId &&
          other.customerName == this.customerName &&
          other.customerCode == this.customerCode &&
          other.customerAddress == this.customerAddress &&
          other.customerVat == this.customerVat &&
          other.visitUuid == this.visitUuid &&
          other.businessDate == this.businessDate &&
          other.createdAt == this.createdAt &&
          other.untaxed == this.untaxed &&
          other.tax == this.tax &&
          other.total == this.total &&
          other.paidNow == this.paidNow &&
          other.pdcAmount == this.pdcAmount &&
          other.creditAmount == this.creditAmount &&
          other.changeGiven == this.changeGiven &&
          other.balanceAfter == this.balanceAfter &&
          other.note == this.note &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.signaturePath == this.signaturePath &&
          other.status == this.status &&
          other.invoiceName == this.invoiceName &&
          other.invoiceId == this.invoiceId &&
          other.serverOrderId == this.serverOrderId &&
          other.verifyUrl == this.verifyUrl &&
          other.flags == this.flags &&
          other.lastError == this.lastError);
}

class SalesCompanion extends UpdateCompanion<SaleRow> {
  final Value<String> uuid;
  final Value<String> opUuid;
  final Value<String> kind;
  final Value<int> localSeq;
  final Value<String> receiptNo;
  final Value<int> partnerId;
  final Value<String> customerName;
  final Value<String> customerCode;
  final Value<String> customerAddress;
  final Value<String> customerVat;
  final Value<String?> visitUuid;
  final Value<String> businessDate;
  final Value<DateTime> createdAt;
  final Value<double> untaxed;
  final Value<double> tax;
  final Value<double> total;
  final Value<double> paidNow;
  final Value<double> pdcAmount;
  final Value<double> creditAmount;
  final Value<double> changeGiven;
  final Value<double?> balanceAfter;
  final Value<String> note;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String?> signaturePath;
  final Value<String> status;
  final Value<String> invoiceName;
  final Value<int?> invoiceId;
  final Value<int?> serverOrderId;
  final Value<String> verifyUrl;
  final Value<String> flags;
  final Value<String?> lastError;
  final Value<int> rowid;
  const SalesCompanion({
    this.uuid = const Value.absent(),
    this.opUuid = const Value.absent(),
    this.kind = const Value.absent(),
    this.localSeq = const Value.absent(),
    this.receiptNo = const Value.absent(),
    this.partnerId = const Value.absent(),
    this.customerName = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.customerAddress = const Value.absent(),
    this.customerVat = const Value.absent(),
    this.visitUuid = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.untaxed = const Value.absent(),
    this.tax = const Value.absent(),
    this.total = const Value.absent(),
    this.paidNow = const Value.absent(),
    this.pdcAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    this.changeGiven = const Value.absent(),
    this.balanceAfter = const Value.absent(),
    this.note = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.signaturePath = const Value.absent(),
    this.status = const Value.absent(),
    this.invoiceName = const Value.absent(),
    this.invoiceId = const Value.absent(),
    this.serverOrderId = const Value.absent(),
    this.verifyUrl = const Value.absent(),
    this.flags = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SalesCompanion.insert({
    required String uuid,
    required String opUuid,
    this.kind = const Value.absent(),
    required int localSeq,
    required String receiptNo,
    required int partnerId,
    this.customerName = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.customerAddress = const Value.absent(),
    this.customerVat = const Value.absent(),
    this.visitUuid = const Value.absent(),
    required String businessDate,
    required DateTime createdAt,
    this.untaxed = const Value.absent(),
    this.tax = const Value.absent(),
    this.total = const Value.absent(),
    this.paidNow = const Value.absent(),
    this.pdcAmount = const Value.absent(),
    this.creditAmount = const Value.absent(),
    this.changeGiven = const Value.absent(),
    this.balanceAfter = const Value.absent(),
    this.note = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.signaturePath = const Value.absent(),
    this.status = const Value.absent(),
    this.invoiceName = const Value.absent(),
    this.invoiceId = const Value.absent(),
    this.serverOrderId = const Value.absent(),
    this.verifyUrl = const Value.absent(),
    this.flags = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       opUuid = Value(opUuid),
       localSeq = Value(localSeq),
       receiptNo = Value(receiptNo),
       partnerId = Value(partnerId),
       businessDate = Value(businessDate),
       createdAt = Value(createdAt);
  static Insertable<SaleRow> custom({
    Expression<String>? uuid,
    Expression<String>? opUuid,
    Expression<String>? kind,
    Expression<int>? localSeq,
    Expression<String>? receiptNo,
    Expression<int>? partnerId,
    Expression<String>? customerName,
    Expression<String>? customerCode,
    Expression<String>? customerAddress,
    Expression<String>? customerVat,
    Expression<String>? visitUuid,
    Expression<String>? businessDate,
    Expression<DateTime>? createdAt,
    Expression<double>? untaxed,
    Expression<double>? tax,
    Expression<double>? total,
    Expression<double>? paidNow,
    Expression<double>? pdcAmount,
    Expression<double>? creditAmount,
    Expression<double>? changeGiven,
    Expression<double>? balanceAfter,
    Expression<String>? note,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? signaturePath,
    Expression<String>? status,
    Expression<String>? invoiceName,
    Expression<int>? invoiceId,
    Expression<int>? serverOrderId,
    Expression<String>? verifyUrl,
    Expression<String>? flags,
    Expression<String>? lastError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (opUuid != null) 'op_uuid': opUuid,
      if (kind != null) 'kind': kind,
      if (localSeq != null) 'local_seq': localSeq,
      if (receiptNo != null) 'receipt_no': receiptNo,
      if (partnerId != null) 'partner_id': partnerId,
      if (customerName != null) 'customer_name': customerName,
      if (customerCode != null) 'customer_code': customerCode,
      if (customerAddress != null) 'customer_address': customerAddress,
      if (customerVat != null) 'customer_vat': customerVat,
      if (visitUuid != null) 'visit_uuid': visitUuid,
      if (businessDate != null) 'business_date': businessDate,
      if (createdAt != null) 'created_at': createdAt,
      if (untaxed != null) 'untaxed': untaxed,
      if (tax != null) 'tax': tax,
      if (total != null) 'total': total,
      if (paidNow != null) 'paid_now': paidNow,
      if (pdcAmount != null) 'pdc_amount': pdcAmount,
      if (creditAmount != null) 'credit_amount': creditAmount,
      if (changeGiven != null) 'change_given': changeGiven,
      if (balanceAfter != null) 'balance_after': balanceAfter,
      if (note != null) 'note': note,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (signaturePath != null) 'signature_path': signaturePath,
      if (status != null) 'status': status,
      if (invoiceName != null) 'invoice_name': invoiceName,
      if (invoiceId != null) 'invoice_id': invoiceId,
      if (serverOrderId != null) 'server_order_id': serverOrderId,
      if (verifyUrl != null) 'verify_url': verifyUrl,
      if (flags != null) 'flags': flags,
      if (lastError != null) 'last_error': lastError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SalesCompanion copyWith({
    Value<String>? uuid,
    Value<String>? opUuid,
    Value<String>? kind,
    Value<int>? localSeq,
    Value<String>? receiptNo,
    Value<int>? partnerId,
    Value<String>? customerName,
    Value<String>? customerCode,
    Value<String>? customerAddress,
    Value<String>? customerVat,
    Value<String?>? visitUuid,
    Value<String>? businessDate,
    Value<DateTime>? createdAt,
    Value<double>? untaxed,
    Value<double>? tax,
    Value<double>? total,
    Value<double>? paidNow,
    Value<double>? pdcAmount,
    Value<double>? creditAmount,
    Value<double>? changeGiven,
    Value<double?>? balanceAfter,
    Value<String>? note,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String?>? signaturePath,
    Value<String>? status,
    Value<String>? invoiceName,
    Value<int?>? invoiceId,
    Value<int?>? serverOrderId,
    Value<String>? verifyUrl,
    Value<String>? flags,
    Value<String?>? lastError,
    Value<int>? rowid,
  }) {
    return SalesCompanion(
      uuid: uuid ?? this.uuid,
      opUuid: opUuid ?? this.opUuid,
      kind: kind ?? this.kind,
      localSeq: localSeq ?? this.localSeq,
      receiptNo: receiptNo ?? this.receiptNo,
      partnerId: partnerId ?? this.partnerId,
      customerName: customerName ?? this.customerName,
      customerCode: customerCode ?? this.customerCode,
      customerAddress: customerAddress ?? this.customerAddress,
      customerVat: customerVat ?? this.customerVat,
      visitUuid: visitUuid ?? this.visitUuid,
      businessDate: businessDate ?? this.businessDate,
      createdAt: createdAt ?? this.createdAt,
      untaxed: untaxed ?? this.untaxed,
      tax: tax ?? this.tax,
      total: total ?? this.total,
      paidNow: paidNow ?? this.paidNow,
      pdcAmount: pdcAmount ?? this.pdcAmount,
      creditAmount: creditAmount ?? this.creditAmount,
      changeGiven: changeGiven ?? this.changeGiven,
      balanceAfter: balanceAfter ?? this.balanceAfter,
      note: note ?? this.note,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      signaturePath: signaturePath ?? this.signaturePath,
      status: status ?? this.status,
      invoiceName: invoiceName ?? this.invoiceName,
      invoiceId: invoiceId ?? this.invoiceId,
      serverOrderId: serverOrderId ?? this.serverOrderId,
      verifyUrl: verifyUrl ?? this.verifyUrl,
      flags: flags ?? this.flags,
      lastError: lastError ?? this.lastError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (opUuid.present) {
      map['op_uuid'] = Variable<String>(opUuid.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (localSeq.present) {
      map['local_seq'] = Variable<int>(localSeq.value);
    }
    if (receiptNo.present) {
      map['receipt_no'] = Variable<String>(receiptNo.value);
    }
    if (partnerId.present) {
      map['partner_id'] = Variable<int>(partnerId.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (customerCode.present) {
      map['customer_code'] = Variable<String>(customerCode.value);
    }
    if (customerAddress.present) {
      map['customer_address'] = Variable<String>(customerAddress.value);
    }
    if (customerVat.present) {
      map['customer_vat'] = Variable<String>(customerVat.value);
    }
    if (visitUuid.present) {
      map['visit_uuid'] = Variable<String>(visitUuid.value);
    }
    if (businessDate.present) {
      map['business_date'] = Variable<String>(businessDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (untaxed.present) {
      map['untaxed'] = Variable<double>(untaxed.value);
    }
    if (tax.present) {
      map['tax'] = Variable<double>(tax.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (paidNow.present) {
      map['paid_now'] = Variable<double>(paidNow.value);
    }
    if (pdcAmount.present) {
      map['pdc_amount'] = Variable<double>(pdcAmount.value);
    }
    if (creditAmount.present) {
      map['credit_amount'] = Variable<double>(creditAmount.value);
    }
    if (changeGiven.present) {
      map['change_given'] = Variable<double>(changeGiven.value);
    }
    if (balanceAfter.present) {
      map['balance_after'] = Variable<double>(balanceAfter.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (signaturePath.present) {
      map['signature_path'] = Variable<String>(signaturePath.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (invoiceName.present) {
      map['invoice_name'] = Variable<String>(invoiceName.value);
    }
    if (invoiceId.present) {
      map['invoice_id'] = Variable<int>(invoiceId.value);
    }
    if (serverOrderId.present) {
      map['server_order_id'] = Variable<int>(serverOrderId.value);
    }
    if (verifyUrl.present) {
      map['verify_url'] = Variable<String>(verifyUrl.value);
    }
    if (flags.present) {
      map['flags'] = Variable<String>(flags.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalesCompanion(')
          ..write('uuid: $uuid, ')
          ..write('opUuid: $opUuid, ')
          ..write('kind: $kind, ')
          ..write('localSeq: $localSeq, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('partnerId: $partnerId, ')
          ..write('customerName: $customerName, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerAddress: $customerAddress, ')
          ..write('customerVat: $customerVat, ')
          ..write('visitUuid: $visitUuid, ')
          ..write('businessDate: $businessDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('untaxed: $untaxed, ')
          ..write('tax: $tax, ')
          ..write('total: $total, ')
          ..write('paidNow: $paidNow, ')
          ..write('pdcAmount: $pdcAmount, ')
          ..write('creditAmount: $creditAmount, ')
          ..write('changeGiven: $changeGiven, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('note: $note, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('signaturePath: $signaturePath, ')
          ..write('status: $status, ')
          ..write('invoiceName: $invoiceName, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('serverOrderId: $serverOrderId, ')
          ..write('verifyUrl: $verifyUrl, ')
          ..write('flags: $flags, ')
          ..write('lastError: $lastError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SaleLinesTable extends SaleLines
    with TableInfo<$SaleLinesTable, SaleLineRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleLinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _saleUuidMeta = const VerificationMeta(
    'saleUuid',
  );
  @override
  late final GeneratedColumn<String> saleUuid = GeneratedColumn<String>(
    'sale_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _uomIdMeta = const VerificationMeta('uomId');
  @override
  late final GeneratedColumn<int> uomId = GeneratedColumn<int>(
    'uom_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uomNameMeta = const VerificationMeta(
    'uomName',
  );
  @override
  late final GeneratedColumn<String> uomName = GeneratedColumn<String>(
    'uom_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _factorMeta = const VerificationMeta('factor');
  @override
  late final GeneratedColumn<double> factor = GeneratedColumn<double>(
    'factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<double> qty = GeneratedColumn<double>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtyBaseMeta = const VerificationMeta(
    'qtyBase',
  );
  @override
  late final GeneratedColumn<double> qtyBase = GeneratedColumn<double>(
    'qty_base',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPriceMeta = const VerificationMeta(
    'unitPrice',
  );
  @override
  late final GeneratedColumn<double> unitPrice = GeneratedColumn<double>(
    'unit_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _discountPctMeta = const VerificationMeta(
    'discountPct',
  );
  @override
  late final GeneratedColumn<double> discountPct = GeneratedColumn<double>(
    'discount_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _taxIdsMeta = const VerificationMeta('taxIds');
  @override
  late final GeneratedColumn<String> taxIds = GeneratedColumn<String>(
    'tax_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _taxPctMeta = const VerificationMeta('taxPct');
  @override
  late final GeneratedColumn<double> taxPct = GeneratedColumn<double>(
    'tax_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _untaxedMeta = const VerificationMeta(
    'untaxed',
  );
  @override
  late final GeneratedColumn<double> untaxed = GeneratedColumn<double>(
    'untaxed',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _taxMeta = const VerificationMeta('tax');
  @override
  late final GeneratedColumn<double> tax = GeneratedColumn<double>(
    'tax',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    saleUuid,
    position,
    productId,
    name,
    code,
    uomId,
    uomName,
    factor,
    qty,
    qtyBase,
    unitPrice,
    discountPct,
    taxIds,
    taxPct,
    untaxed,
    tax,
    total,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_lines';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleLineRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('sale_uuid')) {
      context.handle(
        _saleUuidMeta,
        saleUuid.isAcceptableOrUnknown(data['sale_uuid']!, _saleUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_saleUuidMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    }
    if (data.containsKey('uom_id')) {
      context.handle(
        _uomIdMeta,
        uomId.isAcceptableOrUnknown(data['uom_id']!, _uomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_uomIdMeta);
    }
    if (data.containsKey('uom_name')) {
      context.handle(
        _uomNameMeta,
        uomName.isAcceptableOrUnknown(data['uom_name']!, _uomNameMeta),
      );
    }
    if (data.containsKey('factor')) {
      context.handle(
        _factorMeta,
        factor.isAcceptableOrUnknown(data['factor']!, _factorMeta),
      );
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('qty_base')) {
      context.handle(
        _qtyBaseMeta,
        qtyBase.isAcceptableOrUnknown(data['qty_base']!, _qtyBaseMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyBaseMeta);
    }
    if (data.containsKey('unit_price')) {
      context.handle(
        _unitPriceMeta,
        unitPrice.isAcceptableOrUnknown(data['unit_price']!, _unitPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_unitPriceMeta);
    }
    if (data.containsKey('discount_pct')) {
      context.handle(
        _discountPctMeta,
        discountPct.isAcceptableOrUnknown(
          data['discount_pct']!,
          _discountPctMeta,
        ),
      );
    }
    if (data.containsKey('tax_ids')) {
      context.handle(
        _taxIdsMeta,
        taxIds.isAcceptableOrUnknown(data['tax_ids']!, _taxIdsMeta),
      );
    }
    if (data.containsKey('tax_pct')) {
      context.handle(
        _taxPctMeta,
        taxPct.isAcceptableOrUnknown(data['tax_pct']!, _taxPctMeta),
      );
    }
    if (data.containsKey('untaxed')) {
      context.handle(
        _untaxedMeta,
        untaxed.isAcceptableOrUnknown(data['untaxed']!, _untaxedMeta),
      );
    }
    if (data.containsKey('tax')) {
      context.handle(
        _taxMeta,
        tax.isAcceptableOrUnknown(data['tax']!, _taxMeta),
      );
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SaleLineRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleLineRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      saleUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_uuid'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      uomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}uom_id'],
      )!,
      uomName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uom_name'],
      )!,
      factor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}factor'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty'],
      )!,
      qtyBase: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty_base'],
      )!,
      unitPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}unit_price'],
      )!,
      discountPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}discount_pct'],
      )!,
      taxIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tax_ids'],
      )!,
      taxPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tax_pct'],
      )!,
      untaxed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}untaxed'],
      )!,
      tax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tax'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
    );
  }

  @override
  $SaleLinesTable createAlias(String alias) {
    return $SaleLinesTable(attachedDatabase, alias);
  }
}

class SaleLineRow extends DataClass implements Insertable<SaleLineRow> {
  final int id;
  final String saleUuid;
  final int position;
  final int productId;
  final String name;
  final String code;
  final int uomId;
  final String uomName;
  final double factor;
  final double qty;

  /// `qty * factor`, the quantity taken from the van.
  final double qtyBase;
  final double unitPrice;
  final double discountPct;
  final String taxIds;
  final double taxPct;
  final double untaxed;
  final double tax;
  final double total;
  final String note;
  const SaleLineRow({
    required this.id,
    required this.saleUuid,
    required this.position,
    required this.productId,
    required this.name,
    required this.code,
    required this.uomId,
    required this.uomName,
    required this.factor,
    required this.qty,
    required this.qtyBase,
    required this.unitPrice,
    required this.discountPct,
    required this.taxIds,
    required this.taxPct,
    required this.untaxed,
    required this.tax,
    required this.total,
    required this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['sale_uuid'] = Variable<String>(saleUuid);
    map['position'] = Variable<int>(position);
    map['product_id'] = Variable<int>(productId);
    map['name'] = Variable<String>(name);
    map['code'] = Variable<String>(code);
    map['uom_id'] = Variable<int>(uomId);
    map['uom_name'] = Variable<String>(uomName);
    map['factor'] = Variable<double>(factor);
    map['qty'] = Variable<double>(qty);
    map['qty_base'] = Variable<double>(qtyBase);
    map['unit_price'] = Variable<double>(unitPrice);
    map['discount_pct'] = Variable<double>(discountPct);
    map['tax_ids'] = Variable<String>(taxIds);
    map['tax_pct'] = Variable<double>(taxPct);
    map['untaxed'] = Variable<double>(untaxed);
    map['tax'] = Variable<double>(tax);
    map['total'] = Variable<double>(total);
    map['note'] = Variable<String>(note);
    return map;
  }

  SaleLinesCompanion toCompanion(bool nullToAbsent) {
    return SaleLinesCompanion(
      id: Value(id),
      saleUuid: Value(saleUuid),
      position: Value(position),
      productId: Value(productId),
      name: Value(name),
      code: Value(code),
      uomId: Value(uomId),
      uomName: Value(uomName),
      factor: Value(factor),
      qty: Value(qty),
      qtyBase: Value(qtyBase),
      unitPrice: Value(unitPrice),
      discountPct: Value(discountPct),
      taxIds: Value(taxIds),
      taxPct: Value(taxPct),
      untaxed: Value(untaxed),
      tax: Value(tax),
      total: Value(total),
      note: Value(note),
    );
  }

  factory SaleLineRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleLineRow(
      id: serializer.fromJson<int>(json['id']),
      saleUuid: serializer.fromJson<String>(json['saleUuid']),
      position: serializer.fromJson<int>(json['position']),
      productId: serializer.fromJson<int>(json['productId']),
      name: serializer.fromJson<String>(json['name']),
      code: serializer.fromJson<String>(json['code']),
      uomId: serializer.fromJson<int>(json['uomId']),
      uomName: serializer.fromJson<String>(json['uomName']),
      factor: serializer.fromJson<double>(json['factor']),
      qty: serializer.fromJson<double>(json['qty']),
      qtyBase: serializer.fromJson<double>(json['qtyBase']),
      unitPrice: serializer.fromJson<double>(json['unitPrice']),
      discountPct: serializer.fromJson<double>(json['discountPct']),
      taxIds: serializer.fromJson<String>(json['taxIds']),
      taxPct: serializer.fromJson<double>(json['taxPct']),
      untaxed: serializer.fromJson<double>(json['untaxed']),
      tax: serializer.fromJson<double>(json['tax']),
      total: serializer.fromJson<double>(json['total']),
      note: serializer.fromJson<String>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'saleUuid': serializer.toJson<String>(saleUuid),
      'position': serializer.toJson<int>(position),
      'productId': serializer.toJson<int>(productId),
      'name': serializer.toJson<String>(name),
      'code': serializer.toJson<String>(code),
      'uomId': serializer.toJson<int>(uomId),
      'uomName': serializer.toJson<String>(uomName),
      'factor': serializer.toJson<double>(factor),
      'qty': serializer.toJson<double>(qty),
      'qtyBase': serializer.toJson<double>(qtyBase),
      'unitPrice': serializer.toJson<double>(unitPrice),
      'discountPct': serializer.toJson<double>(discountPct),
      'taxIds': serializer.toJson<String>(taxIds),
      'taxPct': serializer.toJson<double>(taxPct),
      'untaxed': serializer.toJson<double>(untaxed),
      'tax': serializer.toJson<double>(tax),
      'total': serializer.toJson<double>(total),
      'note': serializer.toJson<String>(note),
    };
  }

  SaleLineRow copyWith({
    int? id,
    String? saleUuid,
    int? position,
    int? productId,
    String? name,
    String? code,
    int? uomId,
    String? uomName,
    double? factor,
    double? qty,
    double? qtyBase,
    double? unitPrice,
    double? discountPct,
    String? taxIds,
    double? taxPct,
    double? untaxed,
    double? tax,
    double? total,
    String? note,
  }) => SaleLineRow(
    id: id ?? this.id,
    saleUuid: saleUuid ?? this.saleUuid,
    position: position ?? this.position,
    productId: productId ?? this.productId,
    name: name ?? this.name,
    code: code ?? this.code,
    uomId: uomId ?? this.uomId,
    uomName: uomName ?? this.uomName,
    factor: factor ?? this.factor,
    qty: qty ?? this.qty,
    qtyBase: qtyBase ?? this.qtyBase,
    unitPrice: unitPrice ?? this.unitPrice,
    discountPct: discountPct ?? this.discountPct,
    taxIds: taxIds ?? this.taxIds,
    taxPct: taxPct ?? this.taxPct,
    untaxed: untaxed ?? this.untaxed,
    tax: tax ?? this.tax,
    total: total ?? this.total,
    note: note ?? this.note,
  );
  SaleLineRow copyWithCompanion(SaleLinesCompanion data) {
    return SaleLineRow(
      id: data.id.present ? data.id.value : this.id,
      saleUuid: data.saleUuid.present ? data.saleUuid.value : this.saleUuid,
      position: data.position.present ? data.position.value : this.position,
      productId: data.productId.present ? data.productId.value : this.productId,
      name: data.name.present ? data.name.value : this.name,
      code: data.code.present ? data.code.value : this.code,
      uomId: data.uomId.present ? data.uomId.value : this.uomId,
      uomName: data.uomName.present ? data.uomName.value : this.uomName,
      factor: data.factor.present ? data.factor.value : this.factor,
      qty: data.qty.present ? data.qty.value : this.qty,
      qtyBase: data.qtyBase.present ? data.qtyBase.value : this.qtyBase,
      unitPrice: data.unitPrice.present ? data.unitPrice.value : this.unitPrice,
      discountPct: data.discountPct.present
          ? data.discountPct.value
          : this.discountPct,
      taxIds: data.taxIds.present ? data.taxIds.value : this.taxIds,
      taxPct: data.taxPct.present ? data.taxPct.value : this.taxPct,
      untaxed: data.untaxed.present ? data.untaxed.value : this.untaxed,
      tax: data.tax.present ? data.tax.value : this.tax,
      total: data.total.present ? data.total.value : this.total,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleLineRow(')
          ..write('id: $id, ')
          ..write('saleUuid: $saleUuid, ')
          ..write('position: $position, ')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('uomId: $uomId, ')
          ..write('uomName: $uomName, ')
          ..write('factor: $factor, ')
          ..write('qty: $qty, ')
          ..write('qtyBase: $qtyBase, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('discountPct: $discountPct, ')
          ..write('taxIds: $taxIds, ')
          ..write('taxPct: $taxPct, ')
          ..write('untaxed: $untaxed, ')
          ..write('tax: $tax, ')
          ..write('total: $total, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    saleUuid,
    position,
    productId,
    name,
    code,
    uomId,
    uomName,
    factor,
    qty,
    qtyBase,
    unitPrice,
    discountPct,
    taxIds,
    taxPct,
    untaxed,
    tax,
    total,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleLineRow &&
          other.id == this.id &&
          other.saleUuid == this.saleUuid &&
          other.position == this.position &&
          other.productId == this.productId &&
          other.name == this.name &&
          other.code == this.code &&
          other.uomId == this.uomId &&
          other.uomName == this.uomName &&
          other.factor == this.factor &&
          other.qty == this.qty &&
          other.qtyBase == this.qtyBase &&
          other.unitPrice == this.unitPrice &&
          other.discountPct == this.discountPct &&
          other.taxIds == this.taxIds &&
          other.taxPct == this.taxPct &&
          other.untaxed == this.untaxed &&
          other.tax == this.tax &&
          other.total == this.total &&
          other.note == this.note);
}

class SaleLinesCompanion extends UpdateCompanion<SaleLineRow> {
  final Value<int> id;
  final Value<String> saleUuid;
  final Value<int> position;
  final Value<int> productId;
  final Value<String> name;
  final Value<String> code;
  final Value<int> uomId;
  final Value<String> uomName;
  final Value<double> factor;
  final Value<double> qty;
  final Value<double> qtyBase;
  final Value<double> unitPrice;
  final Value<double> discountPct;
  final Value<String> taxIds;
  final Value<double> taxPct;
  final Value<double> untaxed;
  final Value<double> tax;
  final Value<double> total;
  final Value<String> note;
  const SaleLinesCompanion({
    this.id = const Value.absent(),
    this.saleUuid = const Value.absent(),
    this.position = const Value.absent(),
    this.productId = const Value.absent(),
    this.name = const Value.absent(),
    this.code = const Value.absent(),
    this.uomId = const Value.absent(),
    this.uomName = const Value.absent(),
    this.factor = const Value.absent(),
    this.qty = const Value.absent(),
    this.qtyBase = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.discountPct = const Value.absent(),
    this.taxIds = const Value.absent(),
    this.taxPct = const Value.absent(),
    this.untaxed = const Value.absent(),
    this.tax = const Value.absent(),
    this.total = const Value.absent(),
    this.note = const Value.absent(),
  });
  SaleLinesCompanion.insert({
    this.id = const Value.absent(),
    required String saleUuid,
    this.position = const Value.absent(),
    required int productId,
    this.name = const Value.absent(),
    this.code = const Value.absent(),
    required int uomId,
    this.uomName = const Value.absent(),
    this.factor = const Value.absent(),
    required double qty,
    required double qtyBase,
    required double unitPrice,
    this.discountPct = const Value.absent(),
    this.taxIds = const Value.absent(),
    this.taxPct = const Value.absent(),
    this.untaxed = const Value.absent(),
    this.tax = const Value.absent(),
    this.total = const Value.absent(),
    this.note = const Value.absent(),
  }) : saleUuid = Value(saleUuid),
       productId = Value(productId),
       uomId = Value(uomId),
       qty = Value(qty),
       qtyBase = Value(qtyBase),
       unitPrice = Value(unitPrice);
  static Insertable<SaleLineRow> custom({
    Expression<int>? id,
    Expression<String>? saleUuid,
    Expression<int>? position,
    Expression<int>? productId,
    Expression<String>? name,
    Expression<String>? code,
    Expression<int>? uomId,
    Expression<String>? uomName,
    Expression<double>? factor,
    Expression<double>? qty,
    Expression<double>? qtyBase,
    Expression<double>? unitPrice,
    Expression<double>? discountPct,
    Expression<String>? taxIds,
    Expression<double>? taxPct,
    Expression<double>? untaxed,
    Expression<double>? tax,
    Expression<double>? total,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (saleUuid != null) 'sale_uuid': saleUuid,
      if (position != null) 'position': position,
      if (productId != null) 'product_id': productId,
      if (name != null) 'name': name,
      if (code != null) 'code': code,
      if (uomId != null) 'uom_id': uomId,
      if (uomName != null) 'uom_name': uomName,
      if (factor != null) 'factor': factor,
      if (qty != null) 'qty': qty,
      if (qtyBase != null) 'qty_base': qtyBase,
      if (unitPrice != null) 'unit_price': unitPrice,
      if (discountPct != null) 'discount_pct': discountPct,
      if (taxIds != null) 'tax_ids': taxIds,
      if (taxPct != null) 'tax_pct': taxPct,
      if (untaxed != null) 'untaxed': untaxed,
      if (tax != null) 'tax': tax,
      if (total != null) 'total': total,
      if (note != null) 'note': note,
    });
  }

  SaleLinesCompanion copyWith({
    Value<int>? id,
    Value<String>? saleUuid,
    Value<int>? position,
    Value<int>? productId,
    Value<String>? name,
    Value<String>? code,
    Value<int>? uomId,
    Value<String>? uomName,
    Value<double>? factor,
    Value<double>? qty,
    Value<double>? qtyBase,
    Value<double>? unitPrice,
    Value<double>? discountPct,
    Value<String>? taxIds,
    Value<double>? taxPct,
    Value<double>? untaxed,
    Value<double>? tax,
    Value<double>? total,
    Value<String>? note,
  }) {
    return SaleLinesCompanion(
      id: id ?? this.id,
      saleUuid: saleUuid ?? this.saleUuid,
      position: position ?? this.position,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      code: code ?? this.code,
      uomId: uomId ?? this.uomId,
      uomName: uomName ?? this.uomName,
      factor: factor ?? this.factor,
      qty: qty ?? this.qty,
      qtyBase: qtyBase ?? this.qtyBase,
      unitPrice: unitPrice ?? this.unitPrice,
      discountPct: discountPct ?? this.discountPct,
      taxIds: taxIds ?? this.taxIds,
      taxPct: taxPct ?? this.taxPct,
      untaxed: untaxed ?? this.untaxed,
      tax: tax ?? this.tax,
      total: total ?? this.total,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (saleUuid.present) {
      map['sale_uuid'] = Variable<String>(saleUuid.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (uomId.present) {
      map['uom_id'] = Variable<int>(uomId.value);
    }
    if (uomName.present) {
      map['uom_name'] = Variable<String>(uomName.value);
    }
    if (factor.present) {
      map['factor'] = Variable<double>(factor.value);
    }
    if (qty.present) {
      map['qty'] = Variable<double>(qty.value);
    }
    if (qtyBase.present) {
      map['qty_base'] = Variable<double>(qtyBase.value);
    }
    if (unitPrice.present) {
      map['unit_price'] = Variable<double>(unitPrice.value);
    }
    if (discountPct.present) {
      map['discount_pct'] = Variable<double>(discountPct.value);
    }
    if (taxIds.present) {
      map['tax_ids'] = Variable<String>(taxIds.value);
    }
    if (taxPct.present) {
      map['tax_pct'] = Variable<double>(taxPct.value);
    }
    if (untaxed.present) {
      map['untaxed'] = Variable<double>(untaxed.value);
    }
    if (tax.present) {
      map['tax'] = Variable<double>(tax.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SaleLinesCompanion(')
          ..write('id: $id, ')
          ..write('saleUuid: $saleUuid, ')
          ..write('position: $position, ')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('uomId: $uomId, ')
          ..write('uomName: $uomName, ')
          ..write('factor: $factor, ')
          ..write('qty: $qty, ')
          ..write('qtyBase: $qtyBase, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('discountPct: $discountPct, ')
          ..write('taxIds: $taxIds, ')
          ..write('taxPct: $taxPct, ')
          ..write('untaxed: $untaxed, ')
          ..write('tax: $tax, ')
          ..write('total: $total, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $SalePaymentsTable extends SalePayments
    with TableInfo<$SalePaymentsTable, SalePaymentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalePaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _saleUuidMeta = const VerificationMeta(
    'saleUuid',
  );
  @override
  late final GeneratedColumn<String> saleUuid = GeneratedColumn<String>(
    'sale_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeIdMeta = const VerificationMeta('modeId');
  @override
  late final GeneratedColumn<int> modeId = GeneratedColumn<int>(
    'mode_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeTypeMeta = const VerificationMeta(
    'modeType',
  );
  @override
  late final GeneratedColumn<String> modeType = GeneratedColumn<String>(
    'mode_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeNameMeta = const VerificationMeta(
    'modeName',
  );
  @override
  late final GeneratedColumn<String> modeName = GeneratedColumn<String>(
    'mode_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _checkNoMeta = const VerificationMeta(
    'checkNo',
  );
  @override
  late final GeneratedColumn<String> checkNo = GeneratedColumn<String>(
    'check_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bankMeta = const VerificationMeta('bank');
  @override
  late final GeneratedColumn<String> bank = GeneratedColumn<String>(
    'bank',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _checkDateMeta = const VerificationMeta(
    'checkDate',
  );
  @override
  late final GeneratedColumn<String> checkDate = GeneratedColumn<String>(
    'check_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    saleUuid,
    modeId,
    modeType,
    modeName,
    amount,
    reference,
    checkNo,
    bank,
    checkDate,
    photoPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalePaymentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('sale_uuid')) {
      context.handle(
        _saleUuidMeta,
        saleUuid.isAcceptableOrUnknown(data['sale_uuid']!, _saleUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_saleUuidMeta);
    }
    if (data.containsKey('mode_id')) {
      context.handle(
        _modeIdMeta,
        modeId.isAcceptableOrUnknown(data['mode_id']!, _modeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_modeIdMeta);
    }
    if (data.containsKey('mode_type')) {
      context.handle(
        _modeTypeMeta,
        modeType.isAcceptableOrUnknown(data['mode_type']!, _modeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeTypeMeta);
    }
    if (data.containsKey('mode_name')) {
      context.handle(
        _modeNameMeta,
        modeName.isAcceptableOrUnknown(data['mode_name']!, _modeNameMeta),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    }
    if (data.containsKey('check_no')) {
      context.handle(
        _checkNoMeta,
        checkNo.isAcceptableOrUnknown(data['check_no']!, _checkNoMeta),
      );
    }
    if (data.containsKey('bank')) {
      context.handle(
        _bankMeta,
        bank.isAcceptableOrUnknown(data['bank']!, _bankMeta),
      );
    }
    if (data.containsKey('check_date')) {
      context.handle(
        _checkDateMeta,
        checkDate.isAcceptableOrUnknown(data['check_date']!, _checkDateMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  SalePaymentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalePaymentRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      saleUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_uuid'],
      )!,
      modeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mode_id'],
      )!,
      modeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode_type'],
      )!,
      modeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode_name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      checkNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}check_no'],
      )!,
      bank: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank'],
      )!,
      checkDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}check_date'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
    );
  }

  @override
  $SalePaymentsTable createAlias(String alias) {
    return $SalePaymentsTable(attachedDatabase, alias);
  }
}

class SalePaymentRow extends DataClass implements Insertable<SalePaymentRow> {
  final String uuid;
  final String saleUuid;
  final int modeId;
  final String modeType;
  final String modeName;
  final double amount;
  final String reference;
  final String checkNo;
  final String bank;
  final String checkDate;
  final String? photoPath;
  const SalePaymentRow({
    required this.uuid,
    required this.saleUuid,
    required this.modeId,
    required this.modeType,
    required this.modeName,
    required this.amount,
    required this.reference,
    required this.checkNo,
    required this.bank,
    required this.checkDate,
    this.photoPath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['sale_uuid'] = Variable<String>(saleUuid);
    map['mode_id'] = Variable<int>(modeId);
    map['mode_type'] = Variable<String>(modeType);
    map['mode_name'] = Variable<String>(modeName);
    map['amount'] = Variable<double>(amount);
    map['reference'] = Variable<String>(reference);
    map['check_no'] = Variable<String>(checkNo);
    map['bank'] = Variable<String>(bank);
    map['check_date'] = Variable<String>(checkDate);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    return map;
  }

  SalePaymentsCompanion toCompanion(bool nullToAbsent) {
    return SalePaymentsCompanion(
      uuid: Value(uuid),
      saleUuid: Value(saleUuid),
      modeId: Value(modeId),
      modeType: Value(modeType),
      modeName: Value(modeName),
      amount: Value(amount),
      reference: Value(reference),
      checkNo: Value(checkNo),
      bank: Value(bank),
      checkDate: Value(checkDate),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
    );
  }

  factory SalePaymentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalePaymentRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      saleUuid: serializer.fromJson<String>(json['saleUuid']),
      modeId: serializer.fromJson<int>(json['modeId']),
      modeType: serializer.fromJson<String>(json['modeType']),
      modeName: serializer.fromJson<String>(json['modeName']),
      amount: serializer.fromJson<double>(json['amount']),
      reference: serializer.fromJson<String>(json['reference']),
      checkNo: serializer.fromJson<String>(json['checkNo']),
      bank: serializer.fromJson<String>(json['bank']),
      checkDate: serializer.fromJson<String>(json['checkDate']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'saleUuid': serializer.toJson<String>(saleUuid),
      'modeId': serializer.toJson<int>(modeId),
      'modeType': serializer.toJson<String>(modeType),
      'modeName': serializer.toJson<String>(modeName),
      'amount': serializer.toJson<double>(amount),
      'reference': serializer.toJson<String>(reference),
      'checkNo': serializer.toJson<String>(checkNo),
      'bank': serializer.toJson<String>(bank),
      'checkDate': serializer.toJson<String>(checkDate),
      'photoPath': serializer.toJson<String?>(photoPath),
    };
  }

  SalePaymentRow copyWith({
    String? uuid,
    String? saleUuid,
    int? modeId,
    String? modeType,
    String? modeName,
    double? amount,
    String? reference,
    String? checkNo,
    String? bank,
    String? checkDate,
    Value<String?> photoPath = const Value.absent(),
  }) => SalePaymentRow(
    uuid: uuid ?? this.uuid,
    saleUuid: saleUuid ?? this.saleUuid,
    modeId: modeId ?? this.modeId,
    modeType: modeType ?? this.modeType,
    modeName: modeName ?? this.modeName,
    amount: amount ?? this.amount,
    reference: reference ?? this.reference,
    checkNo: checkNo ?? this.checkNo,
    bank: bank ?? this.bank,
    checkDate: checkDate ?? this.checkDate,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
  );
  SalePaymentRow copyWithCompanion(SalePaymentsCompanion data) {
    return SalePaymentRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      saleUuid: data.saleUuid.present ? data.saleUuid.value : this.saleUuid,
      modeId: data.modeId.present ? data.modeId.value : this.modeId,
      modeType: data.modeType.present ? data.modeType.value : this.modeType,
      modeName: data.modeName.present ? data.modeName.value : this.modeName,
      amount: data.amount.present ? data.amount.value : this.amount,
      reference: data.reference.present ? data.reference.value : this.reference,
      checkNo: data.checkNo.present ? data.checkNo.value : this.checkNo,
      bank: data.bank.present ? data.bank.value : this.bank,
      checkDate: data.checkDate.present ? data.checkDate.value : this.checkDate,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalePaymentRow(')
          ..write('uuid: $uuid, ')
          ..write('saleUuid: $saleUuid, ')
          ..write('modeId: $modeId, ')
          ..write('modeType: $modeType, ')
          ..write('modeName: $modeName, ')
          ..write('amount: $amount, ')
          ..write('reference: $reference, ')
          ..write('checkNo: $checkNo, ')
          ..write('bank: $bank, ')
          ..write('checkDate: $checkDate, ')
          ..write('photoPath: $photoPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    saleUuid,
    modeId,
    modeType,
    modeName,
    amount,
    reference,
    checkNo,
    bank,
    checkDate,
    photoPath,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalePaymentRow &&
          other.uuid == this.uuid &&
          other.saleUuid == this.saleUuid &&
          other.modeId == this.modeId &&
          other.modeType == this.modeType &&
          other.modeName == this.modeName &&
          other.amount == this.amount &&
          other.reference == this.reference &&
          other.checkNo == this.checkNo &&
          other.bank == this.bank &&
          other.checkDate == this.checkDate &&
          other.photoPath == this.photoPath);
}

class SalePaymentsCompanion extends UpdateCompanion<SalePaymentRow> {
  final Value<String> uuid;
  final Value<String> saleUuid;
  final Value<int> modeId;
  final Value<String> modeType;
  final Value<String> modeName;
  final Value<double> amount;
  final Value<String> reference;
  final Value<String> checkNo;
  final Value<String> bank;
  final Value<String> checkDate;
  final Value<String?> photoPath;
  final Value<int> rowid;
  const SalePaymentsCompanion({
    this.uuid = const Value.absent(),
    this.saleUuid = const Value.absent(),
    this.modeId = const Value.absent(),
    this.modeType = const Value.absent(),
    this.modeName = const Value.absent(),
    this.amount = const Value.absent(),
    this.reference = const Value.absent(),
    this.checkNo = const Value.absent(),
    this.bank = const Value.absent(),
    this.checkDate = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SalePaymentsCompanion.insert({
    required String uuid,
    required String saleUuid,
    required int modeId,
    required String modeType,
    this.modeName = const Value.absent(),
    required double amount,
    this.reference = const Value.absent(),
    this.checkNo = const Value.absent(),
    this.bank = const Value.absent(),
    this.checkDate = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       saleUuid = Value(saleUuid),
       modeId = Value(modeId),
       modeType = Value(modeType),
       amount = Value(amount);
  static Insertable<SalePaymentRow> custom({
    Expression<String>? uuid,
    Expression<String>? saleUuid,
    Expression<int>? modeId,
    Expression<String>? modeType,
    Expression<String>? modeName,
    Expression<double>? amount,
    Expression<String>? reference,
    Expression<String>? checkNo,
    Expression<String>? bank,
    Expression<String>? checkDate,
    Expression<String>? photoPath,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (saleUuid != null) 'sale_uuid': saleUuid,
      if (modeId != null) 'mode_id': modeId,
      if (modeType != null) 'mode_type': modeType,
      if (modeName != null) 'mode_name': modeName,
      if (amount != null) 'amount': amount,
      if (reference != null) 'reference': reference,
      if (checkNo != null) 'check_no': checkNo,
      if (bank != null) 'bank': bank,
      if (checkDate != null) 'check_date': checkDate,
      if (photoPath != null) 'photo_path': photoPath,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SalePaymentsCompanion copyWith({
    Value<String>? uuid,
    Value<String>? saleUuid,
    Value<int>? modeId,
    Value<String>? modeType,
    Value<String>? modeName,
    Value<double>? amount,
    Value<String>? reference,
    Value<String>? checkNo,
    Value<String>? bank,
    Value<String>? checkDate,
    Value<String?>? photoPath,
    Value<int>? rowid,
  }) {
    return SalePaymentsCompanion(
      uuid: uuid ?? this.uuid,
      saleUuid: saleUuid ?? this.saleUuid,
      modeId: modeId ?? this.modeId,
      modeType: modeType ?? this.modeType,
      modeName: modeName ?? this.modeName,
      amount: amount ?? this.amount,
      reference: reference ?? this.reference,
      checkNo: checkNo ?? this.checkNo,
      bank: bank ?? this.bank,
      checkDate: checkDate ?? this.checkDate,
      photoPath: photoPath ?? this.photoPath,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (saleUuid.present) {
      map['sale_uuid'] = Variable<String>(saleUuid.value);
    }
    if (modeId.present) {
      map['mode_id'] = Variable<int>(modeId.value);
    }
    if (modeType.present) {
      map['mode_type'] = Variable<String>(modeType.value);
    }
    if (modeName.present) {
      map['mode_name'] = Variable<String>(modeName.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (checkNo.present) {
      map['check_no'] = Variable<String>(checkNo.value);
    }
    if (bank.present) {
      map['bank'] = Variable<String>(bank.value);
    }
    if (checkDate.present) {
      map['check_date'] = Variable<String>(checkDate.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalePaymentsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('saleUuid: $saleUuid, ')
          ..write('modeId: $modeId, ')
          ..write('modeType: $modeType, ')
          ..write('modeName: $modeName, ')
          ..write('amount: $amount, ')
          ..write('reference: $reference, ')
          ..write('checkNo: $checkNo, ')
          ..write('bank: $bank, ')
          ..write('checkDate: $checkDate, ')
          ..write('photoPath: $photoPath, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReturnsTable extends Returns with TableInfo<$ReturnsTable, ReturnRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReturnsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opUuidMeta = const VerificationMeta('opUuid');
  @override
  late final GeneratedColumn<String> opUuid = GeneratedColumn<String>(
    'op_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localSeqMeta = const VerificationMeta(
    'localSeq',
  );
  @override
  late final GeneratedColumn<int> localSeq = GeneratedColumn<int>(
    'local_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receiptNoMeta = const VerificationMeta(
    'receiptNo',
  );
  @override
  late final GeneratedColumn<String> receiptNo = GeneratedColumn<String>(
    'receipt_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partnerIdMeta = const VerificationMeta(
    'partnerId',
  );
  @override
  late final GeneratedColumn<int> partnerId = GeneratedColumn<int>(
    'partner_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _customerCodeMeta = const VerificationMeta(
    'customerCode',
  );
  @override
  late final GeneratedColumn<String> customerCode = GeneratedColumn<String>(
    'customer_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _customerAddressMeta = const VerificationMeta(
    'customerAddress',
  );
  @override
  late final GeneratedColumn<String> customerAddress = GeneratedColumn<String>(
    'customer_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _customerVatMeta = const VerificationMeta(
    'customerVat',
  );
  @override
  late final GeneratedColumn<String> customerVat = GeneratedColumn<String>(
    'customer_vat',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _visitUuidMeta = const VerificationMeta(
    'visitUuid',
  );
  @override
  late final GeneratedColumn<String> visitUuid = GeneratedColumn<String>(
    'visit_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _businessDateMeta = const VerificationMeta(
    'businessDate',
  );
  @override
  late final GeneratedColumn<String> businessDate = GeneratedColumn<String>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _settleMeta = const VerificationMeta('settle');
  @override
  late final GeneratedColumn<String> settle = GeneratedColumn<String>(
    'settle',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('credit_note'),
  );
  static const VerificationMeta _refundModeIdMeta = const VerificationMeta(
    'refundModeId',
  );
  @override
  late final GeneratedColumn<int> refundModeId = GeneratedColumn<int>(
    'refund_mode_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _untaxedMeta = const VerificationMeta(
    'untaxed',
  );
  @override
  late final GeneratedColumn<double> untaxed = GeneratedColumn<double>(
    'untaxed',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _taxMeta = const VerificationMeta('tax');
  @override
  late final GeneratedColumn<double> tax = GeneratedColumn<double>(
    'tax',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _balanceAfterMeta = const VerificationMeta(
    'balanceAfter',
  );
  @override
  late final GeneratedColumn<double> balanceAfter = GeneratedColumn<double>(
    'balance_after',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _creditNoteNameMeta = const VerificationMeta(
    'creditNoteName',
  );
  @override
  late final GeneratedColumn<String> creditNoteName = GeneratedColumn<String>(
    'credit_note_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _serverReturnIdMeta = const VerificationMeta(
    'serverReturnId',
  );
  @override
  late final GeneratedColumn<int> serverReturnId = GeneratedColumn<int>(
    'server_return_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verifyUrlMeta = const VerificationMeta(
    'verifyUrl',
  );
  @override
  late final GeneratedColumn<String> verifyUrl = GeneratedColumn<String>(
    'verify_url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _flagsMeta = const VerificationMeta('flags');
  @override
  late final GeneratedColumn<String> flags = GeneratedColumn<String>(
    'flags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    opUuid,
    localSeq,
    receiptNo,
    partnerId,
    customerName,
    customerCode,
    customerAddress,
    customerVat,
    visitUuid,
    businessDate,
    createdAt,
    settle,
    refundModeId,
    untaxed,
    tax,
    total,
    balanceAfter,
    note,
    latitude,
    longitude,
    status,
    creditNoteName,
    serverReturnId,
    verifyUrl,
    flags,
    lastError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'returns';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReturnRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('op_uuid')) {
      context.handle(
        _opUuidMeta,
        opUuid.isAcceptableOrUnknown(data['op_uuid']!, _opUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_opUuidMeta);
    }
    if (data.containsKey('local_seq')) {
      context.handle(
        _localSeqMeta,
        localSeq.isAcceptableOrUnknown(data['local_seq']!, _localSeqMeta),
      );
    } else if (isInserting) {
      context.missing(_localSeqMeta);
    }
    if (data.containsKey('receipt_no')) {
      context.handle(
        _receiptNoMeta,
        receiptNo.isAcceptableOrUnknown(data['receipt_no']!, _receiptNoMeta),
      );
    } else if (isInserting) {
      context.missing(_receiptNoMeta);
    }
    if (data.containsKey('partner_id')) {
      context.handle(
        _partnerIdMeta,
        partnerId.isAcceptableOrUnknown(data['partner_id']!, _partnerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partnerIdMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    }
    if (data.containsKey('customer_code')) {
      context.handle(
        _customerCodeMeta,
        customerCode.isAcceptableOrUnknown(
          data['customer_code']!,
          _customerCodeMeta,
        ),
      );
    }
    if (data.containsKey('customer_address')) {
      context.handle(
        _customerAddressMeta,
        customerAddress.isAcceptableOrUnknown(
          data['customer_address']!,
          _customerAddressMeta,
        ),
      );
    }
    if (data.containsKey('customer_vat')) {
      context.handle(
        _customerVatMeta,
        customerVat.isAcceptableOrUnknown(
          data['customer_vat']!,
          _customerVatMeta,
        ),
      );
    }
    if (data.containsKey('visit_uuid')) {
      context.handle(
        _visitUuidMeta,
        visitUuid.isAcceptableOrUnknown(data['visit_uuid']!, _visitUuidMeta),
      );
    }
    if (data.containsKey('business_date')) {
      context.handle(
        _businessDateMeta,
        businessDate.isAcceptableOrUnknown(
          data['business_date']!,
          _businessDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_businessDateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('settle')) {
      context.handle(
        _settleMeta,
        settle.isAcceptableOrUnknown(data['settle']!, _settleMeta),
      );
    }
    if (data.containsKey('refund_mode_id')) {
      context.handle(
        _refundModeIdMeta,
        refundModeId.isAcceptableOrUnknown(
          data['refund_mode_id']!,
          _refundModeIdMeta,
        ),
      );
    }
    if (data.containsKey('untaxed')) {
      context.handle(
        _untaxedMeta,
        untaxed.isAcceptableOrUnknown(data['untaxed']!, _untaxedMeta),
      );
    }
    if (data.containsKey('tax')) {
      context.handle(
        _taxMeta,
        tax.isAcceptableOrUnknown(data['tax']!, _taxMeta),
      );
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    }
    if (data.containsKey('balance_after')) {
      context.handle(
        _balanceAfterMeta,
        balanceAfter.isAcceptableOrUnknown(
          data['balance_after']!,
          _balanceAfterMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('credit_note_name')) {
      context.handle(
        _creditNoteNameMeta,
        creditNoteName.isAcceptableOrUnknown(
          data['credit_note_name']!,
          _creditNoteNameMeta,
        ),
      );
    }
    if (data.containsKey('server_return_id')) {
      context.handle(
        _serverReturnIdMeta,
        serverReturnId.isAcceptableOrUnknown(
          data['server_return_id']!,
          _serverReturnIdMeta,
        ),
      );
    }
    if (data.containsKey('verify_url')) {
      context.handle(
        _verifyUrlMeta,
        verifyUrl.isAcceptableOrUnknown(data['verify_url']!, _verifyUrlMeta),
      );
    }
    if (data.containsKey('flags')) {
      context.handle(
        _flagsMeta,
        flags.isAcceptableOrUnknown(data['flags']!, _flagsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  ReturnRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReturnRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      opUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op_uuid'],
      )!,
      localSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_seq'],
      )!,
      receiptNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_no'],
      )!,
      partnerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}partner_id'],
      )!,
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      )!,
      customerCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_code'],
      )!,
      customerAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_address'],
      )!,
      customerVat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_vat'],
      )!,
      visitUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}visit_uuid'],
      ),
      businessDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      settle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}settle'],
      )!,
      refundModeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}refund_mode_id'],
      ),
      untaxed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}untaxed'],
      )!,
      tax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tax'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total'],
      )!,
      balanceAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance_after'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      creditNoteName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}credit_note_name'],
      )!,
      serverReturnId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_return_id'],
      ),
      verifyUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verify_url'],
      )!,
      flags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flags'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
    );
  }

  @override
  $ReturnsTable createAlias(String alias) {
    return $ReturnsTable(attachedDatabase, alias);
  }
}

class ReturnRow extends DataClass implements Insertable<ReturnRow> {
  final String uuid;
  final String opUuid;
  final int localSeq;
  final String receiptNo;
  final int partnerId;
  final String customerName;
  final String customerCode;
  final String customerAddress;
  final String customerVat;
  final String? visitUuid;
  final String businessDate;
  final DateTime createdAt;

  /// `credit_note` or `cash_refund`.
  final String settle;
  final int? refundModeId;
  final double untaxed;
  final double tax;
  final double total;
  final double? balanceAfter;
  final String note;
  final double? latitude;
  final double? longitude;
  final String status;
  final String creditNoteName;
  final int? serverReturnId;
  final String verifyUrl;
  final String flags;
  final String? lastError;
  const ReturnRow({
    required this.uuid,
    required this.opUuid,
    required this.localSeq,
    required this.receiptNo,
    required this.partnerId,
    required this.customerName,
    required this.customerCode,
    required this.customerAddress,
    required this.customerVat,
    this.visitUuid,
    required this.businessDate,
    required this.createdAt,
    required this.settle,
    this.refundModeId,
    required this.untaxed,
    required this.tax,
    required this.total,
    this.balanceAfter,
    required this.note,
    this.latitude,
    this.longitude,
    required this.status,
    required this.creditNoteName,
    this.serverReturnId,
    required this.verifyUrl,
    required this.flags,
    this.lastError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['op_uuid'] = Variable<String>(opUuid);
    map['local_seq'] = Variable<int>(localSeq);
    map['receipt_no'] = Variable<String>(receiptNo);
    map['partner_id'] = Variable<int>(partnerId);
    map['customer_name'] = Variable<String>(customerName);
    map['customer_code'] = Variable<String>(customerCode);
    map['customer_address'] = Variable<String>(customerAddress);
    map['customer_vat'] = Variable<String>(customerVat);
    if (!nullToAbsent || visitUuid != null) {
      map['visit_uuid'] = Variable<String>(visitUuid);
    }
    map['business_date'] = Variable<String>(businessDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['settle'] = Variable<String>(settle);
    if (!nullToAbsent || refundModeId != null) {
      map['refund_mode_id'] = Variable<int>(refundModeId);
    }
    map['untaxed'] = Variable<double>(untaxed);
    map['tax'] = Variable<double>(tax);
    map['total'] = Variable<double>(total);
    if (!nullToAbsent || balanceAfter != null) {
      map['balance_after'] = Variable<double>(balanceAfter);
    }
    map['note'] = Variable<String>(note);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    map['status'] = Variable<String>(status);
    map['credit_note_name'] = Variable<String>(creditNoteName);
    if (!nullToAbsent || serverReturnId != null) {
      map['server_return_id'] = Variable<int>(serverReturnId);
    }
    map['verify_url'] = Variable<String>(verifyUrl);
    map['flags'] = Variable<String>(flags);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  ReturnsCompanion toCompanion(bool nullToAbsent) {
    return ReturnsCompanion(
      uuid: Value(uuid),
      opUuid: Value(opUuid),
      localSeq: Value(localSeq),
      receiptNo: Value(receiptNo),
      partnerId: Value(partnerId),
      customerName: Value(customerName),
      customerCode: Value(customerCode),
      customerAddress: Value(customerAddress),
      customerVat: Value(customerVat),
      visitUuid: visitUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(visitUuid),
      businessDate: Value(businessDate),
      createdAt: Value(createdAt),
      settle: Value(settle),
      refundModeId: refundModeId == null && nullToAbsent
          ? const Value.absent()
          : Value(refundModeId),
      untaxed: Value(untaxed),
      tax: Value(tax),
      total: Value(total),
      balanceAfter: balanceAfter == null && nullToAbsent
          ? const Value.absent()
          : Value(balanceAfter),
      note: Value(note),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      status: Value(status),
      creditNoteName: Value(creditNoteName),
      serverReturnId: serverReturnId == null && nullToAbsent
          ? const Value.absent()
          : Value(serverReturnId),
      verifyUrl: Value(verifyUrl),
      flags: Value(flags),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory ReturnRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReturnRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      opUuid: serializer.fromJson<String>(json['opUuid']),
      localSeq: serializer.fromJson<int>(json['localSeq']),
      receiptNo: serializer.fromJson<String>(json['receiptNo']),
      partnerId: serializer.fromJson<int>(json['partnerId']),
      customerName: serializer.fromJson<String>(json['customerName']),
      customerCode: serializer.fromJson<String>(json['customerCode']),
      customerAddress: serializer.fromJson<String>(json['customerAddress']),
      customerVat: serializer.fromJson<String>(json['customerVat']),
      visitUuid: serializer.fromJson<String?>(json['visitUuid']),
      businessDate: serializer.fromJson<String>(json['businessDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      settle: serializer.fromJson<String>(json['settle']),
      refundModeId: serializer.fromJson<int?>(json['refundModeId']),
      untaxed: serializer.fromJson<double>(json['untaxed']),
      tax: serializer.fromJson<double>(json['tax']),
      total: serializer.fromJson<double>(json['total']),
      balanceAfter: serializer.fromJson<double?>(json['balanceAfter']),
      note: serializer.fromJson<String>(json['note']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      status: serializer.fromJson<String>(json['status']),
      creditNoteName: serializer.fromJson<String>(json['creditNoteName']),
      serverReturnId: serializer.fromJson<int?>(json['serverReturnId']),
      verifyUrl: serializer.fromJson<String>(json['verifyUrl']),
      flags: serializer.fromJson<String>(json['flags']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'opUuid': serializer.toJson<String>(opUuid),
      'localSeq': serializer.toJson<int>(localSeq),
      'receiptNo': serializer.toJson<String>(receiptNo),
      'partnerId': serializer.toJson<int>(partnerId),
      'customerName': serializer.toJson<String>(customerName),
      'customerCode': serializer.toJson<String>(customerCode),
      'customerAddress': serializer.toJson<String>(customerAddress),
      'customerVat': serializer.toJson<String>(customerVat),
      'visitUuid': serializer.toJson<String?>(visitUuid),
      'businessDate': serializer.toJson<String>(businessDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'settle': serializer.toJson<String>(settle),
      'refundModeId': serializer.toJson<int?>(refundModeId),
      'untaxed': serializer.toJson<double>(untaxed),
      'tax': serializer.toJson<double>(tax),
      'total': serializer.toJson<double>(total),
      'balanceAfter': serializer.toJson<double?>(balanceAfter),
      'note': serializer.toJson<String>(note),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'status': serializer.toJson<String>(status),
      'creditNoteName': serializer.toJson<String>(creditNoteName),
      'serverReturnId': serializer.toJson<int?>(serverReturnId),
      'verifyUrl': serializer.toJson<String>(verifyUrl),
      'flags': serializer.toJson<String>(flags),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  ReturnRow copyWith({
    String? uuid,
    String? opUuid,
    int? localSeq,
    String? receiptNo,
    int? partnerId,
    String? customerName,
    String? customerCode,
    String? customerAddress,
    String? customerVat,
    Value<String?> visitUuid = const Value.absent(),
    String? businessDate,
    DateTime? createdAt,
    String? settle,
    Value<int?> refundModeId = const Value.absent(),
    double? untaxed,
    double? tax,
    double? total,
    Value<double?> balanceAfter = const Value.absent(),
    String? note,
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    String? status,
    String? creditNoteName,
    Value<int?> serverReturnId = const Value.absent(),
    String? verifyUrl,
    String? flags,
    Value<String?> lastError = const Value.absent(),
  }) => ReturnRow(
    uuid: uuid ?? this.uuid,
    opUuid: opUuid ?? this.opUuid,
    localSeq: localSeq ?? this.localSeq,
    receiptNo: receiptNo ?? this.receiptNo,
    partnerId: partnerId ?? this.partnerId,
    customerName: customerName ?? this.customerName,
    customerCode: customerCode ?? this.customerCode,
    customerAddress: customerAddress ?? this.customerAddress,
    customerVat: customerVat ?? this.customerVat,
    visitUuid: visitUuid.present ? visitUuid.value : this.visitUuid,
    businessDate: businessDate ?? this.businessDate,
    createdAt: createdAt ?? this.createdAt,
    settle: settle ?? this.settle,
    refundModeId: refundModeId.present ? refundModeId.value : this.refundModeId,
    untaxed: untaxed ?? this.untaxed,
    tax: tax ?? this.tax,
    total: total ?? this.total,
    balanceAfter: balanceAfter.present ? balanceAfter.value : this.balanceAfter,
    note: note ?? this.note,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    status: status ?? this.status,
    creditNoteName: creditNoteName ?? this.creditNoteName,
    serverReturnId: serverReturnId.present
        ? serverReturnId.value
        : this.serverReturnId,
    verifyUrl: verifyUrl ?? this.verifyUrl,
    flags: flags ?? this.flags,
    lastError: lastError.present ? lastError.value : this.lastError,
  );
  ReturnRow copyWithCompanion(ReturnsCompanion data) {
    return ReturnRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      opUuid: data.opUuid.present ? data.opUuid.value : this.opUuid,
      localSeq: data.localSeq.present ? data.localSeq.value : this.localSeq,
      receiptNo: data.receiptNo.present ? data.receiptNo.value : this.receiptNo,
      partnerId: data.partnerId.present ? data.partnerId.value : this.partnerId,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      customerCode: data.customerCode.present
          ? data.customerCode.value
          : this.customerCode,
      customerAddress: data.customerAddress.present
          ? data.customerAddress.value
          : this.customerAddress,
      customerVat: data.customerVat.present
          ? data.customerVat.value
          : this.customerVat,
      visitUuid: data.visitUuid.present ? data.visitUuid.value : this.visitUuid,
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      settle: data.settle.present ? data.settle.value : this.settle,
      refundModeId: data.refundModeId.present
          ? data.refundModeId.value
          : this.refundModeId,
      untaxed: data.untaxed.present ? data.untaxed.value : this.untaxed,
      tax: data.tax.present ? data.tax.value : this.tax,
      total: data.total.present ? data.total.value : this.total,
      balanceAfter: data.balanceAfter.present
          ? data.balanceAfter.value
          : this.balanceAfter,
      note: data.note.present ? data.note.value : this.note,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      status: data.status.present ? data.status.value : this.status,
      creditNoteName: data.creditNoteName.present
          ? data.creditNoteName.value
          : this.creditNoteName,
      serverReturnId: data.serverReturnId.present
          ? data.serverReturnId.value
          : this.serverReturnId,
      verifyUrl: data.verifyUrl.present ? data.verifyUrl.value : this.verifyUrl,
      flags: data.flags.present ? data.flags.value : this.flags,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReturnRow(')
          ..write('uuid: $uuid, ')
          ..write('opUuid: $opUuid, ')
          ..write('localSeq: $localSeq, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('partnerId: $partnerId, ')
          ..write('customerName: $customerName, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerAddress: $customerAddress, ')
          ..write('customerVat: $customerVat, ')
          ..write('visitUuid: $visitUuid, ')
          ..write('businessDate: $businessDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('settle: $settle, ')
          ..write('refundModeId: $refundModeId, ')
          ..write('untaxed: $untaxed, ')
          ..write('tax: $tax, ')
          ..write('total: $total, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('note: $note, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status, ')
          ..write('creditNoteName: $creditNoteName, ')
          ..write('serverReturnId: $serverReturnId, ')
          ..write('verifyUrl: $verifyUrl, ')
          ..write('flags: $flags, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    uuid,
    opUuid,
    localSeq,
    receiptNo,
    partnerId,
    customerName,
    customerCode,
    customerAddress,
    customerVat,
    visitUuid,
    businessDate,
    createdAt,
    settle,
    refundModeId,
    untaxed,
    tax,
    total,
    balanceAfter,
    note,
    latitude,
    longitude,
    status,
    creditNoteName,
    serverReturnId,
    verifyUrl,
    flags,
    lastError,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReturnRow &&
          other.uuid == this.uuid &&
          other.opUuid == this.opUuid &&
          other.localSeq == this.localSeq &&
          other.receiptNo == this.receiptNo &&
          other.partnerId == this.partnerId &&
          other.customerName == this.customerName &&
          other.customerCode == this.customerCode &&
          other.customerAddress == this.customerAddress &&
          other.customerVat == this.customerVat &&
          other.visitUuid == this.visitUuid &&
          other.businessDate == this.businessDate &&
          other.createdAt == this.createdAt &&
          other.settle == this.settle &&
          other.refundModeId == this.refundModeId &&
          other.untaxed == this.untaxed &&
          other.tax == this.tax &&
          other.total == this.total &&
          other.balanceAfter == this.balanceAfter &&
          other.note == this.note &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.status == this.status &&
          other.creditNoteName == this.creditNoteName &&
          other.serverReturnId == this.serverReturnId &&
          other.verifyUrl == this.verifyUrl &&
          other.flags == this.flags &&
          other.lastError == this.lastError);
}

class ReturnsCompanion extends UpdateCompanion<ReturnRow> {
  final Value<String> uuid;
  final Value<String> opUuid;
  final Value<int> localSeq;
  final Value<String> receiptNo;
  final Value<int> partnerId;
  final Value<String> customerName;
  final Value<String> customerCode;
  final Value<String> customerAddress;
  final Value<String> customerVat;
  final Value<String?> visitUuid;
  final Value<String> businessDate;
  final Value<DateTime> createdAt;
  final Value<String> settle;
  final Value<int?> refundModeId;
  final Value<double> untaxed;
  final Value<double> tax;
  final Value<double> total;
  final Value<double?> balanceAfter;
  final Value<String> note;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String> status;
  final Value<String> creditNoteName;
  final Value<int?> serverReturnId;
  final Value<String> verifyUrl;
  final Value<String> flags;
  final Value<String?> lastError;
  final Value<int> rowid;
  const ReturnsCompanion({
    this.uuid = const Value.absent(),
    this.opUuid = const Value.absent(),
    this.localSeq = const Value.absent(),
    this.receiptNo = const Value.absent(),
    this.partnerId = const Value.absent(),
    this.customerName = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.customerAddress = const Value.absent(),
    this.customerVat = const Value.absent(),
    this.visitUuid = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.settle = const Value.absent(),
    this.refundModeId = const Value.absent(),
    this.untaxed = const Value.absent(),
    this.tax = const Value.absent(),
    this.total = const Value.absent(),
    this.balanceAfter = const Value.absent(),
    this.note = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.status = const Value.absent(),
    this.creditNoteName = const Value.absent(),
    this.serverReturnId = const Value.absent(),
    this.verifyUrl = const Value.absent(),
    this.flags = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReturnsCompanion.insert({
    required String uuid,
    required String opUuid,
    required int localSeq,
    required String receiptNo,
    required int partnerId,
    this.customerName = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.customerAddress = const Value.absent(),
    this.customerVat = const Value.absent(),
    this.visitUuid = const Value.absent(),
    required String businessDate,
    required DateTime createdAt,
    this.settle = const Value.absent(),
    this.refundModeId = const Value.absent(),
    this.untaxed = const Value.absent(),
    this.tax = const Value.absent(),
    this.total = const Value.absent(),
    this.balanceAfter = const Value.absent(),
    this.note = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.status = const Value.absent(),
    this.creditNoteName = const Value.absent(),
    this.serverReturnId = const Value.absent(),
    this.verifyUrl = const Value.absent(),
    this.flags = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       opUuid = Value(opUuid),
       localSeq = Value(localSeq),
       receiptNo = Value(receiptNo),
       partnerId = Value(partnerId),
       businessDate = Value(businessDate),
       createdAt = Value(createdAt);
  static Insertable<ReturnRow> custom({
    Expression<String>? uuid,
    Expression<String>? opUuid,
    Expression<int>? localSeq,
    Expression<String>? receiptNo,
    Expression<int>? partnerId,
    Expression<String>? customerName,
    Expression<String>? customerCode,
    Expression<String>? customerAddress,
    Expression<String>? customerVat,
    Expression<String>? visitUuid,
    Expression<String>? businessDate,
    Expression<DateTime>? createdAt,
    Expression<String>? settle,
    Expression<int>? refundModeId,
    Expression<double>? untaxed,
    Expression<double>? tax,
    Expression<double>? total,
    Expression<double>? balanceAfter,
    Expression<String>? note,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? status,
    Expression<String>? creditNoteName,
    Expression<int>? serverReturnId,
    Expression<String>? verifyUrl,
    Expression<String>? flags,
    Expression<String>? lastError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (opUuid != null) 'op_uuid': opUuid,
      if (localSeq != null) 'local_seq': localSeq,
      if (receiptNo != null) 'receipt_no': receiptNo,
      if (partnerId != null) 'partner_id': partnerId,
      if (customerName != null) 'customer_name': customerName,
      if (customerCode != null) 'customer_code': customerCode,
      if (customerAddress != null) 'customer_address': customerAddress,
      if (customerVat != null) 'customer_vat': customerVat,
      if (visitUuid != null) 'visit_uuid': visitUuid,
      if (businessDate != null) 'business_date': businessDate,
      if (createdAt != null) 'created_at': createdAt,
      if (settle != null) 'settle': settle,
      if (refundModeId != null) 'refund_mode_id': refundModeId,
      if (untaxed != null) 'untaxed': untaxed,
      if (tax != null) 'tax': tax,
      if (total != null) 'total': total,
      if (balanceAfter != null) 'balance_after': balanceAfter,
      if (note != null) 'note': note,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (status != null) 'status': status,
      if (creditNoteName != null) 'credit_note_name': creditNoteName,
      if (serverReturnId != null) 'server_return_id': serverReturnId,
      if (verifyUrl != null) 'verify_url': verifyUrl,
      if (flags != null) 'flags': flags,
      if (lastError != null) 'last_error': lastError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReturnsCompanion copyWith({
    Value<String>? uuid,
    Value<String>? opUuid,
    Value<int>? localSeq,
    Value<String>? receiptNo,
    Value<int>? partnerId,
    Value<String>? customerName,
    Value<String>? customerCode,
    Value<String>? customerAddress,
    Value<String>? customerVat,
    Value<String?>? visitUuid,
    Value<String>? businessDate,
    Value<DateTime>? createdAt,
    Value<String>? settle,
    Value<int?>? refundModeId,
    Value<double>? untaxed,
    Value<double>? tax,
    Value<double>? total,
    Value<double?>? balanceAfter,
    Value<String>? note,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String>? status,
    Value<String>? creditNoteName,
    Value<int?>? serverReturnId,
    Value<String>? verifyUrl,
    Value<String>? flags,
    Value<String?>? lastError,
    Value<int>? rowid,
  }) {
    return ReturnsCompanion(
      uuid: uuid ?? this.uuid,
      opUuid: opUuid ?? this.opUuid,
      localSeq: localSeq ?? this.localSeq,
      receiptNo: receiptNo ?? this.receiptNo,
      partnerId: partnerId ?? this.partnerId,
      customerName: customerName ?? this.customerName,
      customerCode: customerCode ?? this.customerCode,
      customerAddress: customerAddress ?? this.customerAddress,
      customerVat: customerVat ?? this.customerVat,
      visitUuid: visitUuid ?? this.visitUuid,
      businessDate: businessDate ?? this.businessDate,
      createdAt: createdAt ?? this.createdAt,
      settle: settle ?? this.settle,
      refundModeId: refundModeId ?? this.refundModeId,
      untaxed: untaxed ?? this.untaxed,
      tax: tax ?? this.tax,
      total: total ?? this.total,
      balanceAfter: balanceAfter ?? this.balanceAfter,
      note: note ?? this.note,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      status: status ?? this.status,
      creditNoteName: creditNoteName ?? this.creditNoteName,
      serverReturnId: serverReturnId ?? this.serverReturnId,
      verifyUrl: verifyUrl ?? this.verifyUrl,
      flags: flags ?? this.flags,
      lastError: lastError ?? this.lastError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (opUuid.present) {
      map['op_uuid'] = Variable<String>(opUuid.value);
    }
    if (localSeq.present) {
      map['local_seq'] = Variable<int>(localSeq.value);
    }
    if (receiptNo.present) {
      map['receipt_no'] = Variable<String>(receiptNo.value);
    }
    if (partnerId.present) {
      map['partner_id'] = Variable<int>(partnerId.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (customerCode.present) {
      map['customer_code'] = Variable<String>(customerCode.value);
    }
    if (customerAddress.present) {
      map['customer_address'] = Variable<String>(customerAddress.value);
    }
    if (customerVat.present) {
      map['customer_vat'] = Variable<String>(customerVat.value);
    }
    if (visitUuid.present) {
      map['visit_uuid'] = Variable<String>(visitUuid.value);
    }
    if (businessDate.present) {
      map['business_date'] = Variable<String>(businessDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (settle.present) {
      map['settle'] = Variable<String>(settle.value);
    }
    if (refundModeId.present) {
      map['refund_mode_id'] = Variable<int>(refundModeId.value);
    }
    if (untaxed.present) {
      map['untaxed'] = Variable<double>(untaxed.value);
    }
    if (tax.present) {
      map['tax'] = Variable<double>(tax.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (balanceAfter.present) {
      map['balance_after'] = Variable<double>(balanceAfter.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (creditNoteName.present) {
      map['credit_note_name'] = Variable<String>(creditNoteName.value);
    }
    if (serverReturnId.present) {
      map['server_return_id'] = Variable<int>(serverReturnId.value);
    }
    if (verifyUrl.present) {
      map['verify_url'] = Variable<String>(verifyUrl.value);
    }
    if (flags.present) {
      map['flags'] = Variable<String>(flags.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReturnsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('opUuid: $opUuid, ')
          ..write('localSeq: $localSeq, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('partnerId: $partnerId, ')
          ..write('customerName: $customerName, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerAddress: $customerAddress, ')
          ..write('customerVat: $customerVat, ')
          ..write('visitUuid: $visitUuid, ')
          ..write('businessDate: $businessDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('settle: $settle, ')
          ..write('refundModeId: $refundModeId, ')
          ..write('untaxed: $untaxed, ')
          ..write('tax: $tax, ')
          ..write('total: $total, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('note: $note, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status, ')
          ..write('creditNoteName: $creditNoteName, ')
          ..write('serverReturnId: $serverReturnId, ')
          ..write('verifyUrl: $verifyUrl, ')
          ..write('flags: $flags, ')
          ..write('lastError: $lastError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReturnLinesTable extends ReturnLines
    with TableInfo<$ReturnLinesTable, ReturnLineRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReturnLinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _returnUuidMeta = const VerificationMeta(
    'returnUuid',
  );
  @override
  late final GeneratedColumn<String> returnUuid = GeneratedColumn<String>(
    'return_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _uomIdMeta = const VerificationMeta('uomId');
  @override
  late final GeneratedColumn<int> uomId = GeneratedColumn<int>(
    'uom_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _uomNameMeta = const VerificationMeta(
    'uomName',
  );
  @override
  late final GeneratedColumn<String> uomName = GeneratedColumn<String>(
    'uom_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _factorMeta = const VerificationMeta('factor');
  @override
  late final GeneratedColumn<double> factor = GeneratedColumn<double>(
    'factor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<double> qty = GeneratedColumn<double>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtyBaseMeta = const VerificationMeta(
    'qtyBase',
  );
  @override
  late final GeneratedColumn<double> qtyBase = GeneratedColumn<double>(
    'qty_base',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPriceMeta = const VerificationMeta(
    'unitPrice',
  );
  @override
  late final GeneratedColumn<double> unitPrice = GeneratedColumn<double>(
    'unit_price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _taxIdsMeta = const VerificationMeta('taxIds');
  @override
  late final GeneratedColumn<String> taxIds = GeneratedColumn<String>(
    'tax_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _taxPctMeta = const VerificationMeta('taxPct');
  @override
  late final GeneratedColumn<double> taxPct = GeneratedColumn<double>(
    'tax_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _untaxedMeta = const VerificationMeta(
    'untaxed',
  );
  @override
  late final GeneratedColumn<double> untaxed = GeneratedColumn<double>(
    'untaxed',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _taxMeta = const VerificationMeta('tax');
  @override
  late final GeneratedColumn<double> tax = GeneratedColumn<double>(
    'tax',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<double> total = GeneratedColumn<double>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _reasonIdMeta = const VerificationMeta(
    'reasonId',
  );
  @override
  late final GeneratedColumn<int> reasonId = GeneratedColumn<int>(
    'reason_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonNameMeta = const VerificationMeta(
    'reasonName',
  );
  @override
  late final GeneratedColumn<String> reasonName = GeneratedColumn<String>(
    'reason_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _conditionMeta = const VerificationMeta(
    'condition',
  );
  @override
  late final GeneratedColumn<String> condition = GeneratedColumn<String>(
    'condition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('resellable'),
  );
  static const VerificationMeta _invoiceIdMeta = const VerificationMeta(
    'invoiceId',
  );
  @override
  late final GeneratedColumn<int> invoiceId = GeneratedColumn<int>(
    'invoice_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _expiryDateMeta = const VerificationMeta(
    'expiryDate',
  );
  @override
  late final GeneratedColumn<String> expiryDate = GeneratedColumn<String>(
    'expiry_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    returnUuid,
    position,
    productId,
    name,
    code,
    uomId,
    uomName,
    factor,
    qty,
    qtyBase,
    unitPrice,
    taxIds,
    taxPct,
    untaxed,
    tax,
    total,
    reasonId,
    reasonName,
    condition,
    invoiceId,
    expiryDate,
    photoPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'return_lines';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReturnLineRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('return_uuid')) {
      context.handle(
        _returnUuidMeta,
        returnUuid.isAcceptableOrUnknown(data['return_uuid']!, _returnUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_returnUuidMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    }
    if (data.containsKey('uom_id')) {
      context.handle(
        _uomIdMeta,
        uomId.isAcceptableOrUnknown(data['uom_id']!, _uomIdMeta),
      );
    } else if (isInserting) {
      context.missing(_uomIdMeta);
    }
    if (data.containsKey('uom_name')) {
      context.handle(
        _uomNameMeta,
        uomName.isAcceptableOrUnknown(data['uom_name']!, _uomNameMeta),
      );
    }
    if (data.containsKey('factor')) {
      context.handle(
        _factorMeta,
        factor.isAcceptableOrUnknown(data['factor']!, _factorMeta),
      );
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('qty_base')) {
      context.handle(
        _qtyBaseMeta,
        qtyBase.isAcceptableOrUnknown(data['qty_base']!, _qtyBaseMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyBaseMeta);
    }
    if (data.containsKey('unit_price')) {
      context.handle(
        _unitPriceMeta,
        unitPrice.isAcceptableOrUnknown(data['unit_price']!, _unitPriceMeta),
      );
    } else if (isInserting) {
      context.missing(_unitPriceMeta);
    }
    if (data.containsKey('tax_ids')) {
      context.handle(
        _taxIdsMeta,
        taxIds.isAcceptableOrUnknown(data['tax_ids']!, _taxIdsMeta),
      );
    }
    if (data.containsKey('tax_pct')) {
      context.handle(
        _taxPctMeta,
        taxPct.isAcceptableOrUnknown(data['tax_pct']!, _taxPctMeta),
      );
    }
    if (data.containsKey('untaxed')) {
      context.handle(
        _untaxedMeta,
        untaxed.isAcceptableOrUnknown(data['untaxed']!, _untaxedMeta),
      );
    }
    if (data.containsKey('tax')) {
      context.handle(
        _taxMeta,
        tax.isAcceptableOrUnknown(data['tax']!, _taxMeta),
      );
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    }
    if (data.containsKey('reason_id')) {
      context.handle(
        _reasonIdMeta,
        reasonId.isAcceptableOrUnknown(data['reason_id']!, _reasonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_reasonIdMeta);
    }
    if (data.containsKey('reason_name')) {
      context.handle(
        _reasonNameMeta,
        reasonName.isAcceptableOrUnknown(data['reason_name']!, _reasonNameMeta),
      );
    }
    if (data.containsKey('condition')) {
      context.handle(
        _conditionMeta,
        condition.isAcceptableOrUnknown(data['condition']!, _conditionMeta),
      );
    }
    if (data.containsKey('invoice_id')) {
      context.handle(
        _invoiceIdMeta,
        invoiceId.isAcceptableOrUnknown(data['invoice_id']!, _invoiceIdMeta),
      );
    }
    if (data.containsKey('expiry_date')) {
      context.handle(
        _expiryDateMeta,
        expiryDate.isAcceptableOrUnknown(data['expiry_date']!, _expiryDateMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ReturnLineRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReturnLineRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      returnUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}return_uuid'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      uomId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}uom_id'],
      )!,
      uomName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uom_name'],
      )!,
      factor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}factor'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty'],
      )!,
      qtyBase: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty_base'],
      )!,
      unitPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}unit_price'],
      )!,
      taxIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tax_ids'],
      )!,
      taxPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tax_pct'],
      )!,
      untaxed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}untaxed'],
      )!,
      tax: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tax'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total'],
      )!,
      reasonId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reason_id'],
      )!,
      reasonName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason_name'],
      )!,
      condition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}condition'],
      )!,
      invoiceId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}invoice_id'],
      ),
      expiryDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expiry_date'],
      ),
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
    );
  }

  @override
  $ReturnLinesTable createAlias(String alias) {
    return $ReturnLinesTable(attachedDatabase, alias);
  }
}

class ReturnLineRow extends DataClass implements Insertable<ReturnLineRow> {
  final int id;
  final String returnUuid;
  final int position;
  final int productId;
  final String name;
  final String code;
  final int uomId;
  final String uomName;
  final double factor;
  final double qty;
  final double qtyBase;
  final double unitPrice;
  final String taxIds;
  final double taxPct;
  final double untaxed;
  final double tax;
  final double total;
  final int reasonId;
  final String reasonName;

  /// `resellable`, `damaged`, `expired`: only resellable goods go back to the van stock.
  final String condition;
  final int? invoiceId;
  final String? expiryDate;
  final String? photoPath;
  const ReturnLineRow({
    required this.id,
    required this.returnUuid,
    required this.position,
    required this.productId,
    required this.name,
    required this.code,
    required this.uomId,
    required this.uomName,
    required this.factor,
    required this.qty,
    required this.qtyBase,
    required this.unitPrice,
    required this.taxIds,
    required this.taxPct,
    required this.untaxed,
    required this.tax,
    required this.total,
    required this.reasonId,
    required this.reasonName,
    required this.condition,
    this.invoiceId,
    this.expiryDate,
    this.photoPath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['return_uuid'] = Variable<String>(returnUuid);
    map['position'] = Variable<int>(position);
    map['product_id'] = Variable<int>(productId);
    map['name'] = Variable<String>(name);
    map['code'] = Variable<String>(code);
    map['uom_id'] = Variable<int>(uomId);
    map['uom_name'] = Variable<String>(uomName);
    map['factor'] = Variable<double>(factor);
    map['qty'] = Variable<double>(qty);
    map['qty_base'] = Variable<double>(qtyBase);
    map['unit_price'] = Variable<double>(unitPrice);
    map['tax_ids'] = Variable<String>(taxIds);
    map['tax_pct'] = Variable<double>(taxPct);
    map['untaxed'] = Variable<double>(untaxed);
    map['tax'] = Variable<double>(tax);
    map['total'] = Variable<double>(total);
    map['reason_id'] = Variable<int>(reasonId);
    map['reason_name'] = Variable<String>(reasonName);
    map['condition'] = Variable<String>(condition);
    if (!nullToAbsent || invoiceId != null) {
      map['invoice_id'] = Variable<int>(invoiceId);
    }
    if (!nullToAbsent || expiryDate != null) {
      map['expiry_date'] = Variable<String>(expiryDate);
    }
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    return map;
  }

  ReturnLinesCompanion toCompanion(bool nullToAbsent) {
    return ReturnLinesCompanion(
      id: Value(id),
      returnUuid: Value(returnUuid),
      position: Value(position),
      productId: Value(productId),
      name: Value(name),
      code: Value(code),
      uomId: Value(uomId),
      uomName: Value(uomName),
      factor: Value(factor),
      qty: Value(qty),
      qtyBase: Value(qtyBase),
      unitPrice: Value(unitPrice),
      taxIds: Value(taxIds),
      taxPct: Value(taxPct),
      untaxed: Value(untaxed),
      tax: Value(tax),
      total: Value(total),
      reasonId: Value(reasonId),
      reasonName: Value(reasonName),
      condition: Value(condition),
      invoiceId: invoiceId == null && nullToAbsent
          ? const Value.absent()
          : Value(invoiceId),
      expiryDate: expiryDate == null && nullToAbsent
          ? const Value.absent()
          : Value(expiryDate),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
    );
  }

  factory ReturnLineRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReturnLineRow(
      id: serializer.fromJson<int>(json['id']),
      returnUuid: serializer.fromJson<String>(json['returnUuid']),
      position: serializer.fromJson<int>(json['position']),
      productId: serializer.fromJson<int>(json['productId']),
      name: serializer.fromJson<String>(json['name']),
      code: serializer.fromJson<String>(json['code']),
      uomId: serializer.fromJson<int>(json['uomId']),
      uomName: serializer.fromJson<String>(json['uomName']),
      factor: serializer.fromJson<double>(json['factor']),
      qty: serializer.fromJson<double>(json['qty']),
      qtyBase: serializer.fromJson<double>(json['qtyBase']),
      unitPrice: serializer.fromJson<double>(json['unitPrice']),
      taxIds: serializer.fromJson<String>(json['taxIds']),
      taxPct: serializer.fromJson<double>(json['taxPct']),
      untaxed: serializer.fromJson<double>(json['untaxed']),
      tax: serializer.fromJson<double>(json['tax']),
      total: serializer.fromJson<double>(json['total']),
      reasonId: serializer.fromJson<int>(json['reasonId']),
      reasonName: serializer.fromJson<String>(json['reasonName']),
      condition: serializer.fromJson<String>(json['condition']),
      invoiceId: serializer.fromJson<int?>(json['invoiceId']),
      expiryDate: serializer.fromJson<String?>(json['expiryDate']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'returnUuid': serializer.toJson<String>(returnUuid),
      'position': serializer.toJson<int>(position),
      'productId': serializer.toJson<int>(productId),
      'name': serializer.toJson<String>(name),
      'code': serializer.toJson<String>(code),
      'uomId': serializer.toJson<int>(uomId),
      'uomName': serializer.toJson<String>(uomName),
      'factor': serializer.toJson<double>(factor),
      'qty': serializer.toJson<double>(qty),
      'qtyBase': serializer.toJson<double>(qtyBase),
      'unitPrice': serializer.toJson<double>(unitPrice),
      'taxIds': serializer.toJson<String>(taxIds),
      'taxPct': serializer.toJson<double>(taxPct),
      'untaxed': serializer.toJson<double>(untaxed),
      'tax': serializer.toJson<double>(tax),
      'total': serializer.toJson<double>(total),
      'reasonId': serializer.toJson<int>(reasonId),
      'reasonName': serializer.toJson<String>(reasonName),
      'condition': serializer.toJson<String>(condition),
      'invoiceId': serializer.toJson<int?>(invoiceId),
      'expiryDate': serializer.toJson<String?>(expiryDate),
      'photoPath': serializer.toJson<String?>(photoPath),
    };
  }

  ReturnLineRow copyWith({
    int? id,
    String? returnUuid,
    int? position,
    int? productId,
    String? name,
    String? code,
    int? uomId,
    String? uomName,
    double? factor,
    double? qty,
    double? qtyBase,
    double? unitPrice,
    String? taxIds,
    double? taxPct,
    double? untaxed,
    double? tax,
    double? total,
    int? reasonId,
    String? reasonName,
    String? condition,
    Value<int?> invoiceId = const Value.absent(),
    Value<String?> expiryDate = const Value.absent(),
    Value<String?> photoPath = const Value.absent(),
  }) => ReturnLineRow(
    id: id ?? this.id,
    returnUuid: returnUuid ?? this.returnUuid,
    position: position ?? this.position,
    productId: productId ?? this.productId,
    name: name ?? this.name,
    code: code ?? this.code,
    uomId: uomId ?? this.uomId,
    uomName: uomName ?? this.uomName,
    factor: factor ?? this.factor,
    qty: qty ?? this.qty,
    qtyBase: qtyBase ?? this.qtyBase,
    unitPrice: unitPrice ?? this.unitPrice,
    taxIds: taxIds ?? this.taxIds,
    taxPct: taxPct ?? this.taxPct,
    untaxed: untaxed ?? this.untaxed,
    tax: tax ?? this.tax,
    total: total ?? this.total,
    reasonId: reasonId ?? this.reasonId,
    reasonName: reasonName ?? this.reasonName,
    condition: condition ?? this.condition,
    invoiceId: invoiceId.present ? invoiceId.value : this.invoiceId,
    expiryDate: expiryDate.present ? expiryDate.value : this.expiryDate,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
  );
  ReturnLineRow copyWithCompanion(ReturnLinesCompanion data) {
    return ReturnLineRow(
      id: data.id.present ? data.id.value : this.id,
      returnUuid: data.returnUuid.present
          ? data.returnUuid.value
          : this.returnUuid,
      position: data.position.present ? data.position.value : this.position,
      productId: data.productId.present ? data.productId.value : this.productId,
      name: data.name.present ? data.name.value : this.name,
      code: data.code.present ? data.code.value : this.code,
      uomId: data.uomId.present ? data.uomId.value : this.uomId,
      uomName: data.uomName.present ? data.uomName.value : this.uomName,
      factor: data.factor.present ? data.factor.value : this.factor,
      qty: data.qty.present ? data.qty.value : this.qty,
      qtyBase: data.qtyBase.present ? data.qtyBase.value : this.qtyBase,
      unitPrice: data.unitPrice.present ? data.unitPrice.value : this.unitPrice,
      taxIds: data.taxIds.present ? data.taxIds.value : this.taxIds,
      taxPct: data.taxPct.present ? data.taxPct.value : this.taxPct,
      untaxed: data.untaxed.present ? data.untaxed.value : this.untaxed,
      tax: data.tax.present ? data.tax.value : this.tax,
      total: data.total.present ? data.total.value : this.total,
      reasonId: data.reasonId.present ? data.reasonId.value : this.reasonId,
      reasonName: data.reasonName.present
          ? data.reasonName.value
          : this.reasonName,
      condition: data.condition.present ? data.condition.value : this.condition,
      invoiceId: data.invoiceId.present ? data.invoiceId.value : this.invoiceId,
      expiryDate: data.expiryDate.present
          ? data.expiryDate.value
          : this.expiryDate,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReturnLineRow(')
          ..write('id: $id, ')
          ..write('returnUuid: $returnUuid, ')
          ..write('position: $position, ')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('uomId: $uomId, ')
          ..write('uomName: $uomName, ')
          ..write('factor: $factor, ')
          ..write('qty: $qty, ')
          ..write('qtyBase: $qtyBase, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('taxIds: $taxIds, ')
          ..write('taxPct: $taxPct, ')
          ..write('untaxed: $untaxed, ')
          ..write('tax: $tax, ')
          ..write('total: $total, ')
          ..write('reasonId: $reasonId, ')
          ..write('reasonName: $reasonName, ')
          ..write('condition: $condition, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('photoPath: $photoPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    returnUuid,
    position,
    productId,
    name,
    code,
    uomId,
    uomName,
    factor,
    qty,
    qtyBase,
    unitPrice,
    taxIds,
    taxPct,
    untaxed,
    tax,
    total,
    reasonId,
    reasonName,
    condition,
    invoiceId,
    expiryDate,
    photoPath,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReturnLineRow &&
          other.id == this.id &&
          other.returnUuid == this.returnUuid &&
          other.position == this.position &&
          other.productId == this.productId &&
          other.name == this.name &&
          other.code == this.code &&
          other.uomId == this.uomId &&
          other.uomName == this.uomName &&
          other.factor == this.factor &&
          other.qty == this.qty &&
          other.qtyBase == this.qtyBase &&
          other.unitPrice == this.unitPrice &&
          other.taxIds == this.taxIds &&
          other.taxPct == this.taxPct &&
          other.untaxed == this.untaxed &&
          other.tax == this.tax &&
          other.total == this.total &&
          other.reasonId == this.reasonId &&
          other.reasonName == this.reasonName &&
          other.condition == this.condition &&
          other.invoiceId == this.invoiceId &&
          other.expiryDate == this.expiryDate &&
          other.photoPath == this.photoPath);
}

class ReturnLinesCompanion extends UpdateCompanion<ReturnLineRow> {
  final Value<int> id;
  final Value<String> returnUuid;
  final Value<int> position;
  final Value<int> productId;
  final Value<String> name;
  final Value<String> code;
  final Value<int> uomId;
  final Value<String> uomName;
  final Value<double> factor;
  final Value<double> qty;
  final Value<double> qtyBase;
  final Value<double> unitPrice;
  final Value<String> taxIds;
  final Value<double> taxPct;
  final Value<double> untaxed;
  final Value<double> tax;
  final Value<double> total;
  final Value<int> reasonId;
  final Value<String> reasonName;
  final Value<String> condition;
  final Value<int?> invoiceId;
  final Value<String?> expiryDate;
  final Value<String?> photoPath;
  const ReturnLinesCompanion({
    this.id = const Value.absent(),
    this.returnUuid = const Value.absent(),
    this.position = const Value.absent(),
    this.productId = const Value.absent(),
    this.name = const Value.absent(),
    this.code = const Value.absent(),
    this.uomId = const Value.absent(),
    this.uomName = const Value.absent(),
    this.factor = const Value.absent(),
    this.qty = const Value.absent(),
    this.qtyBase = const Value.absent(),
    this.unitPrice = const Value.absent(),
    this.taxIds = const Value.absent(),
    this.taxPct = const Value.absent(),
    this.untaxed = const Value.absent(),
    this.tax = const Value.absent(),
    this.total = const Value.absent(),
    this.reasonId = const Value.absent(),
    this.reasonName = const Value.absent(),
    this.condition = const Value.absent(),
    this.invoiceId = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.photoPath = const Value.absent(),
  });
  ReturnLinesCompanion.insert({
    this.id = const Value.absent(),
    required String returnUuid,
    this.position = const Value.absent(),
    required int productId,
    this.name = const Value.absent(),
    this.code = const Value.absent(),
    required int uomId,
    this.uomName = const Value.absent(),
    this.factor = const Value.absent(),
    required double qty,
    required double qtyBase,
    required double unitPrice,
    this.taxIds = const Value.absent(),
    this.taxPct = const Value.absent(),
    this.untaxed = const Value.absent(),
    this.tax = const Value.absent(),
    this.total = const Value.absent(),
    required int reasonId,
    this.reasonName = const Value.absent(),
    this.condition = const Value.absent(),
    this.invoiceId = const Value.absent(),
    this.expiryDate = const Value.absent(),
    this.photoPath = const Value.absent(),
  }) : returnUuid = Value(returnUuid),
       productId = Value(productId),
       uomId = Value(uomId),
       qty = Value(qty),
       qtyBase = Value(qtyBase),
       unitPrice = Value(unitPrice),
       reasonId = Value(reasonId);
  static Insertable<ReturnLineRow> custom({
    Expression<int>? id,
    Expression<String>? returnUuid,
    Expression<int>? position,
    Expression<int>? productId,
    Expression<String>? name,
    Expression<String>? code,
    Expression<int>? uomId,
    Expression<String>? uomName,
    Expression<double>? factor,
    Expression<double>? qty,
    Expression<double>? qtyBase,
    Expression<double>? unitPrice,
    Expression<String>? taxIds,
    Expression<double>? taxPct,
    Expression<double>? untaxed,
    Expression<double>? tax,
    Expression<double>? total,
    Expression<int>? reasonId,
    Expression<String>? reasonName,
    Expression<String>? condition,
    Expression<int>? invoiceId,
    Expression<String>? expiryDate,
    Expression<String>? photoPath,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (returnUuid != null) 'return_uuid': returnUuid,
      if (position != null) 'position': position,
      if (productId != null) 'product_id': productId,
      if (name != null) 'name': name,
      if (code != null) 'code': code,
      if (uomId != null) 'uom_id': uomId,
      if (uomName != null) 'uom_name': uomName,
      if (factor != null) 'factor': factor,
      if (qty != null) 'qty': qty,
      if (qtyBase != null) 'qty_base': qtyBase,
      if (unitPrice != null) 'unit_price': unitPrice,
      if (taxIds != null) 'tax_ids': taxIds,
      if (taxPct != null) 'tax_pct': taxPct,
      if (untaxed != null) 'untaxed': untaxed,
      if (tax != null) 'tax': tax,
      if (total != null) 'total': total,
      if (reasonId != null) 'reason_id': reasonId,
      if (reasonName != null) 'reason_name': reasonName,
      if (condition != null) 'condition': condition,
      if (invoiceId != null) 'invoice_id': invoiceId,
      if (expiryDate != null) 'expiry_date': expiryDate,
      if (photoPath != null) 'photo_path': photoPath,
    });
  }

  ReturnLinesCompanion copyWith({
    Value<int>? id,
    Value<String>? returnUuid,
    Value<int>? position,
    Value<int>? productId,
    Value<String>? name,
    Value<String>? code,
    Value<int>? uomId,
    Value<String>? uomName,
    Value<double>? factor,
    Value<double>? qty,
    Value<double>? qtyBase,
    Value<double>? unitPrice,
    Value<String>? taxIds,
    Value<double>? taxPct,
    Value<double>? untaxed,
    Value<double>? tax,
    Value<double>? total,
    Value<int>? reasonId,
    Value<String>? reasonName,
    Value<String>? condition,
    Value<int?>? invoiceId,
    Value<String?>? expiryDate,
    Value<String?>? photoPath,
  }) {
    return ReturnLinesCompanion(
      id: id ?? this.id,
      returnUuid: returnUuid ?? this.returnUuid,
      position: position ?? this.position,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      code: code ?? this.code,
      uomId: uomId ?? this.uomId,
      uomName: uomName ?? this.uomName,
      factor: factor ?? this.factor,
      qty: qty ?? this.qty,
      qtyBase: qtyBase ?? this.qtyBase,
      unitPrice: unitPrice ?? this.unitPrice,
      taxIds: taxIds ?? this.taxIds,
      taxPct: taxPct ?? this.taxPct,
      untaxed: untaxed ?? this.untaxed,
      tax: tax ?? this.tax,
      total: total ?? this.total,
      reasonId: reasonId ?? this.reasonId,
      reasonName: reasonName ?? this.reasonName,
      condition: condition ?? this.condition,
      invoiceId: invoiceId ?? this.invoiceId,
      expiryDate: expiryDate ?? this.expiryDate,
      photoPath: photoPath ?? this.photoPath,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (returnUuid.present) {
      map['return_uuid'] = Variable<String>(returnUuid.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (uomId.present) {
      map['uom_id'] = Variable<int>(uomId.value);
    }
    if (uomName.present) {
      map['uom_name'] = Variable<String>(uomName.value);
    }
    if (factor.present) {
      map['factor'] = Variable<double>(factor.value);
    }
    if (qty.present) {
      map['qty'] = Variable<double>(qty.value);
    }
    if (qtyBase.present) {
      map['qty_base'] = Variable<double>(qtyBase.value);
    }
    if (unitPrice.present) {
      map['unit_price'] = Variable<double>(unitPrice.value);
    }
    if (taxIds.present) {
      map['tax_ids'] = Variable<String>(taxIds.value);
    }
    if (taxPct.present) {
      map['tax_pct'] = Variable<double>(taxPct.value);
    }
    if (untaxed.present) {
      map['untaxed'] = Variable<double>(untaxed.value);
    }
    if (tax.present) {
      map['tax'] = Variable<double>(tax.value);
    }
    if (total.present) {
      map['total'] = Variable<double>(total.value);
    }
    if (reasonId.present) {
      map['reason_id'] = Variable<int>(reasonId.value);
    }
    if (reasonName.present) {
      map['reason_name'] = Variable<String>(reasonName.value);
    }
    if (condition.present) {
      map['condition'] = Variable<String>(condition.value);
    }
    if (invoiceId.present) {
      map['invoice_id'] = Variable<int>(invoiceId.value);
    }
    if (expiryDate.present) {
      map['expiry_date'] = Variable<String>(expiryDate.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReturnLinesCompanion(')
          ..write('id: $id, ')
          ..write('returnUuid: $returnUuid, ')
          ..write('position: $position, ')
          ..write('productId: $productId, ')
          ..write('name: $name, ')
          ..write('code: $code, ')
          ..write('uomId: $uomId, ')
          ..write('uomName: $uomName, ')
          ..write('factor: $factor, ')
          ..write('qty: $qty, ')
          ..write('qtyBase: $qtyBase, ')
          ..write('unitPrice: $unitPrice, ')
          ..write('taxIds: $taxIds, ')
          ..write('taxPct: $taxPct, ')
          ..write('untaxed: $untaxed, ')
          ..write('tax: $tax, ')
          ..write('total: $total, ')
          ..write('reasonId: $reasonId, ')
          ..write('reasonName: $reasonName, ')
          ..write('condition: $condition, ')
          ..write('invoiceId: $invoiceId, ')
          ..write('expiryDate: $expiryDate, ')
          ..write('photoPath: $photoPath')
          ..write(')'))
        .toString();
  }
}

class $CollectionsTable extends Collections
    with TableInfo<$CollectionsTable, CollectionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CollectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opUuidMeta = const VerificationMeta('opUuid');
  @override
  late final GeneratedColumn<String> opUuid = GeneratedColumn<String>(
    'op_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localSeqMeta = const VerificationMeta(
    'localSeq',
  );
  @override
  late final GeneratedColumn<int> localSeq = GeneratedColumn<int>(
    'local_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receiptNoMeta = const VerificationMeta(
    'receiptNo',
  );
  @override
  late final GeneratedColumn<String> receiptNo = GeneratedColumn<String>(
    'receipt_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partnerIdMeta = const VerificationMeta(
    'partnerId',
  );
  @override
  late final GeneratedColumn<int> partnerId = GeneratedColumn<int>(
    'partner_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _customerCodeMeta = const VerificationMeta(
    'customerCode',
  );
  @override
  late final GeneratedColumn<String> customerCode = GeneratedColumn<String>(
    'customer_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _customerAddressMeta = const VerificationMeta(
    'customerAddress',
  );
  @override
  late final GeneratedColumn<String> customerAddress = GeneratedColumn<String>(
    'customer_address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _customerVatMeta = const VerificationMeta(
    'customerVat',
  );
  @override
  late final GeneratedColumn<String> customerVat = GeneratedColumn<String>(
    'customer_vat',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _visitUuidMeta = const VerificationMeta(
    'visitUuid',
  );
  @override
  late final GeneratedColumn<String> visitUuid = GeneratedColumn<String>(
    'visit_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _businessDateMeta = const VerificationMeta(
    'businessDate',
  );
  @override
  late final GeneratedColumn<String> businessDate = GeneratedColumn<String>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeIdMeta = const VerificationMeta('modeId');
  @override
  late final GeneratedColumn<int> modeId = GeneratedColumn<int>(
    'mode_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeTypeMeta = const VerificationMeta(
    'modeType',
  );
  @override
  late final GeneratedColumn<String> modeType = GeneratedColumn<String>(
    'mode_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeNameMeta = const VerificationMeta(
    'modeName',
  );
  @override
  late final GeneratedColumn<String> modeName = GeneratedColumn<String>(
    'mode_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _checkNoMeta = const VerificationMeta(
    'checkNo',
  );
  @override
  late final GeneratedColumn<String> checkNo = GeneratedColumn<String>(
    'check_no',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _bankMeta = const VerificationMeta('bank');
  @override
  late final GeneratedColumn<String> bank = GeneratedColumn<String>(
    'bank',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _checkDateMeta = const VerificationMeta(
    'checkDate',
  );
  @override
  late final GeneratedColumn<String> checkDate = GeneratedColumn<String>(
    'check_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _allocationsMeta = const VerificationMeta(
    'allocations',
  );
  @override
  late final GeneratedColumn<String> allocations = GeneratedColumn<String>(
    'allocations',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _unallocatedMeta = const VerificationMeta(
    'unallocated',
  );
  @override
  late final GeneratedColumn<double> unallocated = GeneratedColumn<double>(
    'unallocated',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _balanceAfterMeta = const VerificationMeta(
    'balanceAfter',
  );
  @override
  late final GeneratedColumn<double> balanceAfter = GeneratedColumn<double>(
    'balance_after',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _flagsMeta = const VerificationMeta('flags');
  @override
  late final GeneratedColumn<String> flags = GeneratedColumn<String>(
    'flags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    opUuid,
    localSeq,
    receiptNo,
    partnerId,
    customerName,
    customerCode,
    customerAddress,
    customerVat,
    visitUuid,
    businessDate,
    createdAt,
    modeId,
    modeType,
    modeName,
    amount,
    reference,
    checkNo,
    bank,
    checkDate,
    photoPath,
    allocations,
    unallocated,
    balanceAfter,
    latitude,
    longitude,
    status,
    flags,
    lastError,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'collections';
  @override
  VerificationContext validateIntegrity(
    Insertable<CollectionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('op_uuid')) {
      context.handle(
        _opUuidMeta,
        opUuid.isAcceptableOrUnknown(data['op_uuid']!, _opUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_opUuidMeta);
    }
    if (data.containsKey('local_seq')) {
      context.handle(
        _localSeqMeta,
        localSeq.isAcceptableOrUnknown(data['local_seq']!, _localSeqMeta),
      );
    } else if (isInserting) {
      context.missing(_localSeqMeta);
    }
    if (data.containsKey('receipt_no')) {
      context.handle(
        _receiptNoMeta,
        receiptNo.isAcceptableOrUnknown(data['receipt_no']!, _receiptNoMeta),
      );
    } else if (isInserting) {
      context.missing(_receiptNoMeta);
    }
    if (data.containsKey('partner_id')) {
      context.handle(
        _partnerIdMeta,
        partnerId.isAcceptableOrUnknown(data['partner_id']!, _partnerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_partnerIdMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    }
    if (data.containsKey('customer_code')) {
      context.handle(
        _customerCodeMeta,
        customerCode.isAcceptableOrUnknown(
          data['customer_code']!,
          _customerCodeMeta,
        ),
      );
    }
    if (data.containsKey('customer_address')) {
      context.handle(
        _customerAddressMeta,
        customerAddress.isAcceptableOrUnknown(
          data['customer_address']!,
          _customerAddressMeta,
        ),
      );
    }
    if (data.containsKey('customer_vat')) {
      context.handle(
        _customerVatMeta,
        customerVat.isAcceptableOrUnknown(
          data['customer_vat']!,
          _customerVatMeta,
        ),
      );
    }
    if (data.containsKey('visit_uuid')) {
      context.handle(
        _visitUuidMeta,
        visitUuid.isAcceptableOrUnknown(data['visit_uuid']!, _visitUuidMeta),
      );
    }
    if (data.containsKey('business_date')) {
      context.handle(
        _businessDateMeta,
        businessDate.isAcceptableOrUnknown(
          data['business_date']!,
          _businessDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_businessDateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('mode_id')) {
      context.handle(
        _modeIdMeta,
        modeId.isAcceptableOrUnknown(data['mode_id']!, _modeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_modeIdMeta);
    }
    if (data.containsKey('mode_type')) {
      context.handle(
        _modeTypeMeta,
        modeType.isAcceptableOrUnknown(data['mode_type']!, _modeTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeTypeMeta);
    }
    if (data.containsKey('mode_name')) {
      context.handle(
        _modeNameMeta,
        modeName.isAcceptableOrUnknown(data['mode_name']!, _modeNameMeta),
      );
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    }
    if (data.containsKey('check_no')) {
      context.handle(
        _checkNoMeta,
        checkNo.isAcceptableOrUnknown(data['check_no']!, _checkNoMeta),
      );
    }
    if (data.containsKey('bank')) {
      context.handle(
        _bankMeta,
        bank.isAcceptableOrUnknown(data['bank']!, _bankMeta),
      );
    }
    if (data.containsKey('check_date')) {
      context.handle(
        _checkDateMeta,
        checkDate.isAcceptableOrUnknown(data['check_date']!, _checkDateMeta),
      );
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    }
    if (data.containsKey('allocations')) {
      context.handle(
        _allocationsMeta,
        allocations.isAcceptableOrUnknown(
          data['allocations']!,
          _allocationsMeta,
        ),
      );
    }
    if (data.containsKey('unallocated')) {
      context.handle(
        _unallocatedMeta,
        unallocated.isAcceptableOrUnknown(
          data['unallocated']!,
          _unallocatedMeta,
        ),
      );
    }
    if (data.containsKey('balance_after')) {
      context.handle(
        _balanceAfterMeta,
        balanceAfter.isAcceptableOrUnknown(
          data['balance_after']!,
          _balanceAfterMeta,
        ),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('flags')) {
      context.handle(
        _flagsMeta,
        flags.isAcceptableOrUnknown(data['flags']!, _flagsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  CollectionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CollectionRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      opUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op_uuid'],
      )!,
      localSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_seq'],
      )!,
      receiptNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_no'],
      )!,
      partnerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}partner_id'],
      )!,
      customerName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_name'],
      )!,
      customerCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_code'],
      )!,
      customerAddress: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_address'],
      )!,
      customerVat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_vat'],
      )!,
      visitUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}visit_uuid'],
      ),
      businessDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      modeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}mode_id'],
      )!,
      modeType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode_type'],
      )!,
      modeName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode_name'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      )!,
      checkNo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}check_no'],
      )!,
      bank: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank'],
      )!,
      checkDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}check_date'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      ),
      allocations: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allocations'],
      )!,
      unallocated: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}unallocated'],
      )!,
      balanceAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance_after'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      flags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}flags'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
    );
  }

  @override
  $CollectionsTable createAlias(String alias) {
    return $CollectionsTable(attachedDatabase, alias);
  }
}

class CollectionRow extends DataClass implements Insertable<CollectionRow> {
  final String uuid;
  final String opUuid;
  final int localSeq;
  final String receiptNo;
  final int partnerId;
  final String customerName;
  final String customerCode;
  final String customerAddress;
  final String customerVat;
  final String? visitUuid;
  final String businessDate;
  final DateTime createdAt;
  final int modeId;
  final String modeType;
  final String modeName;
  final double amount;
  final String reference;
  final String checkNo;
  final String bank;
  final String checkDate;
  final String? photoPath;

  /// JSON list of `{invoice_id, invoice, amount}` chosen on the device.
  final String allocations;
  final double unallocated;
  final double? balanceAfter;
  final double? latitude;
  final double? longitude;
  final String status;
  final String flags;
  final String? lastError;
  const CollectionRow({
    required this.uuid,
    required this.opUuid,
    required this.localSeq,
    required this.receiptNo,
    required this.partnerId,
    required this.customerName,
    required this.customerCode,
    required this.customerAddress,
    required this.customerVat,
    this.visitUuid,
    required this.businessDate,
    required this.createdAt,
    required this.modeId,
    required this.modeType,
    required this.modeName,
    required this.amount,
    required this.reference,
    required this.checkNo,
    required this.bank,
    required this.checkDate,
    this.photoPath,
    required this.allocations,
    required this.unallocated,
    this.balanceAfter,
    this.latitude,
    this.longitude,
    required this.status,
    required this.flags,
    this.lastError,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['op_uuid'] = Variable<String>(opUuid);
    map['local_seq'] = Variable<int>(localSeq);
    map['receipt_no'] = Variable<String>(receiptNo);
    map['partner_id'] = Variable<int>(partnerId);
    map['customer_name'] = Variable<String>(customerName);
    map['customer_code'] = Variable<String>(customerCode);
    map['customer_address'] = Variable<String>(customerAddress);
    map['customer_vat'] = Variable<String>(customerVat);
    if (!nullToAbsent || visitUuid != null) {
      map['visit_uuid'] = Variable<String>(visitUuid);
    }
    map['business_date'] = Variable<String>(businessDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['mode_id'] = Variable<int>(modeId);
    map['mode_type'] = Variable<String>(modeType);
    map['mode_name'] = Variable<String>(modeName);
    map['amount'] = Variable<double>(amount);
    map['reference'] = Variable<String>(reference);
    map['check_no'] = Variable<String>(checkNo);
    map['bank'] = Variable<String>(bank);
    map['check_date'] = Variable<String>(checkDate);
    if (!nullToAbsent || photoPath != null) {
      map['photo_path'] = Variable<String>(photoPath);
    }
    map['allocations'] = Variable<String>(allocations);
    map['unallocated'] = Variable<double>(unallocated);
    if (!nullToAbsent || balanceAfter != null) {
      map['balance_after'] = Variable<double>(balanceAfter);
    }
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<double>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<double>(longitude);
    }
    map['status'] = Variable<String>(status);
    map['flags'] = Variable<String>(flags);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    return map;
  }

  CollectionsCompanion toCompanion(bool nullToAbsent) {
    return CollectionsCompanion(
      uuid: Value(uuid),
      opUuid: Value(opUuid),
      localSeq: Value(localSeq),
      receiptNo: Value(receiptNo),
      partnerId: Value(partnerId),
      customerName: Value(customerName),
      customerCode: Value(customerCode),
      customerAddress: Value(customerAddress),
      customerVat: Value(customerVat),
      visitUuid: visitUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(visitUuid),
      businessDate: Value(businessDate),
      createdAt: Value(createdAt),
      modeId: Value(modeId),
      modeType: Value(modeType),
      modeName: Value(modeName),
      amount: Value(amount),
      reference: Value(reference),
      checkNo: Value(checkNo),
      bank: Value(bank),
      checkDate: Value(checkDate),
      photoPath: photoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(photoPath),
      allocations: Value(allocations),
      unallocated: Value(unallocated),
      balanceAfter: balanceAfter == null && nullToAbsent
          ? const Value.absent()
          : Value(balanceAfter),
      latitude: latitude == null && nullToAbsent
          ? const Value.absent()
          : Value(latitude),
      longitude: longitude == null && nullToAbsent
          ? const Value.absent()
          : Value(longitude),
      status: Value(status),
      flags: Value(flags),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
    );
  }

  factory CollectionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CollectionRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      opUuid: serializer.fromJson<String>(json['opUuid']),
      localSeq: serializer.fromJson<int>(json['localSeq']),
      receiptNo: serializer.fromJson<String>(json['receiptNo']),
      partnerId: serializer.fromJson<int>(json['partnerId']),
      customerName: serializer.fromJson<String>(json['customerName']),
      customerCode: serializer.fromJson<String>(json['customerCode']),
      customerAddress: serializer.fromJson<String>(json['customerAddress']),
      customerVat: serializer.fromJson<String>(json['customerVat']),
      visitUuid: serializer.fromJson<String?>(json['visitUuid']),
      businessDate: serializer.fromJson<String>(json['businessDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      modeId: serializer.fromJson<int>(json['modeId']),
      modeType: serializer.fromJson<String>(json['modeType']),
      modeName: serializer.fromJson<String>(json['modeName']),
      amount: serializer.fromJson<double>(json['amount']),
      reference: serializer.fromJson<String>(json['reference']),
      checkNo: serializer.fromJson<String>(json['checkNo']),
      bank: serializer.fromJson<String>(json['bank']),
      checkDate: serializer.fromJson<String>(json['checkDate']),
      photoPath: serializer.fromJson<String?>(json['photoPath']),
      allocations: serializer.fromJson<String>(json['allocations']),
      unallocated: serializer.fromJson<double>(json['unallocated']),
      balanceAfter: serializer.fromJson<double?>(json['balanceAfter']),
      latitude: serializer.fromJson<double?>(json['latitude']),
      longitude: serializer.fromJson<double?>(json['longitude']),
      status: serializer.fromJson<String>(json['status']),
      flags: serializer.fromJson<String>(json['flags']),
      lastError: serializer.fromJson<String?>(json['lastError']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'opUuid': serializer.toJson<String>(opUuid),
      'localSeq': serializer.toJson<int>(localSeq),
      'receiptNo': serializer.toJson<String>(receiptNo),
      'partnerId': serializer.toJson<int>(partnerId),
      'customerName': serializer.toJson<String>(customerName),
      'customerCode': serializer.toJson<String>(customerCode),
      'customerAddress': serializer.toJson<String>(customerAddress),
      'customerVat': serializer.toJson<String>(customerVat),
      'visitUuid': serializer.toJson<String?>(visitUuid),
      'businessDate': serializer.toJson<String>(businessDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'modeId': serializer.toJson<int>(modeId),
      'modeType': serializer.toJson<String>(modeType),
      'modeName': serializer.toJson<String>(modeName),
      'amount': serializer.toJson<double>(amount),
      'reference': serializer.toJson<String>(reference),
      'checkNo': serializer.toJson<String>(checkNo),
      'bank': serializer.toJson<String>(bank),
      'checkDate': serializer.toJson<String>(checkDate),
      'photoPath': serializer.toJson<String?>(photoPath),
      'allocations': serializer.toJson<String>(allocations),
      'unallocated': serializer.toJson<double>(unallocated),
      'balanceAfter': serializer.toJson<double?>(balanceAfter),
      'latitude': serializer.toJson<double?>(latitude),
      'longitude': serializer.toJson<double?>(longitude),
      'status': serializer.toJson<String>(status),
      'flags': serializer.toJson<String>(flags),
      'lastError': serializer.toJson<String?>(lastError),
    };
  }

  CollectionRow copyWith({
    String? uuid,
    String? opUuid,
    int? localSeq,
    String? receiptNo,
    int? partnerId,
    String? customerName,
    String? customerCode,
    String? customerAddress,
    String? customerVat,
    Value<String?> visitUuid = const Value.absent(),
    String? businessDate,
    DateTime? createdAt,
    int? modeId,
    String? modeType,
    String? modeName,
    double? amount,
    String? reference,
    String? checkNo,
    String? bank,
    String? checkDate,
    Value<String?> photoPath = const Value.absent(),
    String? allocations,
    double? unallocated,
    Value<double?> balanceAfter = const Value.absent(),
    Value<double?> latitude = const Value.absent(),
    Value<double?> longitude = const Value.absent(),
    String? status,
    String? flags,
    Value<String?> lastError = const Value.absent(),
  }) => CollectionRow(
    uuid: uuid ?? this.uuid,
    opUuid: opUuid ?? this.opUuid,
    localSeq: localSeq ?? this.localSeq,
    receiptNo: receiptNo ?? this.receiptNo,
    partnerId: partnerId ?? this.partnerId,
    customerName: customerName ?? this.customerName,
    customerCode: customerCode ?? this.customerCode,
    customerAddress: customerAddress ?? this.customerAddress,
    customerVat: customerVat ?? this.customerVat,
    visitUuid: visitUuid.present ? visitUuid.value : this.visitUuid,
    businessDate: businessDate ?? this.businessDate,
    createdAt: createdAt ?? this.createdAt,
    modeId: modeId ?? this.modeId,
    modeType: modeType ?? this.modeType,
    modeName: modeName ?? this.modeName,
    amount: amount ?? this.amount,
    reference: reference ?? this.reference,
    checkNo: checkNo ?? this.checkNo,
    bank: bank ?? this.bank,
    checkDate: checkDate ?? this.checkDate,
    photoPath: photoPath.present ? photoPath.value : this.photoPath,
    allocations: allocations ?? this.allocations,
    unallocated: unallocated ?? this.unallocated,
    balanceAfter: balanceAfter.present ? balanceAfter.value : this.balanceAfter,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    status: status ?? this.status,
    flags: flags ?? this.flags,
    lastError: lastError.present ? lastError.value : this.lastError,
  );
  CollectionRow copyWithCompanion(CollectionsCompanion data) {
    return CollectionRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      opUuid: data.opUuid.present ? data.opUuid.value : this.opUuid,
      localSeq: data.localSeq.present ? data.localSeq.value : this.localSeq,
      receiptNo: data.receiptNo.present ? data.receiptNo.value : this.receiptNo,
      partnerId: data.partnerId.present ? data.partnerId.value : this.partnerId,
      customerName: data.customerName.present
          ? data.customerName.value
          : this.customerName,
      customerCode: data.customerCode.present
          ? data.customerCode.value
          : this.customerCode,
      customerAddress: data.customerAddress.present
          ? data.customerAddress.value
          : this.customerAddress,
      customerVat: data.customerVat.present
          ? data.customerVat.value
          : this.customerVat,
      visitUuid: data.visitUuid.present ? data.visitUuid.value : this.visitUuid,
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      modeId: data.modeId.present ? data.modeId.value : this.modeId,
      modeType: data.modeType.present ? data.modeType.value : this.modeType,
      modeName: data.modeName.present ? data.modeName.value : this.modeName,
      amount: data.amount.present ? data.amount.value : this.amount,
      reference: data.reference.present ? data.reference.value : this.reference,
      checkNo: data.checkNo.present ? data.checkNo.value : this.checkNo,
      bank: data.bank.present ? data.bank.value : this.bank,
      checkDate: data.checkDate.present ? data.checkDate.value : this.checkDate,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      allocations: data.allocations.present
          ? data.allocations.value
          : this.allocations,
      unallocated: data.unallocated.present
          ? data.unallocated.value
          : this.unallocated,
      balanceAfter: data.balanceAfter.present
          ? data.balanceAfter.value
          : this.balanceAfter,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      status: data.status.present ? data.status.value : this.status,
      flags: data.flags.present ? data.flags.value : this.flags,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CollectionRow(')
          ..write('uuid: $uuid, ')
          ..write('opUuid: $opUuid, ')
          ..write('localSeq: $localSeq, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('partnerId: $partnerId, ')
          ..write('customerName: $customerName, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerAddress: $customerAddress, ')
          ..write('customerVat: $customerVat, ')
          ..write('visitUuid: $visitUuid, ')
          ..write('businessDate: $businessDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('modeId: $modeId, ')
          ..write('modeType: $modeType, ')
          ..write('modeName: $modeName, ')
          ..write('amount: $amount, ')
          ..write('reference: $reference, ')
          ..write('checkNo: $checkNo, ')
          ..write('bank: $bank, ')
          ..write('checkDate: $checkDate, ')
          ..write('photoPath: $photoPath, ')
          ..write('allocations: $allocations, ')
          ..write('unallocated: $unallocated, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status, ')
          ..write('flags: $flags, ')
          ..write('lastError: $lastError')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    uuid,
    opUuid,
    localSeq,
    receiptNo,
    partnerId,
    customerName,
    customerCode,
    customerAddress,
    customerVat,
    visitUuid,
    businessDate,
    createdAt,
    modeId,
    modeType,
    modeName,
    amount,
    reference,
    checkNo,
    bank,
    checkDate,
    photoPath,
    allocations,
    unallocated,
    balanceAfter,
    latitude,
    longitude,
    status,
    flags,
    lastError,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CollectionRow &&
          other.uuid == this.uuid &&
          other.opUuid == this.opUuid &&
          other.localSeq == this.localSeq &&
          other.receiptNo == this.receiptNo &&
          other.partnerId == this.partnerId &&
          other.customerName == this.customerName &&
          other.customerCode == this.customerCode &&
          other.customerAddress == this.customerAddress &&
          other.customerVat == this.customerVat &&
          other.visitUuid == this.visitUuid &&
          other.businessDate == this.businessDate &&
          other.createdAt == this.createdAt &&
          other.modeId == this.modeId &&
          other.modeType == this.modeType &&
          other.modeName == this.modeName &&
          other.amount == this.amount &&
          other.reference == this.reference &&
          other.checkNo == this.checkNo &&
          other.bank == this.bank &&
          other.checkDate == this.checkDate &&
          other.photoPath == this.photoPath &&
          other.allocations == this.allocations &&
          other.unallocated == this.unallocated &&
          other.balanceAfter == this.balanceAfter &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.status == this.status &&
          other.flags == this.flags &&
          other.lastError == this.lastError);
}

class CollectionsCompanion extends UpdateCompanion<CollectionRow> {
  final Value<String> uuid;
  final Value<String> opUuid;
  final Value<int> localSeq;
  final Value<String> receiptNo;
  final Value<int> partnerId;
  final Value<String> customerName;
  final Value<String> customerCode;
  final Value<String> customerAddress;
  final Value<String> customerVat;
  final Value<String?> visitUuid;
  final Value<String> businessDate;
  final Value<DateTime> createdAt;
  final Value<int> modeId;
  final Value<String> modeType;
  final Value<String> modeName;
  final Value<double> amount;
  final Value<String> reference;
  final Value<String> checkNo;
  final Value<String> bank;
  final Value<String> checkDate;
  final Value<String?> photoPath;
  final Value<String> allocations;
  final Value<double> unallocated;
  final Value<double?> balanceAfter;
  final Value<double?> latitude;
  final Value<double?> longitude;
  final Value<String> status;
  final Value<String> flags;
  final Value<String?> lastError;
  final Value<int> rowid;
  const CollectionsCompanion({
    this.uuid = const Value.absent(),
    this.opUuid = const Value.absent(),
    this.localSeq = const Value.absent(),
    this.receiptNo = const Value.absent(),
    this.partnerId = const Value.absent(),
    this.customerName = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.customerAddress = const Value.absent(),
    this.customerVat = const Value.absent(),
    this.visitUuid = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.modeId = const Value.absent(),
    this.modeType = const Value.absent(),
    this.modeName = const Value.absent(),
    this.amount = const Value.absent(),
    this.reference = const Value.absent(),
    this.checkNo = const Value.absent(),
    this.bank = const Value.absent(),
    this.checkDate = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.allocations = const Value.absent(),
    this.unallocated = const Value.absent(),
    this.balanceAfter = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.status = const Value.absent(),
    this.flags = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CollectionsCompanion.insert({
    required String uuid,
    required String opUuid,
    required int localSeq,
    required String receiptNo,
    required int partnerId,
    this.customerName = const Value.absent(),
    this.customerCode = const Value.absent(),
    this.customerAddress = const Value.absent(),
    this.customerVat = const Value.absent(),
    this.visitUuid = const Value.absent(),
    required String businessDate,
    required DateTime createdAt,
    required int modeId,
    required String modeType,
    this.modeName = const Value.absent(),
    required double amount,
    this.reference = const Value.absent(),
    this.checkNo = const Value.absent(),
    this.bank = const Value.absent(),
    this.checkDate = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.allocations = const Value.absent(),
    this.unallocated = const Value.absent(),
    this.balanceAfter = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.status = const Value.absent(),
    this.flags = const Value.absent(),
    this.lastError = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       opUuid = Value(opUuid),
       localSeq = Value(localSeq),
       receiptNo = Value(receiptNo),
       partnerId = Value(partnerId),
       businessDate = Value(businessDate),
       createdAt = Value(createdAt),
       modeId = Value(modeId),
       modeType = Value(modeType),
       amount = Value(amount);
  static Insertable<CollectionRow> custom({
    Expression<String>? uuid,
    Expression<String>? opUuid,
    Expression<int>? localSeq,
    Expression<String>? receiptNo,
    Expression<int>? partnerId,
    Expression<String>? customerName,
    Expression<String>? customerCode,
    Expression<String>? customerAddress,
    Expression<String>? customerVat,
    Expression<String>? visitUuid,
    Expression<String>? businessDate,
    Expression<DateTime>? createdAt,
    Expression<int>? modeId,
    Expression<String>? modeType,
    Expression<String>? modeName,
    Expression<double>? amount,
    Expression<String>? reference,
    Expression<String>? checkNo,
    Expression<String>? bank,
    Expression<String>? checkDate,
    Expression<String>? photoPath,
    Expression<String>? allocations,
    Expression<double>? unallocated,
    Expression<double>? balanceAfter,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? status,
    Expression<String>? flags,
    Expression<String>? lastError,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (opUuid != null) 'op_uuid': opUuid,
      if (localSeq != null) 'local_seq': localSeq,
      if (receiptNo != null) 'receipt_no': receiptNo,
      if (partnerId != null) 'partner_id': partnerId,
      if (customerName != null) 'customer_name': customerName,
      if (customerCode != null) 'customer_code': customerCode,
      if (customerAddress != null) 'customer_address': customerAddress,
      if (customerVat != null) 'customer_vat': customerVat,
      if (visitUuid != null) 'visit_uuid': visitUuid,
      if (businessDate != null) 'business_date': businessDate,
      if (createdAt != null) 'created_at': createdAt,
      if (modeId != null) 'mode_id': modeId,
      if (modeType != null) 'mode_type': modeType,
      if (modeName != null) 'mode_name': modeName,
      if (amount != null) 'amount': amount,
      if (reference != null) 'reference': reference,
      if (checkNo != null) 'check_no': checkNo,
      if (bank != null) 'bank': bank,
      if (checkDate != null) 'check_date': checkDate,
      if (photoPath != null) 'photo_path': photoPath,
      if (allocations != null) 'allocations': allocations,
      if (unallocated != null) 'unallocated': unallocated,
      if (balanceAfter != null) 'balance_after': balanceAfter,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (status != null) 'status': status,
      if (flags != null) 'flags': flags,
      if (lastError != null) 'last_error': lastError,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CollectionsCompanion copyWith({
    Value<String>? uuid,
    Value<String>? opUuid,
    Value<int>? localSeq,
    Value<String>? receiptNo,
    Value<int>? partnerId,
    Value<String>? customerName,
    Value<String>? customerCode,
    Value<String>? customerAddress,
    Value<String>? customerVat,
    Value<String?>? visitUuid,
    Value<String>? businessDate,
    Value<DateTime>? createdAt,
    Value<int>? modeId,
    Value<String>? modeType,
    Value<String>? modeName,
    Value<double>? amount,
    Value<String>? reference,
    Value<String>? checkNo,
    Value<String>? bank,
    Value<String>? checkDate,
    Value<String?>? photoPath,
    Value<String>? allocations,
    Value<double>? unallocated,
    Value<double?>? balanceAfter,
    Value<double?>? latitude,
    Value<double?>? longitude,
    Value<String>? status,
    Value<String>? flags,
    Value<String?>? lastError,
    Value<int>? rowid,
  }) {
    return CollectionsCompanion(
      uuid: uuid ?? this.uuid,
      opUuid: opUuid ?? this.opUuid,
      localSeq: localSeq ?? this.localSeq,
      receiptNo: receiptNo ?? this.receiptNo,
      partnerId: partnerId ?? this.partnerId,
      customerName: customerName ?? this.customerName,
      customerCode: customerCode ?? this.customerCode,
      customerAddress: customerAddress ?? this.customerAddress,
      customerVat: customerVat ?? this.customerVat,
      visitUuid: visitUuid ?? this.visitUuid,
      businessDate: businessDate ?? this.businessDate,
      createdAt: createdAt ?? this.createdAt,
      modeId: modeId ?? this.modeId,
      modeType: modeType ?? this.modeType,
      modeName: modeName ?? this.modeName,
      amount: amount ?? this.amount,
      reference: reference ?? this.reference,
      checkNo: checkNo ?? this.checkNo,
      bank: bank ?? this.bank,
      checkDate: checkDate ?? this.checkDate,
      photoPath: photoPath ?? this.photoPath,
      allocations: allocations ?? this.allocations,
      unallocated: unallocated ?? this.unallocated,
      balanceAfter: balanceAfter ?? this.balanceAfter,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      status: status ?? this.status,
      flags: flags ?? this.flags,
      lastError: lastError ?? this.lastError,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (opUuid.present) {
      map['op_uuid'] = Variable<String>(opUuid.value);
    }
    if (localSeq.present) {
      map['local_seq'] = Variable<int>(localSeq.value);
    }
    if (receiptNo.present) {
      map['receipt_no'] = Variable<String>(receiptNo.value);
    }
    if (partnerId.present) {
      map['partner_id'] = Variable<int>(partnerId.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (customerCode.present) {
      map['customer_code'] = Variable<String>(customerCode.value);
    }
    if (customerAddress.present) {
      map['customer_address'] = Variable<String>(customerAddress.value);
    }
    if (customerVat.present) {
      map['customer_vat'] = Variable<String>(customerVat.value);
    }
    if (visitUuid.present) {
      map['visit_uuid'] = Variable<String>(visitUuid.value);
    }
    if (businessDate.present) {
      map['business_date'] = Variable<String>(businessDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (modeId.present) {
      map['mode_id'] = Variable<int>(modeId.value);
    }
    if (modeType.present) {
      map['mode_type'] = Variable<String>(modeType.value);
    }
    if (modeName.present) {
      map['mode_name'] = Variable<String>(modeName.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (checkNo.present) {
      map['check_no'] = Variable<String>(checkNo.value);
    }
    if (bank.present) {
      map['bank'] = Variable<String>(bank.value);
    }
    if (checkDate.present) {
      map['check_date'] = Variable<String>(checkDate.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (allocations.present) {
      map['allocations'] = Variable<String>(allocations.value);
    }
    if (unallocated.present) {
      map['unallocated'] = Variable<double>(unallocated.value);
    }
    if (balanceAfter.present) {
      map['balance_after'] = Variable<double>(balanceAfter.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (flags.present) {
      map['flags'] = Variable<String>(flags.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CollectionsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('opUuid: $opUuid, ')
          ..write('localSeq: $localSeq, ')
          ..write('receiptNo: $receiptNo, ')
          ..write('partnerId: $partnerId, ')
          ..write('customerName: $customerName, ')
          ..write('customerCode: $customerCode, ')
          ..write('customerAddress: $customerAddress, ')
          ..write('customerVat: $customerVat, ')
          ..write('visitUuid: $visitUuid, ')
          ..write('businessDate: $businessDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('modeId: $modeId, ')
          ..write('modeType: $modeType, ')
          ..write('modeName: $modeName, ')
          ..write('amount: $amount, ')
          ..write('reference: $reference, ')
          ..write('checkNo: $checkNo, ')
          ..write('bank: $bank, ')
          ..write('checkDate: $checkDate, ')
          ..write('photoPath: $photoPath, ')
          ..write('allocations: $allocations, ')
          ..write('unallocated: $unallocated, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('status: $status, ')
          ..write('flags: $flags, ')
          ..write('lastError: $lastError, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SettlementsTable extends Settlements
    with TableInfo<$SettlementsTable, SettlementRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettlementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opUuidMeta = const VerificationMeta('opUuid');
  @override
  late final GeneratedColumn<String> opUuid = GeneratedColumn<String>(
    'op_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _businessDateMeta = const VerificationMeta(
    'businessDate',
  );
  @override
  late final GeneratedColumn<String> businessDate = GeneratedColumn<String>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _countsMeta = const VerificationMeta('counts');
  @override
  late final GeneratedColumn<String> counts = GeneratedColumn<String>(
    'counts',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('[]'),
  );
  static const VerificationMeta _expectedCashMeta = const VerificationMeta(
    'expectedCash',
  );
  @override
  late final GeneratedColumn<double> expectedCash = GeneratedColumn<double>(
    'expected_cash',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _handoverAmountMeta = const VerificationMeta(
    'handoverAmount',
  );
  @override
  late final GeneratedColumn<double> handoverAmount = GeneratedColumn<double>(
    'handover_amount',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _denominationsMeta = const VerificationMeta(
    'denominations',
  );
  @override
  late final GeneratedColumn<String> denominations = GeneratedColumn<String>(
    'denominations',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  static const VerificationMeta _cashVarianceMeta = const VerificationMeta(
    'cashVariance',
  );
  @override
  late final GeneratedColumn<double> cashVariance = GeneratedColumn<double>(
    'cash_variance',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _stockVarianceValueMeta =
      const VerificationMeta('stockVarianceValue');
  @override
  late final GeneratedColumn<double> stockVarianceValue =
      GeneratedColumn<double>(
        'stock_variance_value',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _signaturePathMeta = const VerificationMeta(
    'signaturePath',
  );
  @override
  late final GeneratedColumn<String> signaturePath = GeneratedColumn<String>(
    'signature_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resultMeta = const VerificationMeta('result');
  @override
  late final GeneratedColumn<String> result = GeneratedColumn<String>(
    'result',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    uuid,
    opUuid,
    businessDate,
    createdAt,
    status,
    counts,
    expectedCash,
    handoverAmount,
    denominations,
    cashVariance,
    stockVarianceValue,
    note,
    signaturePath,
    result,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'settlements';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettlementRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('op_uuid')) {
      context.handle(
        _opUuidMeta,
        opUuid.isAcceptableOrUnknown(data['op_uuid']!, _opUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_opUuidMeta);
    }
    if (data.containsKey('business_date')) {
      context.handle(
        _businessDateMeta,
        businessDate.isAcceptableOrUnknown(
          data['business_date']!,
          _businessDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_businessDateMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('counts')) {
      context.handle(
        _countsMeta,
        counts.isAcceptableOrUnknown(data['counts']!, _countsMeta),
      );
    }
    if (data.containsKey('expected_cash')) {
      context.handle(
        _expectedCashMeta,
        expectedCash.isAcceptableOrUnknown(
          data['expected_cash']!,
          _expectedCashMeta,
        ),
      );
    }
    if (data.containsKey('handover_amount')) {
      context.handle(
        _handoverAmountMeta,
        handoverAmount.isAcceptableOrUnknown(
          data['handover_amount']!,
          _handoverAmountMeta,
        ),
      );
    }
    if (data.containsKey('denominations')) {
      context.handle(
        _denominationsMeta,
        denominations.isAcceptableOrUnknown(
          data['denominations']!,
          _denominationsMeta,
        ),
      );
    }
    if (data.containsKey('cash_variance')) {
      context.handle(
        _cashVarianceMeta,
        cashVariance.isAcceptableOrUnknown(
          data['cash_variance']!,
          _cashVarianceMeta,
        ),
      );
    }
    if (data.containsKey('stock_variance_value')) {
      context.handle(
        _stockVarianceValueMeta,
        stockVarianceValue.isAcceptableOrUnknown(
          data['stock_variance_value']!,
          _stockVarianceValueMeta,
        ),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('signature_path')) {
      context.handle(
        _signaturePathMeta,
        signaturePath.isAcceptableOrUnknown(
          data['signature_path']!,
          _signaturePathMeta,
        ),
      );
    }
    if (data.containsKey('result')) {
      context.handle(
        _resultMeta,
        result.isAcceptableOrUnknown(data['result']!, _resultMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {uuid};
  @override
  SettlementRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettlementRow(
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      opUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op_uuid'],
      )!,
      businessDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_date'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      counts: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}counts'],
      )!,
      expectedCash: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}expected_cash'],
      )!,
      handoverAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}handover_amount'],
      )!,
      denominations: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}denominations'],
      )!,
      cashVariance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cash_variance'],
      )!,
      stockVarianceValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}stock_variance_value'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      signaturePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signature_path'],
      ),
      result: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result'],
      )!,
    );
  }

  @override
  $SettlementsTable createAlias(String alias) {
    return $SettlementsTable(attachedDatabase, alias);
  }
}

class SettlementRow extends DataClass implements Insertable<SettlementRow> {
  final String uuid;
  final String opUuid;
  final String businessDate;
  final DateTime createdAt;

  /// `pending`, `synced`, `rejected`, `discarded`.
  final String status;
  final String counts;
  final double expectedCash;
  final double handoverAmount;
  final String denominations;
  final double cashVariance;
  final double stockVarianceValue;
  final String note;
  final String? signaturePath;
  final String result;
  const SettlementRow({
    required this.uuid,
    required this.opUuid,
    required this.businessDate,
    required this.createdAt,
    required this.status,
    required this.counts,
    required this.expectedCash,
    required this.handoverAmount,
    required this.denominations,
    required this.cashVariance,
    required this.stockVarianceValue,
    required this.note,
    this.signaturePath,
    required this.result,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['uuid'] = Variable<String>(uuid);
    map['op_uuid'] = Variable<String>(opUuid);
    map['business_date'] = Variable<String>(businessDate);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['status'] = Variable<String>(status);
    map['counts'] = Variable<String>(counts);
    map['expected_cash'] = Variable<double>(expectedCash);
    map['handover_amount'] = Variable<double>(handoverAmount);
    map['denominations'] = Variable<String>(denominations);
    map['cash_variance'] = Variable<double>(cashVariance);
    map['stock_variance_value'] = Variable<double>(stockVarianceValue);
    map['note'] = Variable<String>(note);
    if (!nullToAbsent || signaturePath != null) {
      map['signature_path'] = Variable<String>(signaturePath);
    }
    map['result'] = Variable<String>(result);
    return map;
  }

  SettlementsCompanion toCompanion(bool nullToAbsent) {
    return SettlementsCompanion(
      uuid: Value(uuid),
      opUuid: Value(opUuid),
      businessDate: Value(businessDate),
      createdAt: Value(createdAt),
      status: Value(status),
      counts: Value(counts),
      expectedCash: Value(expectedCash),
      handoverAmount: Value(handoverAmount),
      denominations: Value(denominations),
      cashVariance: Value(cashVariance),
      stockVarianceValue: Value(stockVarianceValue),
      note: Value(note),
      signaturePath: signaturePath == null && nullToAbsent
          ? const Value.absent()
          : Value(signaturePath),
      result: Value(result),
    );
  }

  factory SettlementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettlementRow(
      uuid: serializer.fromJson<String>(json['uuid']),
      opUuid: serializer.fromJson<String>(json['opUuid']),
      businessDate: serializer.fromJson<String>(json['businessDate']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      status: serializer.fromJson<String>(json['status']),
      counts: serializer.fromJson<String>(json['counts']),
      expectedCash: serializer.fromJson<double>(json['expectedCash']),
      handoverAmount: serializer.fromJson<double>(json['handoverAmount']),
      denominations: serializer.fromJson<String>(json['denominations']),
      cashVariance: serializer.fromJson<double>(json['cashVariance']),
      stockVarianceValue: serializer.fromJson<double>(
        json['stockVarianceValue'],
      ),
      note: serializer.fromJson<String>(json['note']),
      signaturePath: serializer.fromJson<String?>(json['signaturePath']),
      result: serializer.fromJson<String>(json['result']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'uuid': serializer.toJson<String>(uuid),
      'opUuid': serializer.toJson<String>(opUuid),
      'businessDate': serializer.toJson<String>(businessDate),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'status': serializer.toJson<String>(status),
      'counts': serializer.toJson<String>(counts),
      'expectedCash': serializer.toJson<double>(expectedCash),
      'handoverAmount': serializer.toJson<double>(handoverAmount),
      'denominations': serializer.toJson<String>(denominations),
      'cashVariance': serializer.toJson<double>(cashVariance),
      'stockVarianceValue': serializer.toJson<double>(stockVarianceValue),
      'note': serializer.toJson<String>(note),
      'signaturePath': serializer.toJson<String?>(signaturePath),
      'result': serializer.toJson<String>(result),
    };
  }

  SettlementRow copyWith({
    String? uuid,
    String? opUuid,
    String? businessDate,
    DateTime? createdAt,
    String? status,
    String? counts,
    double? expectedCash,
    double? handoverAmount,
    String? denominations,
    double? cashVariance,
    double? stockVarianceValue,
    String? note,
    Value<String?> signaturePath = const Value.absent(),
    String? result,
  }) => SettlementRow(
    uuid: uuid ?? this.uuid,
    opUuid: opUuid ?? this.opUuid,
    businessDate: businessDate ?? this.businessDate,
    createdAt: createdAt ?? this.createdAt,
    status: status ?? this.status,
    counts: counts ?? this.counts,
    expectedCash: expectedCash ?? this.expectedCash,
    handoverAmount: handoverAmount ?? this.handoverAmount,
    denominations: denominations ?? this.denominations,
    cashVariance: cashVariance ?? this.cashVariance,
    stockVarianceValue: stockVarianceValue ?? this.stockVarianceValue,
    note: note ?? this.note,
    signaturePath: signaturePath.present
        ? signaturePath.value
        : this.signaturePath,
    result: result ?? this.result,
  );
  SettlementRow copyWithCompanion(SettlementsCompanion data) {
    return SettlementRow(
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      opUuid: data.opUuid.present ? data.opUuid.value : this.opUuid,
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      status: data.status.present ? data.status.value : this.status,
      counts: data.counts.present ? data.counts.value : this.counts,
      expectedCash: data.expectedCash.present
          ? data.expectedCash.value
          : this.expectedCash,
      handoverAmount: data.handoverAmount.present
          ? data.handoverAmount.value
          : this.handoverAmount,
      denominations: data.denominations.present
          ? data.denominations.value
          : this.denominations,
      cashVariance: data.cashVariance.present
          ? data.cashVariance.value
          : this.cashVariance,
      stockVarianceValue: data.stockVarianceValue.present
          ? data.stockVarianceValue.value
          : this.stockVarianceValue,
      note: data.note.present ? data.note.value : this.note,
      signaturePath: data.signaturePath.present
          ? data.signaturePath.value
          : this.signaturePath,
      result: data.result.present ? data.result.value : this.result,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettlementRow(')
          ..write('uuid: $uuid, ')
          ..write('opUuid: $opUuid, ')
          ..write('businessDate: $businessDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('status: $status, ')
          ..write('counts: $counts, ')
          ..write('expectedCash: $expectedCash, ')
          ..write('handoverAmount: $handoverAmount, ')
          ..write('denominations: $denominations, ')
          ..write('cashVariance: $cashVariance, ')
          ..write('stockVarianceValue: $stockVarianceValue, ')
          ..write('note: $note, ')
          ..write('signaturePath: $signaturePath, ')
          ..write('result: $result')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    uuid,
    opUuid,
    businessDate,
    createdAt,
    status,
    counts,
    expectedCash,
    handoverAmount,
    denominations,
    cashVariance,
    stockVarianceValue,
    note,
    signaturePath,
    result,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SettlementRow &&
          other.uuid == this.uuid &&
          other.opUuid == this.opUuid &&
          other.businessDate == this.businessDate &&
          other.createdAt == this.createdAt &&
          other.status == this.status &&
          other.counts == this.counts &&
          other.expectedCash == this.expectedCash &&
          other.handoverAmount == this.handoverAmount &&
          other.denominations == this.denominations &&
          other.cashVariance == this.cashVariance &&
          other.stockVarianceValue == this.stockVarianceValue &&
          other.note == this.note &&
          other.signaturePath == this.signaturePath &&
          other.result == this.result);
}

class SettlementsCompanion extends UpdateCompanion<SettlementRow> {
  final Value<String> uuid;
  final Value<String> opUuid;
  final Value<String> businessDate;
  final Value<DateTime> createdAt;
  final Value<String> status;
  final Value<String> counts;
  final Value<double> expectedCash;
  final Value<double> handoverAmount;
  final Value<String> denominations;
  final Value<double> cashVariance;
  final Value<double> stockVarianceValue;
  final Value<String> note;
  final Value<String?> signaturePath;
  final Value<String> result;
  final Value<int> rowid;
  const SettlementsCompanion({
    this.uuid = const Value.absent(),
    this.opUuid = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.status = const Value.absent(),
    this.counts = const Value.absent(),
    this.expectedCash = const Value.absent(),
    this.handoverAmount = const Value.absent(),
    this.denominations = const Value.absent(),
    this.cashVariance = const Value.absent(),
    this.stockVarianceValue = const Value.absent(),
    this.note = const Value.absent(),
    this.signaturePath = const Value.absent(),
    this.result = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettlementsCompanion.insert({
    required String uuid,
    required String opUuid,
    required String businessDate,
    required DateTime createdAt,
    this.status = const Value.absent(),
    this.counts = const Value.absent(),
    this.expectedCash = const Value.absent(),
    this.handoverAmount = const Value.absent(),
    this.denominations = const Value.absent(),
    this.cashVariance = const Value.absent(),
    this.stockVarianceValue = const Value.absent(),
    this.note = const Value.absent(),
    this.signaturePath = const Value.absent(),
    this.result = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : uuid = Value(uuid),
       opUuid = Value(opUuid),
       businessDate = Value(businessDate),
       createdAt = Value(createdAt);
  static Insertable<SettlementRow> custom({
    Expression<String>? uuid,
    Expression<String>? opUuid,
    Expression<String>? businessDate,
    Expression<DateTime>? createdAt,
    Expression<String>? status,
    Expression<String>? counts,
    Expression<double>? expectedCash,
    Expression<double>? handoverAmount,
    Expression<String>? denominations,
    Expression<double>? cashVariance,
    Expression<double>? stockVarianceValue,
    Expression<String>? note,
    Expression<String>? signaturePath,
    Expression<String>? result,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (uuid != null) 'uuid': uuid,
      if (opUuid != null) 'op_uuid': opUuid,
      if (businessDate != null) 'business_date': businessDate,
      if (createdAt != null) 'created_at': createdAt,
      if (status != null) 'status': status,
      if (counts != null) 'counts': counts,
      if (expectedCash != null) 'expected_cash': expectedCash,
      if (handoverAmount != null) 'handover_amount': handoverAmount,
      if (denominations != null) 'denominations': denominations,
      if (cashVariance != null) 'cash_variance': cashVariance,
      if (stockVarianceValue != null)
        'stock_variance_value': stockVarianceValue,
      if (note != null) 'note': note,
      if (signaturePath != null) 'signature_path': signaturePath,
      if (result != null) 'result': result,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SettlementsCompanion copyWith({
    Value<String>? uuid,
    Value<String>? opUuid,
    Value<String>? businessDate,
    Value<DateTime>? createdAt,
    Value<String>? status,
    Value<String>? counts,
    Value<double>? expectedCash,
    Value<double>? handoverAmount,
    Value<String>? denominations,
    Value<double>? cashVariance,
    Value<double>? stockVarianceValue,
    Value<String>? note,
    Value<String?>? signaturePath,
    Value<String>? result,
    Value<int>? rowid,
  }) {
    return SettlementsCompanion(
      uuid: uuid ?? this.uuid,
      opUuid: opUuid ?? this.opUuid,
      businessDate: businessDate ?? this.businessDate,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      counts: counts ?? this.counts,
      expectedCash: expectedCash ?? this.expectedCash,
      handoverAmount: handoverAmount ?? this.handoverAmount,
      denominations: denominations ?? this.denominations,
      cashVariance: cashVariance ?? this.cashVariance,
      stockVarianceValue: stockVarianceValue ?? this.stockVarianceValue,
      note: note ?? this.note,
      signaturePath: signaturePath ?? this.signaturePath,
      result: result ?? this.result,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (opUuid.present) {
      map['op_uuid'] = Variable<String>(opUuid.value);
    }
    if (businessDate.present) {
      map['business_date'] = Variable<String>(businessDate.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (counts.present) {
      map['counts'] = Variable<String>(counts.value);
    }
    if (expectedCash.present) {
      map['expected_cash'] = Variable<double>(expectedCash.value);
    }
    if (handoverAmount.present) {
      map['handover_amount'] = Variable<double>(handoverAmount.value);
    }
    if (denominations.present) {
      map['denominations'] = Variable<String>(denominations.value);
    }
    if (cashVariance.present) {
      map['cash_variance'] = Variable<double>(cashVariance.value);
    }
    if (stockVarianceValue.present) {
      map['stock_variance_value'] = Variable<double>(stockVarianceValue.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (signaturePath.present) {
      map['signature_path'] = Variable<String>(signaturePath.value);
    }
    if (result.present) {
      map['result'] = Variable<String>(result.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SettlementsCompanion(')
          ..write('uuid: $uuid, ')
          ..write('opUuid: $opUuid, ')
          ..write('businessDate: $businessDate, ')
          ..write('createdAt: $createdAt, ')
          ..write('status: $status, ')
          ..write('counts: $counts, ')
          ..write('expectedCash: $expectedCash, ')
          ..write('handoverAmount: $handoverAmount, ')
          ..write('denominations: $denominations, ')
          ..write('cashVariance: $cashVariance, ')
          ..write('stockVarianceValue: $stockVarianceValue, ')
          ..write('note: $note, ')
          ..write('signaturePath: $signaturePath, ')
          ..write('result: $result, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StockCountsTable extends StockCounts
    with TableInfo<$StockCountsTable, StockCountRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StockCountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _businessDateMeta = const VerificationMeta(
    'businessDate',
  );
  @override
  late final GeneratedColumn<String> businessDate = GeneratedColumn<String>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countedMeta = const VerificationMeta(
    'counted',
  );
  @override
  late final GeneratedColumn<double> counted = GeneratedColumn<double>(
    'counted',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [businessDate, productId, counted];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stock_counts';
  @override
  VerificationContext validateIntegrity(
    Insertable<StockCountRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('business_date')) {
      context.handle(
        _businessDateMeta,
        businessDate.isAcceptableOrUnknown(
          data['business_date']!,
          _businessDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_businessDateMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('counted')) {
      context.handle(
        _countedMeta,
        counted.isAcceptableOrUnknown(data['counted']!, _countedMeta),
      );
    } else if (isInserting) {
      context.missing(_countedMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {businessDate, productId};
  @override
  StockCountRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StockCountRow(
      businessDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}business_date'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      counted: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}counted'],
      )!,
    );
  }

  @override
  $StockCountsTable createAlias(String alias) {
    return $StockCountsTable(attachedDatabase, alias);
  }
}

class StockCountRow extends DataClass implements Insertable<StockCountRow> {
  final String businessDate;
  final int productId;

  /// Counted quantity in BASE units.
  final double counted;
  const StockCountRow({
    required this.businessDate,
    required this.productId,
    required this.counted,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['business_date'] = Variable<String>(businessDate);
    map['product_id'] = Variable<int>(productId);
    map['counted'] = Variable<double>(counted);
    return map;
  }

  StockCountsCompanion toCompanion(bool nullToAbsent) {
    return StockCountsCompanion(
      businessDate: Value(businessDate),
      productId: Value(productId),
      counted: Value(counted),
    );
  }

  factory StockCountRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StockCountRow(
      businessDate: serializer.fromJson<String>(json['businessDate']),
      productId: serializer.fromJson<int>(json['productId']),
      counted: serializer.fromJson<double>(json['counted']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'businessDate': serializer.toJson<String>(businessDate),
      'productId': serializer.toJson<int>(productId),
      'counted': serializer.toJson<double>(counted),
    };
  }

  StockCountRow copyWith({
    String? businessDate,
    int? productId,
    double? counted,
  }) => StockCountRow(
    businessDate: businessDate ?? this.businessDate,
    productId: productId ?? this.productId,
    counted: counted ?? this.counted,
  );
  StockCountRow copyWithCompanion(StockCountsCompanion data) {
    return StockCountRow(
      businessDate: data.businessDate.present
          ? data.businessDate.value
          : this.businessDate,
      productId: data.productId.present ? data.productId.value : this.productId,
      counted: data.counted.present ? data.counted.value : this.counted,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StockCountRow(')
          ..write('businessDate: $businessDate, ')
          ..write('productId: $productId, ')
          ..write('counted: $counted')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(businessDate, productId, counted);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StockCountRow &&
          other.businessDate == this.businessDate &&
          other.productId == this.productId &&
          other.counted == this.counted);
}

class StockCountsCompanion extends UpdateCompanion<StockCountRow> {
  final Value<String> businessDate;
  final Value<int> productId;
  final Value<double> counted;
  final Value<int> rowid;
  const StockCountsCompanion({
    this.businessDate = const Value.absent(),
    this.productId = const Value.absent(),
    this.counted = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StockCountsCompanion.insert({
    required String businessDate,
    required int productId,
    required double counted,
    this.rowid = const Value.absent(),
  }) : businessDate = Value(businessDate),
       productId = Value(productId),
       counted = Value(counted);
  static Insertable<StockCountRow> custom({
    Expression<String>? businessDate,
    Expression<int>? productId,
    Expression<double>? counted,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (businessDate != null) 'business_date': businessDate,
      if (productId != null) 'product_id': productId,
      if (counted != null) 'counted': counted,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StockCountsCompanion copyWith({
    Value<String>? businessDate,
    Value<int>? productId,
    Value<double>? counted,
    Value<int>? rowid,
  }) {
    return StockCountsCompanion(
      businessDate: businessDate ?? this.businessDate,
      productId: productId ?? this.productId,
      counted: counted ?? this.counted,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (businessDate.present) {
      map['business_date'] = Variable<String>(businessDate.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (counted.present) {
      map['counted'] = Variable<double>(counted.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StockCountsCompanion(')
          ..write('businessDate: $businessDate, ')
          ..write('productId: $productId, ')
          ..write('counted: $counted, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PrintersTable extends Printers
    with TableInfo<$PrintersTable, PrinterRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PrintersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('classic'),
  );
  static const VerificationMeta _paperMmMeta = const VerificationMeta(
    'paperMm',
  );
  @override
  late final GeneratedColumn<int> paperMm = GeneratedColumn<int>(
    'paper_mm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(58),
  );
  static const VerificationMeta _isDefaultMeta = const VerificationMeta(
    'isDefault',
  );
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
    'is_default',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_default" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastConnectedAtMeta = const VerificationMeta(
    'lastConnectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastConnectedAt =
      GeneratedColumn<DateTime>(
        'last_connected_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    kind,
    paperMm,
    isDefault,
    lastConnectedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'printers';
  @override
  VerificationContext validateIntegrity(
    Insertable<PrinterRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('paper_mm')) {
      context.handle(
        _paperMmMeta,
        paperMm.isAcceptableOrUnknown(data['paper_mm']!, _paperMmMeta),
      );
    }
    if (data.containsKey('is_default')) {
      context.handle(
        _isDefaultMeta,
        isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta),
      );
    }
    if (data.containsKey('last_connected_at')) {
      context.handle(
        _lastConnectedAtMeta,
        lastConnectedAt.isAcceptableOrUnknown(
          data['last_connected_at']!,
          _lastConnectedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PrinterRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PrinterRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      paperMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paper_mm'],
      )!,
      isDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_default'],
      )!,
      lastConnectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_connected_at'],
      ),
    );
  }

  @override
  $PrintersTable createAlias(String alias) {
    return $PrintersTable(attachedDatabase, alias);
  }
}

class PrinterRow extends DataClass implements Insertable<PrinterRow> {
  final String id;
  final String name;

  /// `classic`, `ble`, `fake`.
  final String kind;
  final int paperMm;
  final bool isDefault;
  final DateTime? lastConnectedAt;
  const PrinterRow({
    required this.id,
    required this.name,
    required this.kind,
    required this.paperMm,
    required this.isDefault,
    this.lastConnectedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['kind'] = Variable<String>(kind);
    map['paper_mm'] = Variable<int>(paperMm);
    map['is_default'] = Variable<bool>(isDefault);
    if (!nullToAbsent || lastConnectedAt != null) {
      map['last_connected_at'] = Variable<DateTime>(lastConnectedAt);
    }
    return map;
  }

  PrintersCompanion toCompanion(bool nullToAbsent) {
    return PrintersCompanion(
      id: Value(id),
      name: Value(name),
      kind: Value(kind),
      paperMm: Value(paperMm),
      isDefault: Value(isDefault),
      lastConnectedAt: lastConnectedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastConnectedAt),
    );
  }

  factory PrinterRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PrinterRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      kind: serializer.fromJson<String>(json['kind']),
      paperMm: serializer.fromJson<int>(json['paperMm']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
      lastConnectedAt: serializer.fromJson<DateTime?>(json['lastConnectedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'kind': serializer.toJson<String>(kind),
      'paperMm': serializer.toJson<int>(paperMm),
      'isDefault': serializer.toJson<bool>(isDefault),
      'lastConnectedAt': serializer.toJson<DateTime?>(lastConnectedAt),
    };
  }

  PrinterRow copyWith({
    String? id,
    String? name,
    String? kind,
    int? paperMm,
    bool? isDefault,
    Value<DateTime?> lastConnectedAt = const Value.absent(),
  }) => PrinterRow(
    id: id ?? this.id,
    name: name ?? this.name,
    kind: kind ?? this.kind,
    paperMm: paperMm ?? this.paperMm,
    isDefault: isDefault ?? this.isDefault,
    lastConnectedAt: lastConnectedAt.present
        ? lastConnectedAt.value
        : this.lastConnectedAt,
  );
  PrinterRow copyWithCompanion(PrintersCompanion data) {
    return PrinterRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      kind: data.kind.present ? data.kind.value : this.kind,
      paperMm: data.paperMm.present ? data.paperMm.value : this.paperMm,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
      lastConnectedAt: data.lastConnectedAt.present
          ? data.lastConnectedAt.value
          : this.lastConnectedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PrinterRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('paperMm: $paperMm, ')
          ..write('isDefault: $isDefault, ')
          ..write('lastConnectedAt: $lastConnectedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, kind, paperMm, isDefault, lastConnectedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PrinterRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.kind == this.kind &&
          other.paperMm == this.paperMm &&
          other.isDefault == this.isDefault &&
          other.lastConnectedAt == this.lastConnectedAt);
}

class PrintersCompanion extends UpdateCompanion<PrinterRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> kind;
  final Value<int> paperMm;
  final Value<bool> isDefault;
  final Value<DateTime?> lastConnectedAt;
  final Value<int> rowid;
  const PrintersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.paperMm = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.lastConnectedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PrintersCompanion.insert({
    required String id,
    this.name = const Value.absent(),
    this.kind = const Value.absent(),
    this.paperMm = const Value.absent(),
    this.isDefault = const Value.absent(),
    this.lastConnectedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id);
  static Insertable<PrinterRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? kind,
    Expression<int>? paperMm,
    Expression<bool>? isDefault,
    Expression<DateTime>? lastConnectedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (kind != null) 'kind': kind,
      if (paperMm != null) 'paper_mm': paperMm,
      if (isDefault != null) 'is_default': isDefault,
      if (lastConnectedAt != null) 'last_connected_at': lastConnectedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PrintersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? kind,
    Value<int>? paperMm,
    Value<bool>? isDefault,
    Value<DateTime?>? lastConnectedAt,
    Value<int>? rowid,
  }) {
    return PrintersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      kind: kind ?? this.kind,
      paperMm: paperMm ?? this.paperMm,
      isDefault: isDefault ?? this.isDefault,
      lastConnectedAt: lastConnectedAt ?? this.lastConnectedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (paperMm.present) {
      map['paper_mm'] = Variable<int>(paperMm.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    if (lastConnectedAt.present) {
      map['last_connected_at'] = Variable<DateTime>(lastConnectedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PrintersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('kind: $kind, ')
          ..write('paperMm: $paperMm, ')
          ..write('isDefault: $isDefault, ')
          ..write('lastConnectedAt: $lastConnectedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrackingPointsTable extends TrackingPoints
    with TableInfo<$TrackingPointsTable, TrackingPointRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrackingPointsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _latMeta = const VerificationMeta('lat');
  @override
  late final GeneratedColumn<double> lat = GeneratedColumn<double>(
    'lat',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lngMeta = const VerificationMeta('lng');
  @override
  late final GeneratedColumn<double> lng = GeneratedColumn<double>(
    'lng',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accuracyMeta = const VerificationMeta(
    'accuracy',
  );
  @override
  late final GeneratedColumn<double> accuracy = GeneratedColumn<double>(
    'accuracy',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _speedMeta = const VerificationMeta('speed');
  @override
  late final GeneratedColumn<double> speed = GeneratedColumn<double>(
    'speed',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _headingMeta = const VerificationMeta(
    'heading',
  );
  @override
  late final GeneratedColumn<double> heading = GeneratedColumn<double>(
    'heading',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _altitudeMeta = const VerificationMeta(
    'altitude',
  );
  @override
  late final GeneratedColumn<double> altitude = GeneratedColumn<double>(
    'altitude',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batteryMeta = const VerificationMeta(
    'battery',
  );
  @override
  late final GeneratedColumn<int> battery = GeneratedColumn<int>(
    'battery',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _chargingMeta = const VerificationMeta(
    'charging',
  );
  @override
  late final GeneratedColumn<bool> charging = GeneratedColumn<bool>(
    'charging',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("charging" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _networkMeta = const VerificationMeta(
    'network',
  );
  @override
  late final GeneratedColumn<String> network = GeneratedColumn<String>(
    'network',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('unknown'),
  );
  static const VerificationMeta _movingMeta = const VerificationMeta('moving');
  @override
  late final GeneratedColumn<bool> moving = GeneratedColumn<bool>(
    'moving',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("moving" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    seq,
    uuid,
    lat,
    lng,
    accuracy,
    speed,
    heading,
    altitude,
    battery,
    charging,
    network,
    moving,
    recordedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tracking_points';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrackingPointRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('lat')) {
      context.handle(
        _latMeta,
        lat.isAcceptableOrUnknown(data['lat']!, _latMeta),
      );
    } else if (isInserting) {
      context.missing(_latMeta);
    }
    if (data.containsKey('lng')) {
      context.handle(
        _lngMeta,
        lng.isAcceptableOrUnknown(data['lng']!, _lngMeta),
      );
    } else if (isInserting) {
      context.missing(_lngMeta);
    }
    if (data.containsKey('accuracy')) {
      context.handle(
        _accuracyMeta,
        accuracy.isAcceptableOrUnknown(data['accuracy']!, _accuracyMeta),
      );
    }
    if (data.containsKey('speed')) {
      context.handle(
        _speedMeta,
        speed.isAcceptableOrUnknown(data['speed']!, _speedMeta),
      );
    }
    if (data.containsKey('heading')) {
      context.handle(
        _headingMeta,
        heading.isAcceptableOrUnknown(data['heading']!, _headingMeta),
      );
    }
    if (data.containsKey('altitude')) {
      context.handle(
        _altitudeMeta,
        altitude.isAcceptableOrUnknown(data['altitude']!, _altitudeMeta),
      );
    }
    if (data.containsKey('battery')) {
      context.handle(
        _batteryMeta,
        battery.isAcceptableOrUnknown(data['battery']!, _batteryMeta),
      );
    }
    if (data.containsKey('charging')) {
      context.handle(
        _chargingMeta,
        charging.isAcceptableOrUnknown(data['charging']!, _chargingMeta),
      );
    }
    if (data.containsKey('network')) {
      context.handle(
        _networkMeta,
        network.isAcceptableOrUnknown(data['network']!, _networkMeta),
      );
    }
    if (data.containsKey('moving')) {
      context.handle(
        _movingMeta,
        moving.isAcceptableOrUnknown(data['moving']!, _movingMeta),
      );
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {seq};
  @override
  TrackingPointRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrackingPointRow(
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      lat: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lat'],
      )!,
      lng: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}lng'],
      )!,
      accuracy: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}accuracy'],
      ),
      speed: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}speed'],
      ),
      heading: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}heading'],
      ),
      altitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}altitude'],
      ),
      battery: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}battery'],
      ),
      charging: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}charging'],
      )!,
      network: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}network'],
      )!,
      moving: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}moving'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
    );
  }

  @override
  $TrackingPointsTable createAlias(String alias) {
    return $TrackingPointsTable(attachedDatabase, alias);
  }
}

class TrackingPointRow extends DataClass
    implements Insertable<TrackingPointRow> {
  final int seq;
  final String uuid;
  final double lat;
  final double lng;
  final double? accuracy;
  final double? speed;
  final double? heading;
  final double? altitude;
  final int? battery;
  final bool charging;
  final String network;
  final bool moving;
  final DateTime recordedAt;
  const TrackingPointRow({
    required this.seq,
    required this.uuid,
    required this.lat,
    required this.lng,
    this.accuracy,
    this.speed,
    this.heading,
    this.altitude,
    this.battery,
    required this.charging,
    required this.network,
    required this.moving,
    required this.recordedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['seq'] = Variable<int>(seq);
    map['uuid'] = Variable<String>(uuid);
    map['lat'] = Variable<double>(lat);
    map['lng'] = Variable<double>(lng);
    if (!nullToAbsent || accuracy != null) {
      map['accuracy'] = Variable<double>(accuracy);
    }
    if (!nullToAbsent || speed != null) {
      map['speed'] = Variable<double>(speed);
    }
    if (!nullToAbsent || heading != null) {
      map['heading'] = Variable<double>(heading);
    }
    if (!nullToAbsent || altitude != null) {
      map['altitude'] = Variable<double>(altitude);
    }
    if (!nullToAbsent || battery != null) {
      map['battery'] = Variable<int>(battery);
    }
    map['charging'] = Variable<bool>(charging);
    map['network'] = Variable<String>(network);
    map['moving'] = Variable<bool>(moving);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  TrackingPointsCompanion toCompanion(bool nullToAbsent) {
    return TrackingPointsCompanion(
      seq: Value(seq),
      uuid: Value(uuid),
      lat: Value(lat),
      lng: Value(lng),
      accuracy: accuracy == null && nullToAbsent
          ? const Value.absent()
          : Value(accuracy),
      speed: speed == null && nullToAbsent
          ? const Value.absent()
          : Value(speed),
      heading: heading == null && nullToAbsent
          ? const Value.absent()
          : Value(heading),
      altitude: altitude == null && nullToAbsent
          ? const Value.absent()
          : Value(altitude),
      battery: battery == null && nullToAbsent
          ? const Value.absent()
          : Value(battery),
      charging: Value(charging),
      network: Value(network),
      moving: Value(moving),
      recordedAt: Value(recordedAt),
    );
  }

  factory TrackingPointRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrackingPointRow(
      seq: serializer.fromJson<int>(json['seq']),
      uuid: serializer.fromJson<String>(json['uuid']),
      lat: serializer.fromJson<double>(json['lat']),
      lng: serializer.fromJson<double>(json['lng']),
      accuracy: serializer.fromJson<double?>(json['accuracy']),
      speed: serializer.fromJson<double?>(json['speed']),
      heading: serializer.fromJson<double?>(json['heading']),
      altitude: serializer.fromJson<double?>(json['altitude']),
      battery: serializer.fromJson<int?>(json['battery']),
      charging: serializer.fromJson<bool>(json['charging']),
      network: serializer.fromJson<String>(json['network']),
      moving: serializer.fromJson<bool>(json['moving']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'seq': serializer.toJson<int>(seq),
      'uuid': serializer.toJson<String>(uuid),
      'lat': serializer.toJson<double>(lat),
      'lng': serializer.toJson<double>(lng),
      'accuracy': serializer.toJson<double?>(accuracy),
      'speed': serializer.toJson<double?>(speed),
      'heading': serializer.toJson<double?>(heading),
      'altitude': serializer.toJson<double?>(altitude),
      'battery': serializer.toJson<int?>(battery),
      'charging': serializer.toJson<bool>(charging),
      'network': serializer.toJson<String>(network),
      'moving': serializer.toJson<bool>(moving),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  TrackingPointRow copyWith({
    int? seq,
    String? uuid,
    double? lat,
    double? lng,
    Value<double?> accuracy = const Value.absent(),
    Value<double?> speed = const Value.absent(),
    Value<double?> heading = const Value.absent(),
    Value<double?> altitude = const Value.absent(),
    Value<int?> battery = const Value.absent(),
    bool? charging,
    String? network,
    bool? moving,
    DateTime? recordedAt,
  }) => TrackingPointRow(
    seq: seq ?? this.seq,
    uuid: uuid ?? this.uuid,
    lat: lat ?? this.lat,
    lng: lng ?? this.lng,
    accuracy: accuracy.present ? accuracy.value : this.accuracy,
    speed: speed.present ? speed.value : this.speed,
    heading: heading.present ? heading.value : this.heading,
    altitude: altitude.present ? altitude.value : this.altitude,
    battery: battery.present ? battery.value : this.battery,
    charging: charging ?? this.charging,
    network: network ?? this.network,
    moving: moving ?? this.moving,
    recordedAt: recordedAt ?? this.recordedAt,
  );
  TrackingPointRow copyWithCompanion(TrackingPointsCompanion data) {
    return TrackingPointRow(
      seq: data.seq.present ? data.seq.value : this.seq,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      lat: data.lat.present ? data.lat.value : this.lat,
      lng: data.lng.present ? data.lng.value : this.lng,
      accuracy: data.accuracy.present ? data.accuracy.value : this.accuracy,
      speed: data.speed.present ? data.speed.value : this.speed,
      heading: data.heading.present ? data.heading.value : this.heading,
      altitude: data.altitude.present ? data.altitude.value : this.altitude,
      battery: data.battery.present ? data.battery.value : this.battery,
      charging: data.charging.present ? data.charging.value : this.charging,
      network: data.network.present ? data.network.value : this.network,
      moving: data.moving.present ? data.moving.value : this.moving,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrackingPointRow(')
          ..write('seq: $seq, ')
          ..write('uuid: $uuid, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('accuracy: $accuracy, ')
          ..write('speed: $speed, ')
          ..write('heading: $heading, ')
          ..write('altitude: $altitude, ')
          ..write('battery: $battery, ')
          ..write('charging: $charging, ')
          ..write('network: $network, ')
          ..write('moving: $moving, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    seq,
    uuid,
    lat,
    lng,
    accuracy,
    speed,
    heading,
    altitude,
    battery,
    charging,
    network,
    moving,
    recordedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrackingPointRow &&
          other.seq == this.seq &&
          other.uuid == this.uuid &&
          other.lat == this.lat &&
          other.lng == this.lng &&
          other.accuracy == this.accuracy &&
          other.speed == this.speed &&
          other.heading == this.heading &&
          other.altitude == this.altitude &&
          other.battery == this.battery &&
          other.charging == this.charging &&
          other.network == this.network &&
          other.moving == this.moving &&
          other.recordedAt == this.recordedAt);
}

class TrackingPointsCompanion extends UpdateCompanion<TrackingPointRow> {
  final Value<int> seq;
  final Value<String> uuid;
  final Value<double> lat;
  final Value<double> lng;
  final Value<double?> accuracy;
  final Value<double?> speed;
  final Value<double?> heading;
  final Value<double?> altitude;
  final Value<int?> battery;
  final Value<bool> charging;
  final Value<String> network;
  final Value<bool> moving;
  final Value<DateTime> recordedAt;
  const TrackingPointsCompanion({
    this.seq = const Value.absent(),
    this.uuid = const Value.absent(),
    this.lat = const Value.absent(),
    this.lng = const Value.absent(),
    this.accuracy = const Value.absent(),
    this.speed = const Value.absent(),
    this.heading = const Value.absent(),
    this.altitude = const Value.absent(),
    this.battery = const Value.absent(),
    this.charging = const Value.absent(),
    this.network = const Value.absent(),
    this.moving = const Value.absent(),
    this.recordedAt = const Value.absent(),
  });
  TrackingPointsCompanion.insert({
    this.seq = const Value.absent(),
    required String uuid,
    required double lat,
    required double lng,
    this.accuracy = const Value.absent(),
    this.speed = const Value.absent(),
    this.heading = const Value.absent(),
    this.altitude = const Value.absent(),
    this.battery = const Value.absent(),
    this.charging = const Value.absent(),
    this.network = const Value.absent(),
    this.moving = const Value.absent(),
    required DateTime recordedAt,
  }) : uuid = Value(uuid),
       lat = Value(lat),
       lng = Value(lng),
       recordedAt = Value(recordedAt);
  static Insertable<TrackingPointRow> custom({
    Expression<int>? seq,
    Expression<String>? uuid,
    Expression<double>? lat,
    Expression<double>? lng,
    Expression<double>? accuracy,
    Expression<double>? speed,
    Expression<double>? heading,
    Expression<double>? altitude,
    Expression<int>? battery,
    Expression<bool>? charging,
    Expression<String>? network,
    Expression<bool>? moving,
    Expression<DateTime>? recordedAt,
  }) {
    return RawValuesInsertable({
      if (seq != null) 'seq': seq,
      if (uuid != null) 'uuid': uuid,
      if (lat != null) 'lat': lat,
      if (lng != null) 'lng': lng,
      if (accuracy != null) 'accuracy': accuracy,
      if (speed != null) 'speed': speed,
      if (heading != null) 'heading': heading,
      if (altitude != null) 'altitude': altitude,
      if (battery != null) 'battery': battery,
      if (charging != null) 'charging': charging,
      if (network != null) 'network': network,
      if (moving != null) 'moving': moving,
      if (recordedAt != null) 'recorded_at': recordedAt,
    });
  }

  TrackingPointsCompanion copyWith({
    Value<int>? seq,
    Value<String>? uuid,
    Value<double>? lat,
    Value<double>? lng,
    Value<double?>? accuracy,
    Value<double?>? speed,
    Value<double?>? heading,
    Value<double?>? altitude,
    Value<int?>? battery,
    Value<bool>? charging,
    Value<String>? network,
    Value<bool>? moving,
    Value<DateTime>? recordedAt,
  }) {
    return TrackingPointsCompanion(
      seq: seq ?? this.seq,
      uuid: uuid ?? this.uuid,
      lat: lat ?? this.lat,
      lng: lng ?? this.lng,
      accuracy: accuracy ?? this.accuracy,
      speed: speed ?? this.speed,
      heading: heading ?? this.heading,
      altitude: altitude ?? this.altitude,
      battery: battery ?? this.battery,
      charging: charging ?? this.charging,
      network: network ?? this.network,
      moving: moving ?? this.moving,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (lat.present) {
      map['lat'] = Variable<double>(lat.value);
    }
    if (lng.present) {
      map['lng'] = Variable<double>(lng.value);
    }
    if (accuracy.present) {
      map['accuracy'] = Variable<double>(accuracy.value);
    }
    if (speed.present) {
      map['speed'] = Variable<double>(speed.value);
    }
    if (heading.present) {
      map['heading'] = Variable<double>(heading.value);
    }
    if (altitude.present) {
      map['altitude'] = Variable<double>(altitude.value);
    }
    if (battery.present) {
      map['battery'] = Variable<int>(battery.value);
    }
    if (charging.present) {
      map['charging'] = Variable<bool>(charging.value);
    }
    if (network.present) {
      map['network'] = Variable<String>(network.value);
    }
    if (moving.present) {
      map['moving'] = Variable<bool>(moving.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrackingPointsCompanion(')
          ..write('seq: $seq, ')
          ..write('uuid: $uuid, ')
          ..write('lat: $lat, ')
          ..write('lng: $lng, ')
          ..write('accuracy: $accuracy, ')
          ..write('speed: $speed, ')
          ..write('heading: $heading, ')
          ..write('altitude: $altitude, ')
          ..write('battery: $battery, ')
          ..write('charging: $charging, ')
          ..write('network: $network, ')
          ..write('moving: $moving, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }
}

class $OutboxOpsTable extends OutboxOps
    with TableInfo<$OutboxOpsTable, OutboxRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxOpsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localSeqMeta = const VerificationMeta(
    'localSeq',
  );
  @override
  late final GeneratedColumn<int> localSeq = GeneratedColumn<int>(
    'local_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _partnerIdMeta = const VerificationMeta(
    'partnerId',
  );
  @override
  late final GeneratedColumn<int> partnerId = GeneratedColumn<int>(
    'partner_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _refUuidMeta = const VerificationMeta(
    'refUuid',
  );
  @override
  late final GeneratedColumn<String> refUuid = GeneratedColumn<String>(
    'ref_uuid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deviceTimeMeta = const VerificationMeta(
    'deviceTime',
  );
  @override
  late final GeneratedColumn<DateTime> deviceTime = GeneratedColumn<DateTime>(
    'device_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastCodeMeta = const VerificationMeta(
    'lastCode',
  );
  @override
  late final GeneratedColumn<String> lastCode = GeneratedColumn<String>(
    'last_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nextAttemptAtMeta = const VerificationMeta(
    'nextAttemptAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextAttemptAt =
      GeneratedColumn<DateTime>(
        'next_attempt_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    localSeq,
    uuid,
    type,
    partnerId,
    refUuid,
    payload,
    deviceTime,
    status,
    attempts,
    lastError,
    lastCode,
    createdAt,
    nextAttemptAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox_ops';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_seq')) {
      context.handle(
        _localSeqMeta,
        localSeq.isAcceptableOrUnknown(data['local_seq']!, _localSeqMeta),
      );
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('partner_id')) {
      context.handle(
        _partnerIdMeta,
        partnerId.isAcceptableOrUnknown(data['partner_id']!, _partnerIdMeta),
      );
    }
    if (data.containsKey('ref_uuid')) {
      context.handle(
        _refUuidMeta,
        refUuid.isAcceptableOrUnknown(data['ref_uuid']!, _refUuidMeta),
      );
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('device_time')) {
      context.handle(
        _deviceTimeMeta,
        deviceTime.isAcceptableOrUnknown(data['device_time']!, _deviceTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceTimeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('last_code')) {
      context.handle(
        _lastCodeMeta,
        lastCode.isAcceptableOrUnknown(data['last_code']!, _lastCodeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
        _nextAttemptAtMeta,
        nextAttemptAt.isAcceptableOrUnknown(
          data['next_attempt_at']!,
          _nextAttemptAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localSeq};
  @override
  OutboxRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxRow(
      localSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}local_seq'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      partnerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}partner_id'],
      ),
      refUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_uuid'],
      ),
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      deviceTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}device_time'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      lastCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_code'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      nextAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_attempt_at'],
      ),
    );
  }

  @override
  $OutboxOpsTable createAlias(String alias) {
    return $OutboxOpsTable(attachedDatabase, alias);
  }
}

class OutboxRow extends DataClass implements Insertable<OutboxRow> {
  final int localSeq;
  final String uuid;
  final String type;

  /// The customer the operation is about (negative for a customer created offline), for grouping and remapping.
  final int? partnerId;

  /// The local document (sale, return, ...) this operation carries; used to update it when the result arrives.
  final String? refUuid;
  final String payload;
  final DateTime deviceTime;

  /// `pending`, `sending`, `applied`, `rejected`, `conflict`.
  final String status;
  final int attempts;
  final String? lastError;
  final String? lastCode;
  final DateTime createdAt;
  final DateTime? nextAttemptAt;
  const OutboxRow({
    required this.localSeq,
    required this.uuid,
    required this.type,
    this.partnerId,
    this.refUuid,
    required this.payload,
    required this.deviceTime,
    required this.status,
    required this.attempts,
    this.lastError,
    this.lastCode,
    required this.createdAt,
    this.nextAttemptAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_seq'] = Variable<int>(localSeq);
    map['uuid'] = Variable<String>(uuid);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || partnerId != null) {
      map['partner_id'] = Variable<int>(partnerId);
    }
    if (!nullToAbsent || refUuid != null) {
      map['ref_uuid'] = Variable<String>(refUuid);
    }
    map['payload'] = Variable<String>(payload);
    map['device_time'] = Variable<DateTime>(deviceTime);
    map['status'] = Variable<String>(status);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    if (!nullToAbsent || lastCode != null) {
      map['last_code'] = Variable<String>(lastCode);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || nextAttemptAt != null) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt);
    }
    return map;
  }

  OutboxOpsCompanion toCompanion(bool nullToAbsent) {
    return OutboxOpsCompanion(
      localSeq: Value(localSeq),
      uuid: Value(uuid),
      type: Value(type),
      partnerId: partnerId == null && nullToAbsent
          ? const Value.absent()
          : Value(partnerId),
      refUuid: refUuid == null && nullToAbsent
          ? const Value.absent()
          : Value(refUuid),
      payload: Value(payload),
      deviceTime: Value(deviceTime),
      status: Value(status),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      lastCode: lastCode == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCode),
      createdAt: Value(createdAt),
      nextAttemptAt: nextAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAt),
    );
  }

  factory OutboxRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxRow(
      localSeq: serializer.fromJson<int>(json['localSeq']),
      uuid: serializer.fromJson<String>(json['uuid']),
      type: serializer.fromJson<String>(json['type']),
      partnerId: serializer.fromJson<int?>(json['partnerId']),
      refUuid: serializer.fromJson<String?>(json['refUuid']),
      payload: serializer.fromJson<String>(json['payload']),
      deviceTime: serializer.fromJson<DateTime>(json['deviceTime']),
      status: serializer.fromJson<String>(json['status']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      lastCode: serializer.fromJson<String?>(json['lastCode']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      nextAttemptAt: serializer.fromJson<DateTime?>(json['nextAttemptAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localSeq': serializer.toJson<int>(localSeq),
      'uuid': serializer.toJson<String>(uuid),
      'type': serializer.toJson<String>(type),
      'partnerId': serializer.toJson<int?>(partnerId),
      'refUuid': serializer.toJson<String?>(refUuid),
      'payload': serializer.toJson<String>(payload),
      'deviceTime': serializer.toJson<DateTime>(deviceTime),
      'status': serializer.toJson<String>(status),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
      'lastCode': serializer.toJson<String?>(lastCode),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'nextAttemptAt': serializer.toJson<DateTime?>(nextAttemptAt),
    };
  }

  OutboxRow copyWith({
    int? localSeq,
    String? uuid,
    String? type,
    Value<int?> partnerId = const Value.absent(),
    Value<String?> refUuid = const Value.absent(),
    String? payload,
    DateTime? deviceTime,
    String? status,
    int? attempts,
    Value<String?> lastError = const Value.absent(),
    Value<String?> lastCode = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> nextAttemptAt = const Value.absent(),
  }) => OutboxRow(
    localSeq: localSeq ?? this.localSeq,
    uuid: uuid ?? this.uuid,
    type: type ?? this.type,
    partnerId: partnerId.present ? partnerId.value : this.partnerId,
    refUuid: refUuid.present ? refUuid.value : this.refUuid,
    payload: payload ?? this.payload,
    deviceTime: deviceTime ?? this.deviceTime,
    status: status ?? this.status,
    attempts: attempts ?? this.attempts,
    lastError: lastError.present ? lastError.value : this.lastError,
    lastCode: lastCode.present ? lastCode.value : this.lastCode,
    createdAt: createdAt ?? this.createdAt,
    nextAttemptAt: nextAttemptAt.present
        ? nextAttemptAt.value
        : this.nextAttemptAt,
  );
  OutboxRow copyWithCompanion(OutboxOpsCompanion data) {
    return OutboxRow(
      localSeq: data.localSeq.present ? data.localSeq.value : this.localSeq,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      type: data.type.present ? data.type.value : this.type,
      partnerId: data.partnerId.present ? data.partnerId.value : this.partnerId,
      refUuid: data.refUuid.present ? data.refUuid.value : this.refUuid,
      payload: data.payload.present ? data.payload.value : this.payload,
      deviceTime: data.deviceTime.present
          ? data.deviceTime.value
          : this.deviceTime,
      status: data.status.present ? data.status.value : this.status,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      lastCode: data.lastCode.present ? data.lastCode.value : this.lastCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxRow(')
          ..write('localSeq: $localSeq, ')
          ..write('uuid: $uuid, ')
          ..write('type: $type, ')
          ..write('partnerId: $partnerId, ')
          ..write('refUuid: $refUuid, ')
          ..write('payload: $payload, ')
          ..write('deviceTime: $deviceTime, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('lastCode: $lastCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('nextAttemptAt: $nextAttemptAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    localSeq,
    uuid,
    type,
    partnerId,
    refUuid,
    payload,
    deviceTime,
    status,
    attempts,
    lastError,
    lastCode,
    createdAt,
    nextAttemptAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxRow &&
          other.localSeq == this.localSeq &&
          other.uuid == this.uuid &&
          other.type == this.type &&
          other.partnerId == this.partnerId &&
          other.refUuid == this.refUuid &&
          other.payload == this.payload &&
          other.deviceTime == this.deviceTime &&
          other.status == this.status &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError &&
          other.lastCode == this.lastCode &&
          other.createdAt == this.createdAt &&
          other.nextAttemptAt == this.nextAttemptAt);
}

class OutboxOpsCompanion extends UpdateCompanion<OutboxRow> {
  final Value<int> localSeq;
  final Value<String> uuid;
  final Value<String> type;
  final Value<int?> partnerId;
  final Value<String?> refUuid;
  final Value<String> payload;
  final Value<DateTime> deviceTime;
  final Value<String> status;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<String?> lastCode;
  final Value<DateTime> createdAt;
  final Value<DateTime?> nextAttemptAt;
  const OutboxOpsCompanion({
    this.localSeq = const Value.absent(),
    this.uuid = const Value.absent(),
    this.type = const Value.absent(),
    this.partnerId = const Value.absent(),
    this.refUuid = const Value.absent(),
    this.payload = const Value.absent(),
    this.deviceTime = const Value.absent(),
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastCode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
  });
  OutboxOpsCompanion.insert({
    this.localSeq = const Value.absent(),
    required String uuid,
    required String type,
    this.partnerId = const Value.absent(),
    this.refUuid = const Value.absent(),
    required String payload,
    required DateTime deviceTime,
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.lastCode = const Value.absent(),
    required DateTime createdAt,
    this.nextAttemptAt = const Value.absent(),
  }) : uuid = Value(uuid),
       type = Value(type),
       payload = Value(payload),
       deviceTime = Value(deviceTime),
       createdAt = Value(createdAt);
  static Insertable<OutboxRow> custom({
    Expression<int>? localSeq,
    Expression<String>? uuid,
    Expression<String>? type,
    Expression<int>? partnerId,
    Expression<String>? refUuid,
    Expression<String>? payload,
    Expression<DateTime>? deviceTime,
    Expression<String>? status,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<String>? lastCode,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? nextAttemptAt,
  }) {
    return RawValuesInsertable({
      if (localSeq != null) 'local_seq': localSeq,
      if (uuid != null) 'uuid': uuid,
      if (type != null) 'type': type,
      if (partnerId != null) 'partner_id': partnerId,
      if (refUuid != null) 'ref_uuid': refUuid,
      if (payload != null) 'payload': payload,
      if (deviceTime != null) 'device_time': deviceTime,
      if (status != null) 'status': status,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (lastCode != null) 'last_code': lastCode,
      if (createdAt != null) 'created_at': createdAt,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
    });
  }

  OutboxOpsCompanion copyWith({
    Value<int>? localSeq,
    Value<String>? uuid,
    Value<String>? type,
    Value<int?>? partnerId,
    Value<String?>? refUuid,
    Value<String>? payload,
    Value<DateTime>? deviceTime,
    Value<String>? status,
    Value<int>? attempts,
    Value<String?>? lastError,
    Value<String?>? lastCode,
    Value<DateTime>? createdAt,
    Value<DateTime?>? nextAttemptAt,
  }) {
    return OutboxOpsCompanion(
      localSeq: localSeq ?? this.localSeq,
      uuid: uuid ?? this.uuid,
      type: type ?? this.type,
      partnerId: partnerId ?? this.partnerId,
      refUuid: refUuid ?? this.refUuid,
      payload: payload ?? this.payload,
      deviceTime: deviceTime ?? this.deviceTime,
      status: status ?? this.status,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      lastCode: lastCode ?? this.lastCode,
      createdAt: createdAt ?? this.createdAt,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localSeq.present) {
      map['local_seq'] = Variable<int>(localSeq.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (partnerId.present) {
      map['partner_id'] = Variable<int>(partnerId.value);
    }
    if (refUuid.present) {
      map['ref_uuid'] = Variable<String>(refUuid.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (deviceTime.present) {
      map['device_time'] = Variable<DateTime>(deviceTime.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (lastCode.present) {
      map['last_code'] = Variable<String>(lastCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<DateTime>(nextAttemptAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxOpsCompanion(')
          ..write('localSeq: $localSeq, ')
          ..write('uuid: $uuid, ')
          ..write('type: $type, ')
          ..write('partnerId: $partnerId, ')
          ..write('refUuid: $refUuid, ')
          ..write('payload: $payload, ')
          ..write('deviceTime: $deviceTime, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('lastCode: $lastCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('nextAttemptAt: $nextAttemptAt')
          ..write(')'))
        .toString();
  }
}

class $KeyValuesTable extends KeyValues
    with TableInfo<$KeyValuesTable, KeyValueRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KeyValuesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'key_values';
  @override
  VerificationContext validateIntegrity(
    Insertable<KeyValueRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  KeyValueRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KeyValueRow(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $KeyValuesTable createAlias(String alias) {
    return $KeyValuesTable(attachedDatabase, alias);
  }
}

class KeyValueRow extends DataClass implements Insertable<KeyValueRow> {
  final String key;
  final String value;
  const KeyValueRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  KeyValuesCompanion toCompanion(bool nullToAbsent) {
    return KeyValuesCompanion(key: Value(key), value: Value(value));
  }

  factory KeyValueRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KeyValueRow(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  KeyValueRow copyWith({String? key, String? value}) =>
      KeyValueRow(key: key ?? this.key, value: value ?? this.value);
  KeyValueRow copyWithCompanion(KeyValuesCompanion data) {
    return KeyValueRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KeyValueRow(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KeyValueRow &&
          other.key == this.key &&
          other.value == this.value);
}

class KeyValuesCompanion extends UpdateCompanion<KeyValueRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const KeyValuesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KeyValuesCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<KeyValueRow> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KeyValuesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return KeyValuesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KeyValuesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PartnersTable partners = $PartnersTable(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $ProductBarcodesTable productBarcodes = $ProductBarcodesTable(
    this,
  );
  late final $TaxesTable taxes = $TaxesTable(this);
  late final $FiscalPositionsTable fiscalPositions = $FiscalPositionsTable(
    this,
  );
  late final $PricelistsTable pricelists = $PricelistsTable(this);
  late final $PricelistTiersTable pricelistTiers = $PricelistTiersTable(this);
  late final $PlanDaysTable planDays = $PlanDaysTable(this);
  late final $LoadsTable loads = $LoadsTable(this);
  late final $VanStockTable vanStock = $VanStockTable(this);
  late final $VisitsTable visits = $VisitsTable(this);
  late final $SalesTable sales = $SalesTable(this);
  late final $SaleLinesTable saleLines = $SaleLinesTable(this);
  late final $SalePaymentsTable salePayments = $SalePaymentsTable(this);
  late final $ReturnsTable returns = $ReturnsTable(this);
  late final $ReturnLinesTable returnLines = $ReturnLinesTable(this);
  late final $CollectionsTable collections = $CollectionsTable(this);
  late final $SettlementsTable settlements = $SettlementsTable(this);
  late final $StockCountsTable stockCounts = $StockCountsTable(this);
  late final $PrintersTable printers = $PrintersTable(this);
  late final $TrackingPointsTable trackingPoints = $TrackingPointsTable(this);
  late final $OutboxOpsTable outboxOps = $OutboxOpsTable(this);
  late final $KeyValuesTable keyValues = $KeyValuesTable(this);
  late final Index partnersName = Index(
    'partners_name',
    'CREATE INDEX partners_name ON partners (name)',
  );
  late final Index partnersRef = Index(
    'partners_ref',
    'CREATE INDEX partners_ref ON partners (ref)',
  );
  late final Index productsName = Index(
    'products_name',
    'CREATE INDEX products_name ON products (name)',
  );
  late final Index productsCode = Index(
    'products_code',
    'CREATE INDEX products_code ON products (code)',
  );
  late final Index productsBarcode = Index(
    'products_barcode',
    'CREATE INDEX products_barcode ON products (barcode)',
  );
  late final Index productsCategory = Index(
    'products_category',
    'CREATE INDEX products_category ON products (category_id)',
  );
  late final Index barcodesProduct = Index(
    'barcodes_product',
    'CREATE INDEX barcodes_product ON product_barcodes (product_id)',
  );
  late final Index tiersLookup = Index(
    'tiers_lookup',
    'CREATE INDEX tiers_lookup ON pricelist_tiers (pricelist_id, product_id)',
  );
  late final Index planDate = Index(
    'plan_date',
    'CREATE INDEX plan_date ON plan_days (date)',
  );
  late final Index visitsPartner = Index(
    'visits_partner',
    'CREATE INDEX visits_partner ON visits (partner_id)',
  );
  late final Index visitsDate = Index(
    'visits_date',
    'CREATE INDEX visits_date ON visits (business_date)',
  );
  late final Index salesPartner = Index(
    'sales_partner',
    'CREATE INDEX sales_partner ON sales (partner_id)',
  );
  late final Index salesDate = Index(
    'sales_date',
    'CREATE INDEX sales_date ON sales (business_date)',
  );
  late final Index salesStatus = Index(
    'sales_status',
    'CREATE INDEX sales_status ON sales (status)',
  );
  late final Index saleLinesSale = Index(
    'sale_lines_sale',
    'CREATE INDEX sale_lines_sale ON sale_lines (sale_uuid)',
  );
  late final Index saleLinesProduct = Index(
    'sale_lines_product',
    'CREATE INDEX sale_lines_product ON sale_lines (product_id)',
  );
  late final Index salePaymentsSale = Index(
    'sale_payments_sale',
    'CREATE INDEX sale_payments_sale ON sale_payments (sale_uuid)',
  );
  late final Index returnsPartner = Index(
    'returns_partner',
    'CREATE INDEX returns_partner ON returns (partner_id)',
  );
  late final Index returnsDate = Index(
    'returns_date',
    'CREATE INDEX returns_date ON returns (business_date)',
  );
  late final Index returnLinesReturn = Index(
    'return_lines_return',
    'CREATE INDEX return_lines_return ON return_lines (return_uuid)',
  );
  late final Index collectionsPartner = Index(
    'collections_partner',
    'CREATE INDEX collections_partner ON collections (partner_id)',
  );
  late final Index collectionsDate = Index(
    'collections_date',
    'CREATE INDEX collections_date ON collections (business_date)',
  );
  late final Index trackingRecorded = Index(
    'tracking_recorded',
    'CREATE INDEX tracking_recorded ON tracking_points (recorded_at)',
  );
  late final Index outboxStatus = Index(
    'outbox_status',
    'CREATE INDEX outbox_status ON outbox_ops (status)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    partners,
    products,
    productBarcodes,
    taxes,
    fiscalPositions,
    pricelists,
    pricelistTiers,
    planDays,
    loads,
    vanStock,
    visits,
    sales,
    saleLines,
    salePayments,
    returns,
    returnLines,
    collections,
    settlements,
    stockCounts,
    printers,
    trackingPoints,
    outboxOps,
    keyValues,
    partnersName,
    partnersRef,
    productsName,
    productsCode,
    productsBarcode,
    productsCategory,
    barcodesProduct,
    tiersLookup,
    planDate,
    visitsPartner,
    visitsDate,
    salesPartner,
    salesDate,
    salesStatus,
    saleLinesSale,
    saleLinesProduct,
    salePaymentsSale,
    returnsPartner,
    returnsDate,
    returnLinesReturn,
    collectionsPartner,
    collectionsDate,
    trackingRecorded,
    outboxStatus,
  ];
}

typedef $$PartnersTableCreateCompanionBuilder =
    PartnersCompanion Function({
      Value<int> id,
      required String name,
      Value<String> ref,
      Value<String> phone,
      Value<String> email,
      Value<String> street,
      Value<String> city,
      Value<String> vat,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<int?> geofenceRadiusM,
      Value<int?> pricelistId,
      Value<int?> fiscalPositionId,
      Value<String> paymentTerm,
      Value<bool> blocked,
      Value<String> blockedReason,
      Value<String> creditMode,
      Value<double> creditLimit,
      Value<double> creditBalance,
      Value<double> creditOverdue,
      Value<double> creditPdcPending,
      Value<double> creditExposure,
      Value<String> openInvoices,
      Value<String> routes,
      Value<String> lastVisit,
      Value<String> tags,
      Value<String> searchText,
      Value<String> updatedAt,
    });
typedef $$PartnersTableUpdateCompanionBuilder =
    PartnersCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> ref,
      Value<String> phone,
      Value<String> email,
      Value<String> street,
      Value<String> city,
      Value<String> vat,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<int?> geofenceRadiusM,
      Value<int?> pricelistId,
      Value<int?> fiscalPositionId,
      Value<String> paymentTerm,
      Value<bool> blocked,
      Value<String> blockedReason,
      Value<String> creditMode,
      Value<double> creditLimit,
      Value<double> creditBalance,
      Value<double> creditOverdue,
      Value<double> creditPdcPending,
      Value<double> creditExposure,
      Value<String> openInvoices,
      Value<String> routes,
      Value<String> lastVisit,
      Value<String> tags,
      Value<String> searchText,
      Value<String> updatedAt,
    });

class $$PartnersTableFilterComposer
    extends Composer<_$AppDatabase, $PartnersTable> {
  $$PartnersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ref => $composableBuilder(
    column: $table.ref,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get street => $composableBuilder(
    column: $table.street,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get vat => $composableBuilder(
    column: $table.vat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get geofenceRadiusM => $composableBuilder(
    column: $table.geofenceRadiusM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pricelistId => $composableBuilder(
    column: $table.pricelistId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fiscalPositionId => $composableBuilder(
    column: $table.fiscalPositionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentTerm => $composableBuilder(
    column: $table.paymentTerm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get blocked => $composableBuilder(
    column: $table.blocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get blockedReason => $composableBuilder(
    column: $table.blockedReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creditMode => $composableBuilder(
    column: $table.creditMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditLimit => $composableBuilder(
    column: $table.creditLimit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditBalance => $composableBuilder(
    column: $table.creditBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditOverdue => $composableBuilder(
    column: $table.creditOverdue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditPdcPending => $composableBuilder(
    column: $table.creditPdcPending,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditExposure => $composableBuilder(
    column: $table.creditExposure,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get openInvoices => $composableBuilder(
    column: $table.openInvoices,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get routes => $composableBuilder(
    column: $table.routes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastVisit => $composableBuilder(
    column: $table.lastVisit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PartnersTableOrderingComposer
    extends Composer<_$AppDatabase, $PartnersTable> {
  $$PartnersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ref => $composableBuilder(
    column: $table.ref,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get street => $composableBuilder(
    column: $table.street,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get vat => $composableBuilder(
    column: $table.vat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get geofenceRadiusM => $composableBuilder(
    column: $table.geofenceRadiusM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pricelistId => $composableBuilder(
    column: $table.pricelistId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fiscalPositionId => $composableBuilder(
    column: $table.fiscalPositionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentTerm => $composableBuilder(
    column: $table.paymentTerm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get blocked => $composableBuilder(
    column: $table.blocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blockedReason => $composableBuilder(
    column: $table.blockedReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creditMode => $composableBuilder(
    column: $table.creditMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditLimit => $composableBuilder(
    column: $table.creditLimit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditBalance => $composableBuilder(
    column: $table.creditBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditOverdue => $composableBuilder(
    column: $table.creditOverdue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditPdcPending => $composableBuilder(
    column: $table.creditPdcPending,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditExposure => $composableBuilder(
    column: $table.creditExposure,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openInvoices => $composableBuilder(
    column: $table.openInvoices,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get routes => $composableBuilder(
    column: $table.routes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastVisit => $composableBuilder(
    column: $table.lastVisit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PartnersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PartnersTable> {
  $$PartnersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get ref =>
      $composableBuilder(column: $table.ref, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get street =>
      $composableBuilder(column: $table.street, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<String> get vat =>
      $composableBuilder(column: $table.vat, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<int> get geofenceRadiusM => $composableBuilder(
    column: $table.geofenceRadiusM,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pricelistId => $composableBuilder(
    column: $table.pricelistId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fiscalPositionId => $composableBuilder(
    column: $table.fiscalPositionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentTerm => $composableBuilder(
    column: $table.paymentTerm,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get blocked =>
      $composableBuilder(column: $table.blocked, builder: (column) => column);

  GeneratedColumn<String> get blockedReason => $composableBuilder(
    column: $table.blockedReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get creditMode => $composableBuilder(
    column: $table.creditMode,
    builder: (column) => column,
  );

  GeneratedColumn<double> get creditLimit => $composableBuilder(
    column: $table.creditLimit,
    builder: (column) => column,
  );

  GeneratedColumn<double> get creditBalance => $composableBuilder(
    column: $table.creditBalance,
    builder: (column) => column,
  );

  GeneratedColumn<double> get creditOverdue => $composableBuilder(
    column: $table.creditOverdue,
    builder: (column) => column,
  );

  GeneratedColumn<double> get creditPdcPending => $composableBuilder(
    column: $table.creditPdcPending,
    builder: (column) => column,
  );

  GeneratedColumn<double> get creditExposure => $composableBuilder(
    column: $table.creditExposure,
    builder: (column) => column,
  );

  GeneratedColumn<String> get openInvoices => $composableBuilder(
    column: $table.openInvoices,
    builder: (column) => column,
  );

  GeneratedColumn<String> get routes =>
      $composableBuilder(column: $table.routes, builder: (column) => column);

  GeneratedColumn<String> get lastVisit =>
      $composableBuilder(column: $table.lastVisit, builder: (column) => column);

  GeneratedColumn<String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PartnersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PartnersTable,
          PartnerRow,
          $$PartnersTableFilterComposer,
          $$PartnersTableOrderingComposer,
          $$PartnersTableAnnotationComposer,
          $$PartnersTableCreateCompanionBuilder,
          $$PartnersTableUpdateCompanionBuilder,
          (
            PartnerRow,
            BaseReferences<_$AppDatabase, $PartnersTable, PartnerRow>,
          ),
          PartnerRow,
          PrefetchHooks Function()
        > {
  $$PartnersTableTableManager(_$AppDatabase db, $PartnersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PartnersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PartnersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PartnersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> ref = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> street = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<String> vat = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<int?> geofenceRadiusM = const Value.absent(),
                Value<int?> pricelistId = const Value.absent(),
                Value<int?> fiscalPositionId = const Value.absent(),
                Value<String> paymentTerm = const Value.absent(),
                Value<bool> blocked = const Value.absent(),
                Value<String> blockedReason = const Value.absent(),
                Value<String> creditMode = const Value.absent(),
                Value<double> creditLimit = const Value.absent(),
                Value<double> creditBalance = const Value.absent(),
                Value<double> creditOverdue = const Value.absent(),
                Value<double> creditPdcPending = const Value.absent(),
                Value<double> creditExposure = const Value.absent(),
                Value<String> openInvoices = const Value.absent(),
                Value<String> routes = const Value.absent(),
                Value<String> lastVisit = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String> searchText = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => PartnersCompanion(
                id: id,
                name: name,
                ref: ref,
                phone: phone,
                email: email,
                street: street,
                city: city,
                vat: vat,
                latitude: latitude,
                longitude: longitude,
                geofenceRadiusM: geofenceRadiusM,
                pricelistId: pricelistId,
                fiscalPositionId: fiscalPositionId,
                paymentTerm: paymentTerm,
                blocked: blocked,
                blockedReason: blockedReason,
                creditMode: creditMode,
                creditLimit: creditLimit,
                creditBalance: creditBalance,
                creditOverdue: creditOverdue,
                creditPdcPending: creditPdcPending,
                creditExposure: creditExposure,
                openInvoices: openInvoices,
                routes: routes,
                lastVisit: lastVisit,
                tags: tags,
                searchText: searchText,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> ref = const Value.absent(),
                Value<String> phone = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> street = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<String> vat = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<int?> geofenceRadiusM = const Value.absent(),
                Value<int?> pricelistId = const Value.absent(),
                Value<int?> fiscalPositionId = const Value.absent(),
                Value<String> paymentTerm = const Value.absent(),
                Value<bool> blocked = const Value.absent(),
                Value<String> blockedReason = const Value.absent(),
                Value<String> creditMode = const Value.absent(),
                Value<double> creditLimit = const Value.absent(),
                Value<double> creditBalance = const Value.absent(),
                Value<double> creditOverdue = const Value.absent(),
                Value<double> creditPdcPending = const Value.absent(),
                Value<double> creditExposure = const Value.absent(),
                Value<String> openInvoices = const Value.absent(),
                Value<String> routes = const Value.absent(),
                Value<String> lastVisit = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String> searchText = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => PartnersCompanion.insert(
                id: id,
                name: name,
                ref: ref,
                phone: phone,
                email: email,
                street: street,
                city: city,
                vat: vat,
                latitude: latitude,
                longitude: longitude,
                geofenceRadiusM: geofenceRadiusM,
                pricelistId: pricelistId,
                fiscalPositionId: fiscalPositionId,
                paymentTerm: paymentTerm,
                blocked: blocked,
                blockedReason: blockedReason,
                creditMode: creditMode,
                creditLimit: creditLimit,
                creditBalance: creditBalance,
                creditOverdue: creditOverdue,
                creditPdcPending: creditPdcPending,
                creditExposure: creditExposure,
                openInvoices: openInvoices,
                routes: routes,
                lastVisit: lastVisit,
                tags: tags,
                searchText: searchText,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PartnersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PartnersTable,
      PartnerRow,
      $$PartnersTableFilterComposer,
      $$PartnersTableOrderingComposer,
      $$PartnersTableAnnotationComposer,
      $$PartnersTableCreateCompanionBuilder,
      $$PartnersTableUpdateCompanionBuilder,
      (PartnerRow, BaseReferences<_$AppDatabase, $PartnersTable, PartnerRow>),
      PartnerRow,
      PrefetchHooks Function()
    >;
typedef $$ProductsTableCreateCompanionBuilder =
    ProductsCompanion Function({
      Value<int> id,
      required String name,
      Value<String> code,
      Value<String> barcode,
      Value<int?> categoryId,
      Value<String> category,
      Value<int?> uomId,
      Value<String> uomName,
      Value<String> uoms,
      Value<double> listPrice,
      Value<String> taxIds,
      Value<String> imageUrl,
      Value<bool> active,
      Value<String> searchText,
      Value<String> updatedAt,
    });
typedef $$ProductsTableUpdateCompanionBuilder =
    ProductsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> code,
      Value<String> barcode,
      Value<int?> categoryId,
      Value<String> category,
      Value<int?> uomId,
      Value<String> uomName,
      Value<String> uoms,
      Value<double> listPrice,
      Value<String> taxIds,
      Value<String> imageUrl,
      Value<bool> active,
      Value<String> searchText,
      Value<String> updatedAt,
    });

class $$ProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get uomId => $composableBuilder(
    column: $table.uomId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uomName => $composableBuilder(
    column: $table.uomName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uoms => $composableBuilder(
    column: $table.uoms,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get listPrice => $composableBuilder(
    column: $table.listPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taxIds => $composableBuilder(
    column: $table.taxIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get uomId => $composableBuilder(
    column: $table.uomId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uomName => $composableBuilder(
    column: $table.uomName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uoms => $composableBuilder(
    column: $table.uoms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get listPrice => $composableBuilder(
    column: $table.listPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taxIds => $composableBuilder(
    column: $table.taxIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageUrl => $composableBuilder(
    column: $table.imageUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get barcode =>
      $composableBuilder(column: $table.barcode, builder: (column) => column);

  GeneratedColumn<int> get categoryId => $composableBuilder(
    column: $table.categoryId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get uomId =>
      $composableBuilder(column: $table.uomId, builder: (column) => column);

  GeneratedColumn<String> get uomName =>
      $composableBuilder(column: $table.uomName, builder: (column) => column);

  GeneratedColumn<String> get uoms =>
      $composableBuilder(column: $table.uoms, builder: (column) => column);

  GeneratedColumn<double> get listPrice =>
      $composableBuilder(column: $table.listPrice, builder: (column) => column);

  GeneratedColumn<String> get taxIds =>
      $composableBuilder(column: $table.taxIds, builder: (column) => column);

  GeneratedColumn<String> get imageUrl =>
      $composableBuilder(column: $table.imageUrl, builder: (column) => column);

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  GeneratedColumn<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductsTable,
          ProductRow,
          $$ProductsTableFilterComposer,
          $$ProductsTableOrderingComposer,
          $$ProductsTableAnnotationComposer,
          $$ProductsTableCreateCompanionBuilder,
          $$ProductsTableUpdateCompanionBuilder,
          (
            ProductRow,
            BaseReferences<_$AppDatabase, $ProductsTable, ProductRow>,
          ),
          ProductRow,
          PrefetchHooks Function()
        > {
  $$ProductsTableTableManager(_$AppDatabase db, $ProductsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> barcode = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int?> uomId = const Value.absent(),
                Value<String> uomName = const Value.absent(),
                Value<String> uoms = const Value.absent(),
                Value<double> listPrice = const Value.absent(),
                Value<String> taxIds = const Value.absent(),
                Value<String> imageUrl = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<String> searchText = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => ProductsCompanion(
                id: id,
                name: name,
                code: code,
                barcode: barcode,
                categoryId: categoryId,
                category: category,
                uomId: uomId,
                uomName: uomName,
                uoms: uoms,
                listPrice: listPrice,
                taxIds: taxIds,
                imageUrl: imageUrl,
                active: active,
                searchText: searchText,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String> code = const Value.absent(),
                Value<String> barcode = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int?> uomId = const Value.absent(),
                Value<String> uomName = const Value.absent(),
                Value<String> uoms = const Value.absent(),
                Value<double> listPrice = const Value.absent(),
                Value<String> taxIds = const Value.absent(),
                Value<String> imageUrl = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<String> searchText = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => ProductsCompanion.insert(
                id: id,
                name: name,
                code: code,
                barcode: barcode,
                categoryId: categoryId,
                category: category,
                uomId: uomId,
                uomName: uomName,
                uoms: uoms,
                listPrice: listPrice,
                taxIds: taxIds,
                imageUrl: imageUrl,
                active: active,
                searchText: searchText,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductsTable,
      ProductRow,
      $$ProductsTableFilterComposer,
      $$ProductsTableOrderingComposer,
      $$ProductsTableAnnotationComposer,
      $$ProductsTableCreateCompanionBuilder,
      $$ProductsTableUpdateCompanionBuilder,
      (ProductRow, BaseReferences<_$AppDatabase, $ProductsTable, ProductRow>),
      ProductRow,
      PrefetchHooks Function()
    >;
typedef $$ProductBarcodesTableCreateCompanionBuilder =
    ProductBarcodesCompanion Function({
      required String barcode,
      required int productId,
      Value<int?> uomId,
      Value<double> factor,
      Value<int> rowid,
    });
typedef $$ProductBarcodesTableUpdateCompanionBuilder =
    ProductBarcodesCompanion Function({
      Value<String> barcode,
      Value<int> productId,
      Value<int?> uomId,
      Value<double> factor,
      Value<int> rowid,
    });

class $$ProductBarcodesTableFilterComposer
    extends Composer<_$AppDatabase, $ProductBarcodesTable> {
  $$ProductBarcodesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get uomId => $composableBuilder(
    column: $table.uomId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get factor => $composableBuilder(
    column: $table.factor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProductBarcodesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductBarcodesTable> {
  $$ProductBarcodesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get uomId => $composableBuilder(
    column: $table.uomId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get factor => $composableBuilder(
    column: $table.factor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductBarcodesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductBarcodesTable> {
  $$ProductBarcodesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get barcode =>
      $composableBuilder(column: $table.barcode, builder: (column) => column);

  GeneratedColumn<int> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<int> get uomId =>
      $composableBuilder(column: $table.uomId, builder: (column) => column);

  GeneratedColumn<double> get factor =>
      $composableBuilder(column: $table.factor, builder: (column) => column);
}

class $$ProductBarcodesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductBarcodesTable,
          ProductBarcodeRow,
          $$ProductBarcodesTableFilterComposer,
          $$ProductBarcodesTableOrderingComposer,
          $$ProductBarcodesTableAnnotationComposer,
          $$ProductBarcodesTableCreateCompanionBuilder,
          $$ProductBarcodesTableUpdateCompanionBuilder,
          (
            ProductBarcodeRow,
            BaseReferences<
              _$AppDatabase,
              $ProductBarcodesTable,
              ProductBarcodeRow
            >,
          ),
          ProductBarcodeRow,
          PrefetchHooks Function()
        > {
  $$ProductBarcodesTableTableManager(
    _$AppDatabase db,
    $ProductBarcodesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductBarcodesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductBarcodesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductBarcodesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> barcode = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<int?> uomId = const Value.absent(),
                Value<double> factor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductBarcodesCompanion(
                barcode: barcode,
                productId: productId,
                uomId: uomId,
                factor: factor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String barcode,
                required int productId,
                Value<int?> uomId = const Value.absent(),
                Value<double> factor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductBarcodesCompanion.insert(
                barcode: barcode,
                productId: productId,
                uomId: uomId,
                factor: factor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProductBarcodesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductBarcodesTable,
      ProductBarcodeRow,
      $$ProductBarcodesTableFilterComposer,
      $$ProductBarcodesTableOrderingComposer,
      $$ProductBarcodesTableAnnotationComposer,
      $$ProductBarcodesTableCreateCompanionBuilder,
      $$ProductBarcodesTableUpdateCompanionBuilder,
      (
        ProductBarcodeRow,
        BaseReferences<_$AppDatabase, $ProductBarcodesTable, ProductBarcodeRow>,
      ),
      ProductBarcodeRow,
      PrefetchHooks Function()
    >;
typedef $$TaxesTableCreateCompanionBuilder =
    TaxesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> amount,
      Value<bool> priceInclude,
    });
typedef $$TaxesTableUpdateCompanionBuilder =
    TaxesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<double> amount,
      Value<bool> priceInclude,
    });

class $$TaxesTableFilterComposer extends Composer<_$AppDatabase, $TaxesTable> {
  $$TaxesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get priceInclude => $composableBuilder(
    column: $table.priceInclude,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TaxesTableOrderingComposer
    extends Composer<_$AppDatabase, $TaxesTable> {
  $$TaxesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get priceInclude => $composableBuilder(
    column: $table.priceInclude,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TaxesTableAnnotationComposer
    extends Composer<_$AppDatabase, $TaxesTable> {
  $$TaxesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<bool> get priceInclude => $composableBuilder(
    column: $table.priceInclude,
    builder: (column) => column,
  );
}

class $$TaxesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TaxesTable,
          TaxRow,
          $$TaxesTableFilterComposer,
          $$TaxesTableOrderingComposer,
          $$TaxesTableAnnotationComposer,
          $$TaxesTableCreateCompanionBuilder,
          $$TaxesTableUpdateCompanionBuilder,
          (TaxRow, BaseReferences<_$AppDatabase, $TaxesTable, TaxRow>),
          TaxRow,
          PrefetchHooks Function()
        > {
  $$TaxesTableTableManager(_$AppDatabase db, $TaxesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TaxesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TaxesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TaxesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<bool> priceInclude = const Value.absent(),
              }) => TaxesCompanion(
                id: id,
                name: name,
                amount: amount,
                priceInclude: priceInclude,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<bool> priceInclude = const Value.absent(),
              }) => TaxesCompanion.insert(
                id: id,
                name: name,
                amount: amount,
                priceInclude: priceInclude,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TaxesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TaxesTable,
      TaxRow,
      $$TaxesTableFilterComposer,
      $$TaxesTableOrderingComposer,
      $$TaxesTableAnnotationComposer,
      $$TaxesTableCreateCompanionBuilder,
      $$TaxesTableUpdateCompanionBuilder,
      (TaxRow, BaseReferences<_$AppDatabase, $TaxesTable, TaxRow>),
      TaxRow,
      PrefetchHooks Function()
    >;
typedef $$FiscalPositionsTableCreateCompanionBuilder =
    FiscalPositionsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> taxMap,
    });
typedef $$FiscalPositionsTableUpdateCompanionBuilder =
    FiscalPositionsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> taxMap,
    });

class $$FiscalPositionsTableFilterComposer
    extends Composer<_$AppDatabase, $FiscalPositionsTable> {
  $$FiscalPositionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taxMap => $composableBuilder(
    column: $table.taxMap,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FiscalPositionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FiscalPositionsTable> {
  $$FiscalPositionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taxMap => $composableBuilder(
    column: $table.taxMap,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FiscalPositionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FiscalPositionsTable> {
  $$FiscalPositionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get taxMap =>
      $composableBuilder(column: $table.taxMap, builder: (column) => column);
}

class $$FiscalPositionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FiscalPositionsTable,
          FiscalPositionRow,
          $$FiscalPositionsTableFilterComposer,
          $$FiscalPositionsTableOrderingComposer,
          $$FiscalPositionsTableAnnotationComposer,
          $$FiscalPositionsTableCreateCompanionBuilder,
          $$FiscalPositionsTableUpdateCompanionBuilder,
          (
            FiscalPositionRow,
            BaseReferences<
              _$AppDatabase,
              $FiscalPositionsTable,
              FiscalPositionRow
            >,
          ),
          FiscalPositionRow,
          PrefetchHooks Function()
        > {
  $$FiscalPositionsTableTableManager(
    _$AppDatabase db,
    $FiscalPositionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FiscalPositionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FiscalPositionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FiscalPositionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> taxMap = const Value.absent(),
              }) =>
                  FiscalPositionsCompanion(id: id, name: name, taxMap: taxMap),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> taxMap = const Value.absent(),
              }) => FiscalPositionsCompanion.insert(
                id: id,
                name: name,
                taxMap: taxMap,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FiscalPositionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FiscalPositionsTable,
      FiscalPositionRow,
      $$FiscalPositionsTableFilterComposer,
      $$FiscalPositionsTableOrderingComposer,
      $$FiscalPositionsTableAnnotationComposer,
      $$FiscalPositionsTableCreateCompanionBuilder,
      $$FiscalPositionsTableUpdateCompanionBuilder,
      (
        FiscalPositionRow,
        BaseReferences<_$AppDatabase, $FiscalPositionsTable, FiscalPositionRow>,
      ),
      FiscalPositionRow,
      PrefetchHooks Function()
    >;
typedef $$PricelistsTableCreateCompanionBuilder =
    PricelistsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> version,
    });
typedef $$PricelistsTableUpdateCompanionBuilder =
    PricelistsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> version,
    });

class $$PricelistsTableFilterComposer
    extends Composer<_$AppDatabase, $PricelistsTable> {
  $$PricelistsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PricelistsTableOrderingComposer
    extends Composer<_$AppDatabase, $PricelistsTable> {
  $$PricelistsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get version => $composableBuilder(
    column: $table.version,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PricelistsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PricelistsTable> {
  $$PricelistsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get version =>
      $composableBuilder(column: $table.version, builder: (column) => column);
}

class $$PricelistsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PricelistsTable,
          PricelistRow,
          $$PricelistsTableFilterComposer,
          $$PricelistsTableOrderingComposer,
          $$PricelistsTableAnnotationComposer,
          $$PricelistsTableCreateCompanionBuilder,
          $$PricelistsTableUpdateCompanionBuilder,
          (
            PricelistRow,
            BaseReferences<_$AppDatabase, $PricelistsTable, PricelistRow>,
          ),
          PricelistRow,
          PrefetchHooks Function()
        > {
  $$PricelistsTableTableManager(_$AppDatabase db, $PricelistsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PricelistsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PricelistsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PricelistsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> version = const Value.absent(),
              }) => PricelistsCompanion(id: id, name: name, version: version),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> version = const Value.absent(),
              }) => PricelistsCompanion.insert(
                id: id,
                name: name,
                version: version,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PricelistsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PricelistsTable,
      PricelistRow,
      $$PricelistsTableFilterComposer,
      $$PricelistsTableOrderingComposer,
      $$PricelistsTableAnnotationComposer,
      $$PricelistsTableCreateCompanionBuilder,
      $$PricelistsTableUpdateCompanionBuilder,
      (
        PricelistRow,
        BaseReferences<_$AppDatabase, $PricelistsTable, PricelistRow>,
      ),
      PricelistRow,
      PrefetchHooks Function()
    >;
typedef $$PricelistTiersTableCreateCompanionBuilder =
    PricelistTiersCompanion Function({
      required int pricelistId,
      required int productId,
      required double minQty,
      required double price,
      Value<int> rowid,
    });
typedef $$PricelistTiersTableUpdateCompanionBuilder =
    PricelistTiersCompanion Function({
      Value<int> pricelistId,
      Value<int> productId,
      Value<double> minQty,
      Value<double> price,
      Value<int> rowid,
    });

class $$PricelistTiersTableFilterComposer
    extends Composer<_$AppDatabase, $PricelistTiersTable> {
  $$PricelistTiersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get pricelistId => $composableBuilder(
    column: $table.pricelistId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get minQty => $composableBuilder(
    column: $table.minQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PricelistTiersTableOrderingComposer
    extends Composer<_$AppDatabase, $PricelistTiersTable> {
  $$PricelistTiersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get pricelistId => $composableBuilder(
    column: $table.pricelistId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get minQty => $composableBuilder(
    column: $table.minQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PricelistTiersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PricelistTiersTable> {
  $$PricelistTiersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get pricelistId => $composableBuilder(
    column: $table.pricelistId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<double> get minQty =>
      $composableBuilder(column: $table.minQty, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);
}

class $$PricelistTiersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PricelistTiersTable,
          PricelistTierRow,
          $$PricelistTiersTableFilterComposer,
          $$PricelistTiersTableOrderingComposer,
          $$PricelistTiersTableAnnotationComposer,
          $$PricelistTiersTableCreateCompanionBuilder,
          $$PricelistTiersTableUpdateCompanionBuilder,
          (
            PricelistTierRow,
            BaseReferences<
              _$AppDatabase,
              $PricelistTiersTable,
              PricelistTierRow
            >,
          ),
          PricelistTierRow,
          PrefetchHooks Function()
        > {
  $$PricelistTiersTableTableManager(
    _$AppDatabase db,
    $PricelistTiersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PricelistTiersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PricelistTiersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PricelistTiersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> pricelistId = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<double> minQty = const Value.absent(),
                Value<double> price = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PricelistTiersCompanion(
                pricelistId: pricelistId,
                productId: productId,
                minQty: minQty,
                price: price,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int pricelistId,
                required int productId,
                required double minQty,
                required double price,
                Value<int> rowid = const Value.absent(),
              }) => PricelistTiersCompanion.insert(
                pricelistId: pricelistId,
                productId: productId,
                minQty: minQty,
                price: price,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PricelistTiersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PricelistTiersTable,
      PricelistTierRow,
      $$PricelistTiersTableFilterComposer,
      $$PricelistTiersTableOrderingComposer,
      $$PricelistTiersTableAnnotationComposer,
      $$PricelistTiersTableCreateCompanionBuilder,
      $$PricelistTiersTableUpdateCompanionBuilder,
      (
        PricelistTierRow,
        BaseReferences<_$AppDatabase, $PricelistTiersTable, PricelistTierRow>,
      ),
      PricelistTierRow,
      PrefetchHooks Function()
    >;
typedef $$PlanDaysTableCreateCompanionBuilder =
    PlanDaysCompanion Function({
      required String date,
      required int partnerId,
      Value<int> sequence,
      Value<int?> routeId,
      Value<bool> done,
      Value<int> rowid,
    });
typedef $$PlanDaysTableUpdateCompanionBuilder =
    PlanDaysCompanion Function({
      Value<String> date,
      Value<int> partnerId,
      Value<int> sequence,
      Value<int?> routeId,
      Value<bool> done,
      Value<int> rowid,
    });

class $$PlanDaysTableFilterComposer
    extends Composer<_$AppDatabase, $PlanDaysTable> {
  $$PlanDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get routeId => $composableBuilder(
    column: $table.routeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PlanDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $PlanDaysTable> {
  $$PlanDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sequence => $composableBuilder(
    column: $table.sequence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get routeId => $composableBuilder(
    column: $table.routeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get done => $composableBuilder(
    column: $table.done,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PlanDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlanDaysTable> {
  $$PlanDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<int> get partnerId =>
      $composableBuilder(column: $table.partnerId, builder: (column) => column);

  GeneratedColumn<int> get sequence =>
      $composableBuilder(column: $table.sequence, builder: (column) => column);

  GeneratedColumn<int> get routeId =>
      $composableBuilder(column: $table.routeId, builder: (column) => column);

  GeneratedColumn<bool> get done =>
      $composableBuilder(column: $table.done, builder: (column) => column);
}

class $$PlanDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlanDaysTable,
          PlanRow,
          $$PlanDaysTableFilterComposer,
          $$PlanDaysTableOrderingComposer,
          $$PlanDaysTableAnnotationComposer,
          $$PlanDaysTableCreateCompanionBuilder,
          $$PlanDaysTableUpdateCompanionBuilder,
          (PlanRow, BaseReferences<_$AppDatabase, $PlanDaysTable, PlanRow>),
          PlanRow,
          PrefetchHooks Function()
        > {
  $$PlanDaysTableTableManager(_$AppDatabase db, $PlanDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> date = const Value.absent(),
                Value<int> partnerId = const Value.absent(),
                Value<int> sequence = const Value.absent(),
                Value<int?> routeId = const Value.absent(),
                Value<bool> done = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanDaysCompanion(
                date: date,
                partnerId: partnerId,
                sequence: sequence,
                routeId: routeId,
                done: done,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String date,
                required int partnerId,
                Value<int> sequence = const Value.absent(),
                Value<int?> routeId = const Value.absent(),
                Value<bool> done = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanDaysCompanion.insert(
                date: date,
                partnerId: partnerId,
                sequence: sequence,
                routeId: routeId,
                done: done,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PlanDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlanDaysTable,
      PlanRow,
      $$PlanDaysTableFilterComposer,
      $$PlanDaysTableOrderingComposer,
      $$PlanDaysTableAnnotationComposer,
      $$PlanDaysTableCreateCompanionBuilder,
      $$PlanDaysTableUpdateCompanionBuilder,
      (PlanRow, BaseReferences<_$AppDatabase, $PlanDaysTable, PlanRow>),
      PlanRow,
      PrefetchHooks Function()
    >;
typedef $$LoadsTableCreateCompanionBuilder =
    LoadsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime?> date,
      Value<String> state,
      Value<String> note,
      Value<String> lines,
      Value<String?> localState,
      Value<String> received,
      Value<String> localNote,
    });
typedef $$LoadsTableUpdateCompanionBuilder =
    LoadsCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime?> date,
      Value<String> state,
      Value<String> note,
      Value<String> lines,
      Value<String?> localState,
      Value<String> received,
      Value<String> localNote,
    });

class $$LoadsTableFilterComposer extends Composer<_$AppDatabase, $LoadsTable> {
  $$LoadsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lines => $composableBuilder(
    column: $table.lines,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localState => $composableBuilder(
    column: $table.localState,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get received => $composableBuilder(
    column: $table.received,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localNote => $composableBuilder(
    column: $table.localNote,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LoadsTableOrderingComposer
    extends Composer<_$AppDatabase, $LoadsTable> {
  $$LoadsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get date => $composableBuilder(
    column: $table.date,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lines => $composableBuilder(
    column: $table.lines,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localState => $composableBuilder(
    column: $table.localState,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get received => $composableBuilder(
    column: $table.received,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localNote => $composableBuilder(
    column: $table.localNote,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LoadsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LoadsTable> {
  $$LoadsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get lines =>
      $composableBuilder(column: $table.lines, builder: (column) => column);

  GeneratedColumn<String> get localState => $composableBuilder(
    column: $table.localState,
    builder: (column) => column,
  );

  GeneratedColumn<String> get received =>
      $composableBuilder(column: $table.received, builder: (column) => column);

  GeneratedColumn<String> get localNote =>
      $composableBuilder(column: $table.localNote, builder: (column) => column);
}

class $$LoadsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LoadsTable,
          LoadRow,
          $$LoadsTableFilterComposer,
          $$LoadsTableOrderingComposer,
          $$LoadsTableAnnotationComposer,
          $$LoadsTableCreateCompanionBuilder,
          $$LoadsTableUpdateCompanionBuilder,
          (LoadRow, BaseReferences<_$AppDatabase, $LoadsTable, LoadRow>),
          LoadRow,
          PrefetchHooks Function()
        > {
  $$LoadsTableTableManager(_$AppDatabase db, $LoadsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LoadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LoadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LoadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime?> date = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String> lines = const Value.absent(),
                Value<String?> localState = const Value.absent(),
                Value<String> received = const Value.absent(),
                Value<String> localNote = const Value.absent(),
              }) => LoadsCompanion(
                id: id,
                name: name,
                date: date,
                state: state,
                note: note,
                lines: lines,
                localState: localState,
                received: received,
                localNote: localNote,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime?> date = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String> lines = const Value.absent(),
                Value<String?> localState = const Value.absent(),
                Value<String> received = const Value.absent(),
                Value<String> localNote = const Value.absent(),
              }) => LoadsCompanion.insert(
                id: id,
                name: name,
                date: date,
                state: state,
                note: note,
                lines: lines,
                localState: localState,
                received: received,
                localNote: localNote,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LoadsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LoadsTable,
      LoadRow,
      $$LoadsTableFilterComposer,
      $$LoadsTableOrderingComposer,
      $$LoadsTableAnnotationComposer,
      $$LoadsTableCreateCompanionBuilder,
      $$LoadsTableUpdateCompanionBuilder,
      (LoadRow, BaseReferences<_$AppDatabase, $LoadsTable, LoadRow>),
      LoadRow,
      PrefetchHooks Function()
    >;
typedef $$VanStockTableCreateCompanionBuilder =
    VanStockCompanion Function({Value<int> productId, Value<double> qty});
typedef $$VanStockTableUpdateCompanionBuilder =
    VanStockCompanion Function({Value<int> productId, Value<double> qty});

class $$VanStockTableFilterComposer
    extends Composer<_$AppDatabase, $VanStockTable> {
  $$VanStockTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VanStockTableOrderingComposer
    extends Composer<_$AppDatabase, $VanStockTable> {
  $$VanStockTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VanStockTableAnnotationComposer
    extends Composer<_$AppDatabase, $VanStockTable> {
  $$VanStockTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<double> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);
}

class $$VanStockTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VanStockTable,
          VanStockRow,
          $$VanStockTableFilterComposer,
          $$VanStockTableOrderingComposer,
          $$VanStockTableAnnotationComposer,
          $$VanStockTableCreateCompanionBuilder,
          $$VanStockTableUpdateCompanionBuilder,
          (
            VanStockRow,
            BaseReferences<_$AppDatabase, $VanStockTable, VanStockRow>,
          ),
          VanStockRow,
          PrefetchHooks Function()
        > {
  $$VanStockTableTableManager(_$AppDatabase db, $VanStockTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VanStockTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VanStockTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VanStockTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> productId = const Value.absent(),
                Value<double> qty = const Value.absent(),
              }) => VanStockCompanion(productId: productId, qty: qty),
          createCompanionCallback:
              ({
                Value<int> productId = const Value.absent(),
                Value<double> qty = const Value.absent(),
              }) => VanStockCompanion.insert(productId: productId, qty: qty),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VanStockTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VanStockTable,
      VanStockRow,
      $$VanStockTableFilterComposer,
      $$VanStockTableOrderingComposer,
      $$VanStockTableAnnotationComposer,
      $$VanStockTableCreateCompanionBuilder,
      $$VanStockTableUpdateCompanionBuilder,
      (VanStockRow, BaseReferences<_$AppDatabase, $VanStockTable, VanStockRow>),
      VanStockRow,
      PrefetchHooks Function()
    >;
typedef $$VisitsTableCreateCompanionBuilder =
    VisitsCompanion Function({
      required String uuid,
      required int partnerId,
      Value<String> partnerName,
      required String businessDate,
      Value<bool> planned,
      required DateTime startedAt,
      Value<DateTime?> endedAt,
      Value<String?> outcome,
      Value<int?> noSaleReasonId,
      Value<String> note,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<double?> accuracy,
      Value<double?> distanceM,
      Value<bool> inGeofence,
      Value<String?> overrideReason,
      Value<String?> startOpUuid,
      Value<String?> endOpUuid,
      Value<int?> serverVisitId,
      Value<int> rowid,
    });
typedef $$VisitsTableUpdateCompanionBuilder =
    VisitsCompanion Function({
      Value<String> uuid,
      Value<int> partnerId,
      Value<String> partnerName,
      Value<String> businessDate,
      Value<bool> planned,
      Value<DateTime> startedAt,
      Value<DateTime?> endedAt,
      Value<String?> outcome,
      Value<int?> noSaleReasonId,
      Value<String> note,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<double?> accuracy,
      Value<double?> distanceM,
      Value<bool> inGeofence,
      Value<String?> overrideReason,
      Value<String?> startOpUuid,
      Value<String?> endOpUuid,
      Value<int?> serverVisitId,
      Value<int> rowid,
    });

class $$VisitsTableFilterComposer
    extends Composer<_$AppDatabase, $VisitsTable> {
  $$VisitsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get partnerName => $composableBuilder(
    column: $table.partnerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get planned => $composableBuilder(
    column: $table.planned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get noSaleReasonId => $composableBuilder(
    column: $table.noSaleReasonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get inGeofence => $composableBuilder(
    column: $table.inGeofence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get overrideReason => $composableBuilder(
    column: $table.overrideReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get startOpUuid => $composableBuilder(
    column: $table.startOpUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endOpUuid => $composableBuilder(
    column: $table.endOpUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverVisitId => $composableBuilder(
    column: $table.serverVisitId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$VisitsTableOrderingComposer
    extends Composer<_$AppDatabase, $VisitsTable> {
  $$VisitsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get partnerName => $composableBuilder(
    column: $table.partnerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get planned => $composableBuilder(
    column: $table.planned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endedAt => $composableBuilder(
    column: $table.endedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outcome => $composableBuilder(
    column: $table.outcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get noSaleReasonId => $composableBuilder(
    column: $table.noSaleReasonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get distanceM => $composableBuilder(
    column: $table.distanceM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get inGeofence => $composableBuilder(
    column: $table.inGeofence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get overrideReason => $composableBuilder(
    column: $table.overrideReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get startOpUuid => $composableBuilder(
    column: $table.startOpUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endOpUuid => $composableBuilder(
    column: $table.endOpUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverVisitId => $composableBuilder(
    column: $table.serverVisitId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VisitsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VisitsTable> {
  $$VisitsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<int> get partnerId =>
      $composableBuilder(column: $table.partnerId, builder: (column) => column);

  GeneratedColumn<String> get partnerName => $composableBuilder(
    column: $table.partnerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get planned =>
      $composableBuilder(column: $table.planned, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endedAt =>
      $composableBuilder(column: $table.endedAt, builder: (column) => column);

  GeneratedColumn<String> get outcome =>
      $composableBuilder(column: $table.outcome, builder: (column) => column);

  GeneratedColumn<int> get noSaleReasonId => $composableBuilder(
    column: $table.noSaleReasonId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumn<double> get distanceM =>
      $composableBuilder(column: $table.distanceM, builder: (column) => column);

  GeneratedColumn<bool> get inGeofence => $composableBuilder(
    column: $table.inGeofence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get overrideReason => $composableBuilder(
    column: $table.overrideReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get startOpUuid => $composableBuilder(
    column: $table.startOpUuid,
    builder: (column) => column,
  );

  GeneratedColumn<String> get endOpUuid =>
      $composableBuilder(column: $table.endOpUuid, builder: (column) => column);

  GeneratedColumn<int> get serverVisitId => $composableBuilder(
    column: $table.serverVisitId,
    builder: (column) => column,
  );
}

class $$VisitsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VisitsTable,
          VisitRow,
          $$VisitsTableFilterComposer,
          $$VisitsTableOrderingComposer,
          $$VisitsTableAnnotationComposer,
          $$VisitsTableCreateCompanionBuilder,
          $$VisitsTableUpdateCompanionBuilder,
          (VisitRow, BaseReferences<_$AppDatabase, $VisitsTable, VisitRow>),
          VisitRow,
          PrefetchHooks Function()
        > {
  $$VisitsTableTableManager(_$AppDatabase db, $VisitsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VisitsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VisitsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VisitsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<int> partnerId = const Value.absent(),
                Value<String> partnerName = const Value.absent(),
                Value<String> businessDate = const Value.absent(),
                Value<bool> planned = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> outcome = const Value.absent(),
                Value<int?> noSaleReasonId = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<double?> accuracy = const Value.absent(),
                Value<double?> distanceM = const Value.absent(),
                Value<bool> inGeofence = const Value.absent(),
                Value<String?> overrideReason = const Value.absent(),
                Value<String?> startOpUuid = const Value.absent(),
                Value<String?> endOpUuid = const Value.absent(),
                Value<int?> serverVisitId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VisitsCompanion(
                uuid: uuid,
                partnerId: partnerId,
                partnerName: partnerName,
                businessDate: businessDate,
                planned: planned,
                startedAt: startedAt,
                endedAt: endedAt,
                outcome: outcome,
                noSaleReasonId: noSaleReasonId,
                note: note,
                latitude: latitude,
                longitude: longitude,
                accuracy: accuracy,
                distanceM: distanceM,
                inGeofence: inGeofence,
                overrideReason: overrideReason,
                startOpUuid: startOpUuid,
                endOpUuid: endOpUuid,
                serverVisitId: serverVisitId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required int partnerId,
                Value<String> partnerName = const Value.absent(),
                required String businessDate,
                Value<bool> planned = const Value.absent(),
                required DateTime startedAt,
                Value<DateTime?> endedAt = const Value.absent(),
                Value<String?> outcome = const Value.absent(),
                Value<int?> noSaleReasonId = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<double?> accuracy = const Value.absent(),
                Value<double?> distanceM = const Value.absent(),
                Value<bool> inGeofence = const Value.absent(),
                Value<String?> overrideReason = const Value.absent(),
                Value<String?> startOpUuid = const Value.absent(),
                Value<String?> endOpUuid = const Value.absent(),
                Value<int?> serverVisitId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => VisitsCompanion.insert(
                uuid: uuid,
                partnerId: partnerId,
                partnerName: partnerName,
                businessDate: businessDate,
                planned: planned,
                startedAt: startedAt,
                endedAt: endedAt,
                outcome: outcome,
                noSaleReasonId: noSaleReasonId,
                note: note,
                latitude: latitude,
                longitude: longitude,
                accuracy: accuracy,
                distanceM: distanceM,
                inGeofence: inGeofence,
                overrideReason: overrideReason,
                startOpUuid: startOpUuid,
                endOpUuid: endOpUuid,
                serverVisitId: serverVisitId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$VisitsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VisitsTable,
      VisitRow,
      $$VisitsTableFilterComposer,
      $$VisitsTableOrderingComposer,
      $$VisitsTableAnnotationComposer,
      $$VisitsTableCreateCompanionBuilder,
      $$VisitsTableUpdateCompanionBuilder,
      (VisitRow, BaseReferences<_$AppDatabase, $VisitsTable, VisitRow>),
      VisitRow,
      PrefetchHooks Function()
    >;
typedef $$SalesTableCreateCompanionBuilder =
    SalesCompanion Function({
      required String uuid,
      required String opUuid,
      Value<String> kind,
      required int localSeq,
      required String receiptNo,
      required int partnerId,
      Value<String> customerName,
      Value<String> customerCode,
      Value<String> customerAddress,
      Value<String> customerVat,
      Value<String?> visitUuid,
      required String businessDate,
      required DateTime createdAt,
      Value<double> untaxed,
      Value<double> tax,
      Value<double> total,
      Value<double> paidNow,
      Value<double> pdcAmount,
      Value<double> creditAmount,
      Value<double> changeGiven,
      Value<double?> balanceAfter,
      Value<String> note,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String?> signaturePath,
      Value<String> status,
      Value<String> invoiceName,
      Value<int?> invoiceId,
      Value<int?> serverOrderId,
      Value<String> verifyUrl,
      Value<String> flags,
      Value<String?> lastError,
      Value<int> rowid,
    });
typedef $$SalesTableUpdateCompanionBuilder =
    SalesCompanion Function({
      Value<String> uuid,
      Value<String> opUuid,
      Value<String> kind,
      Value<int> localSeq,
      Value<String> receiptNo,
      Value<int> partnerId,
      Value<String> customerName,
      Value<String> customerCode,
      Value<String> customerAddress,
      Value<String> customerVat,
      Value<String?> visitUuid,
      Value<String> businessDate,
      Value<DateTime> createdAt,
      Value<double> untaxed,
      Value<double> tax,
      Value<double> total,
      Value<double> paidNow,
      Value<double> pdcAmount,
      Value<double> creditAmount,
      Value<double> changeGiven,
      Value<double?> balanceAfter,
      Value<String> note,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String?> signaturePath,
      Value<String> status,
      Value<String> invoiceName,
      Value<int?> invoiceId,
      Value<int?> serverOrderId,
      Value<String> verifyUrl,
      Value<String> flags,
      Value<String?> lastError,
      Value<int> rowid,
    });

class $$SalesTableFilterComposer extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opUuid => $composableBuilder(
    column: $table.opUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerAddress => $composableBuilder(
    column: $table.customerAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerVat => $composableBuilder(
    column: $table.customerVat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get visitUuid => $composableBuilder(
    column: $table.visitUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get untaxed => $composableBuilder(
    column: $table.untaxed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tax => $composableBuilder(
    column: $table.tax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get paidNow => $composableBuilder(
    column: $table.paidNow,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get pdcAmount => $composableBuilder(
    column: $table.pdcAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get changeGiven => $composableBuilder(
    column: $table.changeGiven,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signaturePath => $composableBuilder(
    column: $table.signaturePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get invoiceName => $composableBuilder(
    column: $table.invoiceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverOrderId => $composableBuilder(
    column: $table.serverOrderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verifyUrl => $composableBuilder(
    column: $table.verifyUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flags => $composableBuilder(
    column: $table.flags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SalesTableOrderingComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opUuid => $composableBuilder(
    column: $table.opUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerAddress => $composableBuilder(
    column: $table.customerAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerVat => $composableBuilder(
    column: $table.customerVat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get visitUuid => $composableBuilder(
    column: $table.visitUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get untaxed => $composableBuilder(
    column: $table.untaxed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tax => $composableBuilder(
    column: $table.tax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get paidNow => $composableBuilder(
    column: $table.paidNow,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get pdcAmount => $composableBuilder(
    column: $table.pdcAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get changeGiven => $composableBuilder(
    column: $table.changeGiven,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signaturePath => $composableBuilder(
    column: $table.signaturePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get invoiceName => $composableBuilder(
    column: $table.invoiceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverOrderId => $composableBuilder(
    column: $table.serverOrderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verifyUrl => $composableBuilder(
    column: $table.verifyUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flags => $composableBuilder(
    column: $table.flags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SalesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get opUuid =>
      $composableBuilder(column: $table.opUuid, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get localSeq =>
      $composableBuilder(column: $table.localSeq, builder: (column) => column);

  GeneratedColumn<String> get receiptNo =>
      $composableBuilder(column: $table.receiptNo, builder: (column) => column);

  GeneratedColumn<int> get partnerId =>
      $composableBuilder(column: $table.partnerId, builder: (column) => column);

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerAddress => $composableBuilder(
    column: $table.customerAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerVat => $composableBuilder(
    column: $table.customerVat,
    builder: (column) => column,
  );

  GeneratedColumn<String> get visitUuid =>
      $composableBuilder(column: $table.visitUuid, builder: (column) => column);

  GeneratedColumn<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<double> get untaxed =>
      $composableBuilder(column: $table.untaxed, builder: (column) => column);

  GeneratedColumn<double> get tax =>
      $composableBuilder(column: $table.tax, builder: (column) => column);

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<double> get paidNow =>
      $composableBuilder(column: $table.paidNow, builder: (column) => column);

  GeneratedColumn<double> get pdcAmount =>
      $composableBuilder(column: $table.pdcAmount, builder: (column) => column);

  GeneratedColumn<double> get creditAmount => $composableBuilder(
    column: $table.creditAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get changeGiven => $composableBuilder(
    column: $table.changeGiven,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get signaturePath => $composableBuilder(
    column: $table.signaturePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get invoiceName => $composableBuilder(
    column: $table.invoiceName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get invoiceId =>
      $composableBuilder(column: $table.invoiceId, builder: (column) => column);

  GeneratedColumn<int> get serverOrderId => $composableBuilder(
    column: $table.serverOrderId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get verifyUrl =>
      $composableBuilder(column: $table.verifyUrl, builder: (column) => column);

  GeneratedColumn<String> get flags =>
      $composableBuilder(column: $table.flags, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);
}

class $$SalesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalesTable,
          SaleRow,
          $$SalesTableFilterComposer,
          $$SalesTableOrderingComposer,
          $$SalesTableAnnotationComposer,
          $$SalesTableCreateCompanionBuilder,
          $$SalesTableUpdateCompanionBuilder,
          (SaleRow, BaseReferences<_$AppDatabase, $SalesTable, SaleRow>),
          SaleRow,
          PrefetchHooks Function()
        > {
  $$SalesTableTableManager(_$AppDatabase db, $SalesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> opUuid = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> localSeq = const Value.absent(),
                Value<String> receiptNo = const Value.absent(),
                Value<int> partnerId = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> customerAddress = const Value.absent(),
                Value<String> customerVat = const Value.absent(),
                Value<String?> visitUuid = const Value.absent(),
                Value<String> businessDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<double> untaxed = const Value.absent(),
                Value<double> tax = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<double> paidNow = const Value.absent(),
                Value<double> pdcAmount = const Value.absent(),
                Value<double> creditAmount = const Value.absent(),
                Value<double> changeGiven = const Value.absent(),
                Value<double?> balanceAfter = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> signaturePath = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> invoiceName = const Value.absent(),
                Value<int?> invoiceId = const Value.absent(),
                Value<int?> serverOrderId = const Value.absent(),
                Value<String> verifyUrl = const Value.absent(),
                Value<String> flags = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalesCompanion(
                uuid: uuid,
                opUuid: opUuid,
                kind: kind,
                localSeq: localSeq,
                receiptNo: receiptNo,
                partnerId: partnerId,
                customerName: customerName,
                customerCode: customerCode,
                customerAddress: customerAddress,
                customerVat: customerVat,
                visitUuid: visitUuid,
                businessDate: businessDate,
                createdAt: createdAt,
                untaxed: untaxed,
                tax: tax,
                total: total,
                paidNow: paidNow,
                pdcAmount: pdcAmount,
                creditAmount: creditAmount,
                changeGiven: changeGiven,
                balanceAfter: balanceAfter,
                note: note,
                latitude: latitude,
                longitude: longitude,
                signaturePath: signaturePath,
                status: status,
                invoiceName: invoiceName,
                invoiceId: invoiceId,
                serverOrderId: serverOrderId,
                verifyUrl: verifyUrl,
                flags: flags,
                lastError: lastError,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String opUuid,
                Value<String> kind = const Value.absent(),
                required int localSeq,
                required String receiptNo,
                required int partnerId,
                Value<String> customerName = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> customerAddress = const Value.absent(),
                Value<String> customerVat = const Value.absent(),
                Value<String?> visitUuid = const Value.absent(),
                required String businessDate,
                required DateTime createdAt,
                Value<double> untaxed = const Value.absent(),
                Value<double> tax = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<double> paidNow = const Value.absent(),
                Value<double> pdcAmount = const Value.absent(),
                Value<double> creditAmount = const Value.absent(),
                Value<double> changeGiven = const Value.absent(),
                Value<double?> balanceAfter = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String?> signaturePath = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> invoiceName = const Value.absent(),
                Value<int?> invoiceId = const Value.absent(),
                Value<int?> serverOrderId = const Value.absent(),
                Value<String> verifyUrl = const Value.absent(),
                Value<String> flags = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalesCompanion.insert(
                uuid: uuid,
                opUuid: opUuid,
                kind: kind,
                localSeq: localSeq,
                receiptNo: receiptNo,
                partnerId: partnerId,
                customerName: customerName,
                customerCode: customerCode,
                customerAddress: customerAddress,
                customerVat: customerVat,
                visitUuid: visitUuid,
                businessDate: businessDate,
                createdAt: createdAt,
                untaxed: untaxed,
                tax: tax,
                total: total,
                paidNow: paidNow,
                pdcAmount: pdcAmount,
                creditAmount: creditAmount,
                changeGiven: changeGiven,
                balanceAfter: balanceAfter,
                note: note,
                latitude: latitude,
                longitude: longitude,
                signaturePath: signaturePath,
                status: status,
                invoiceName: invoiceName,
                invoiceId: invoiceId,
                serverOrderId: serverOrderId,
                verifyUrl: verifyUrl,
                flags: flags,
                lastError: lastError,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SalesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalesTable,
      SaleRow,
      $$SalesTableFilterComposer,
      $$SalesTableOrderingComposer,
      $$SalesTableAnnotationComposer,
      $$SalesTableCreateCompanionBuilder,
      $$SalesTableUpdateCompanionBuilder,
      (SaleRow, BaseReferences<_$AppDatabase, $SalesTable, SaleRow>),
      SaleRow,
      PrefetchHooks Function()
    >;
typedef $$SaleLinesTableCreateCompanionBuilder =
    SaleLinesCompanion Function({
      Value<int> id,
      required String saleUuid,
      Value<int> position,
      required int productId,
      Value<String> name,
      Value<String> code,
      required int uomId,
      Value<String> uomName,
      Value<double> factor,
      required double qty,
      required double qtyBase,
      required double unitPrice,
      Value<double> discountPct,
      Value<String> taxIds,
      Value<double> taxPct,
      Value<double> untaxed,
      Value<double> tax,
      Value<double> total,
      Value<String> note,
    });
typedef $$SaleLinesTableUpdateCompanionBuilder =
    SaleLinesCompanion Function({
      Value<int> id,
      Value<String> saleUuid,
      Value<int> position,
      Value<int> productId,
      Value<String> name,
      Value<String> code,
      Value<int> uomId,
      Value<String> uomName,
      Value<double> factor,
      Value<double> qty,
      Value<double> qtyBase,
      Value<double> unitPrice,
      Value<double> discountPct,
      Value<String> taxIds,
      Value<double> taxPct,
      Value<double> untaxed,
      Value<double> tax,
      Value<double> total,
      Value<String> note,
    });

class $$SaleLinesTableFilterComposer
    extends Composer<_$AppDatabase, $SaleLinesTable> {
  $$SaleLinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saleUuid => $composableBuilder(
    column: $table.saleUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get uomId => $composableBuilder(
    column: $table.uomId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uomName => $composableBuilder(
    column: $table.uomName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get factor => $composableBuilder(
    column: $table.factor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qtyBase => $composableBuilder(
    column: $table.qtyBase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get discountPct => $composableBuilder(
    column: $table.discountPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taxIds => $composableBuilder(
    column: $table.taxIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get taxPct => $composableBuilder(
    column: $table.taxPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get untaxed => $composableBuilder(
    column: $table.untaxed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tax => $composableBuilder(
    column: $table.tax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SaleLinesTableOrderingComposer
    extends Composer<_$AppDatabase, $SaleLinesTable> {
  $$SaleLinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saleUuid => $composableBuilder(
    column: $table.saleUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get uomId => $composableBuilder(
    column: $table.uomId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uomName => $composableBuilder(
    column: $table.uomName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get factor => $composableBuilder(
    column: $table.factor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qtyBase => $composableBuilder(
    column: $table.qtyBase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get discountPct => $composableBuilder(
    column: $table.discountPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taxIds => $composableBuilder(
    column: $table.taxIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get taxPct => $composableBuilder(
    column: $table.taxPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get untaxed => $composableBuilder(
    column: $table.untaxed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tax => $composableBuilder(
    column: $table.tax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SaleLinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SaleLinesTable> {
  $$SaleLinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get saleUuid =>
      $composableBuilder(column: $table.saleUuid, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<int> get uomId =>
      $composableBuilder(column: $table.uomId, builder: (column) => column);

  GeneratedColumn<String> get uomName =>
      $composableBuilder(column: $table.uomName, builder: (column) => column);

  GeneratedColumn<double> get factor =>
      $composableBuilder(column: $table.factor, builder: (column) => column);

  GeneratedColumn<double> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<double> get qtyBase =>
      $composableBuilder(column: $table.qtyBase, builder: (column) => column);

  GeneratedColumn<double> get unitPrice =>
      $composableBuilder(column: $table.unitPrice, builder: (column) => column);

  GeneratedColumn<double> get discountPct => $composableBuilder(
    column: $table.discountPct,
    builder: (column) => column,
  );

  GeneratedColumn<String> get taxIds =>
      $composableBuilder(column: $table.taxIds, builder: (column) => column);

  GeneratedColumn<double> get taxPct =>
      $composableBuilder(column: $table.taxPct, builder: (column) => column);

  GeneratedColumn<double> get untaxed =>
      $composableBuilder(column: $table.untaxed, builder: (column) => column);

  GeneratedColumn<double> get tax =>
      $composableBuilder(column: $table.tax, builder: (column) => column);

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);
}

class $$SaleLinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SaleLinesTable,
          SaleLineRow,
          $$SaleLinesTableFilterComposer,
          $$SaleLinesTableOrderingComposer,
          $$SaleLinesTableAnnotationComposer,
          $$SaleLinesTableCreateCompanionBuilder,
          $$SaleLinesTableUpdateCompanionBuilder,
          (
            SaleLineRow,
            BaseReferences<_$AppDatabase, $SaleLinesTable, SaleLineRow>,
          ),
          SaleLineRow,
          PrefetchHooks Function()
        > {
  $$SaleLinesTableTableManager(_$AppDatabase db, $SaleLinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SaleLinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SaleLinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SaleLinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> saleUuid = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<int> uomId = const Value.absent(),
                Value<String> uomName = const Value.absent(),
                Value<double> factor = const Value.absent(),
                Value<double> qty = const Value.absent(),
                Value<double> qtyBase = const Value.absent(),
                Value<double> unitPrice = const Value.absent(),
                Value<double> discountPct = const Value.absent(),
                Value<String> taxIds = const Value.absent(),
                Value<double> taxPct = const Value.absent(),
                Value<double> untaxed = const Value.absent(),
                Value<double> tax = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<String> note = const Value.absent(),
              }) => SaleLinesCompanion(
                id: id,
                saleUuid: saleUuid,
                position: position,
                productId: productId,
                name: name,
                code: code,
                uomId: uomId,
                uomName: uomName,
                factor: factor,
                qty: qty,
                qtyBase: qtyBase,
                unitPrice: unitPrice,
                discountPct: discountPct,
                taxIds: taxIds,
                taxPct: taxPct,
                untaxed: untaxed,
                tax: tax,
                total: total,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String saleUuid,
                Value<int> position = const Value.absent(),
                required int productId,
                Value<String> name = const Value.absent(),
                Value<String> code = const Value.absent(),
                required int uomId,
                Value<String> uomName = const Value.absent(),
                Value<double> factor = const Value.absent(),
                required double qty,
                required double qtyBase,
                required double unitPrice,
                Value<double> discountPct = const Value.absent(),
                Value<String> taxIds = const Value.absent(),
                Value<double> taxPct = const Value.absent(),
                Value<double> untaxed = const Value.absent(),
                Value<double> tax = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<String> note = const Value.absent(),
              }) => SaleLinesCompanion.insert(
                id: id,
                saleUuid: saleUuid,
                position: position,
                productId: productId,
                name: name,
                code: code,
                uomId: uomId,
                uomName: uomName,
                factor: factor,
                qty: qty,
                qtyBase: qtyBase,
                unitPrice: unitPrice,
                discountPct: discountPct,
                taxIds: taxIds,
                taxPct: taxPct,
                untaxed: untaxed,
                tax: tax,
                total: total,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SaleLinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SaleLinesTable,
      SaleLineRow,
      $$SaleLinesTableFilterComposer,
      $$SaleLinesTableOrderingComposer,
      $$SaleLinesTableAnnotationComposer,
      $$SaleLinesTableCreateCompanionBuilder,
      $$SaleLinesTableUpdateCompanionBuilder,
      (
        SaleLineRow,
        BaseReferences<_$AppDatabase, $SaleLinesTable, SaleLineRow>,
      ),
      SaleLineRow,
      PrefetchHooks Function()
    >;
typedef $$SalePaymentsTableCreateCompanionBuilder =
    SalePaymentsCompanion Function({
      required String uuid,
      required String saleUuid,
      required int modeId,
      required String modeType,
      Value<String> modeName,
      required double amount,
      Value<String> reference,
      Value<String> checkNo,
      Value<String> bank,
      Value<String> checkDate,
      Value<String?> photoPath,
      Value<int> rowid,
    });
typedef $$SalePaymentsTableUpdateCompanionBuilder =
    SalePaymentsCompanion Function({
      Value<String> uuid,
      Value<String> saleUuid,
      Value<int> modeId,
      Value<String> modeType,
      Value<String> modeName,
      Value<double> amount,
      Value<String> reference,
      Value<String> checkNo,
      Value<String> bank,
      Value<String> checkDate,
      Value<String?> photoPath,
      Value<int> rowid,
    });

class $$SalePaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $SalePaymentsTable> {
  $$SalePaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saleUuid => $composableBuilder(
    column: $table.saleUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get modeId => $composableBuilder(
    column: $table.modeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modeType => $composableBuilder(
    column: $table.modeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modeName => $composableBuilder(
    column: $table.modeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checkNo => $composableBuilder(
    column: $table.checkNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bank => $composableBuilder(
    column: $table.bank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checkDate => $composableBuilder(
    column: $table.checkDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SalePaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $SalePaymentsTable> {
  $$SalePaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saleUuid => $composableBuilder(
    column: $table.saleUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get modeId => $composableBuilder(
    column: $table.modeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modeType => $composableBuilder(
    column: $table.modeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modeName => $composableBuilder(
    column: $table.modeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checkNo => $composableBuilder(
    column: $table.checkNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bank => $composableBuilder(
    column: $table.bank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checkDate => $composableBuilder(
    column: $table.checkDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SalePaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalePaymentsTable> {
  $$SalePaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get saleUuid =>
      $composableBuilder(column: $table.saleUuid, builder: (column) => column);

  GeneratedColumn<int> get modeId =>
      $composableBuilder(column: $table.modeId, builder: (column) => column);

  GeneratedColumn<String> get modeType =>
      $composableBuilder(column: $table.modeType, builder: (column) => column);

  GeneratedColumn<String> get modeName =>
      $composableBuilder(column: $table.modeName, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<String> get checkNo =>
      $composableBuilder(column: $table.checkNo, builder: (column) => column);

  GeneratedColumn<String> get bank =>
      $composableBuilder(column: $table.bank, builder: (column) => column);

  GeneratedColumn<String> get checkDate =>
      $composableBuilder(column: $table.checkDate, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);
}

class $$SalePaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalePaymentsTable,
          SalePaymentRow,
          $$SalePaymentsTableFilterComposer,
          $$SalePaymentsTableOrderingComposer,
          $$SalePaymentsTableAnnotationComposer,
          $$SalePaymentsTableCreateCompanionBuilder,
          $$SalePaymentsTableUpdateCompanionBuilder,
          (
            SalePaymentRow,
            BaseReferences<_$AppDatabase, $SalePaymentsTable, SalePaymentRow>,
          ),
          SalePaymentRow,
          PrefetchHooks Function()
        > {
  $$SalePaymentsTableTableManager(_$AppDatabase db, $SalePaymentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalePaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalePaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalePaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> saleUuid = const Value.absent(),
                Value<int> modeId = const Value.absent(),
                Value<String> modeType = const Value.absent(),
                Value<String> modeName = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<String> checkNo = const Value.absent(),
                Value<String> bank = const Value.absent(),
                Value<String> checkDate = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalePaymentsCompanion(
                uuid: uuid,
                saleUuid: saleUuid,
                modeId: modeId,
                modeType: modeType,
                modeName: modeName,
                amount: amount,
                reference: reference,
                checkNo: checkNo,
                bank: bank,
                checkDate: checkDate,
                photoPath: photoPath,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String saleUuid,
                required int modeId,
                required String modeType,
                Value<String> modeName = const Value.absent(),
                required double amount,
                Value<String> reference = const Value.absent(),
                Value<String> checkNo = const Value.absent(),
                Value<String> bank = const Value.absent(),
                Value<String> checkDate = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SalePaymentsCompanion.insert(
                uuid: uuid,
                saleUuid: saleUuid,
                modeId: modeId,
                modeType: modeType,
                modeName: modeName,
                amount: amount,
                reference: reference,
                checkNo: checkNo,
                bank: bank,
                checkDate: checkDate,
                photoPath: photoPath,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SalePaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalePaymentsTable,
      SalePaymentRow,
      $$SalePaymentsTableFilterComposer,
      $$SalePaymentsTableOrderingComposer,
      $$SalePaymentsTableAnnotationComposer,
      $$SalePaymentsTableCreateCompanionBuilder,
      $$SalePaymentsTableUpdateCompanionBuilder,
      (
        SalePaymentRow,
        BaseReferences<_$AppDatabase, $SalePaymentsTable, SalePaymentRow>,
      ),
      SalePaymentRow,
      PrefetchHooks Function()
    >;
typedef $$ReturnsTableCreateCompanionBuilder =
    ReturnsCompanion Function({
      required String uuid,
      required String opUuid,
      required int localSeq,
      required String receiptNo,
      required int partnerId,
      Value<String> customerName,
      Value<String> customerCode,
      Value<String> customerAddress,
      Value<String> customerVat,
      Value<String?> visitUuid,
      required String businessDate,
      required DateTime createdAt,
      Value<String> settle,
      Value<int?> refundModeId,
      Value<double> untaxed,
      Value<double> tax,
      Value<double> total,
      Value<double?> balanceAfter,
      Value<String> note,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> status,
      Value<String> creditNoteName,
      Value<int?> serverReturnId,
      Value<String> verifyUrl,
      Value<String> flags,
      Value<String?> lastError,
      Value<int> rowid,
    });
typedef $$ReturnsTableUpdateCompanionBuilder =
    ReturnsCompanion Function({
      Value<String> uuid,
      Value<String> opUuid,
      Value<int> localSeq,
      Value<String> receiptNo,
      Value<int> partnerId,
      Value<String> customerName,
      Value<String> customerCode,
      Value<String> customerAddress,
      Value<String> customerVat,
      Value<String?> visitUuid,
      Value<String> businessDate,
      Value<DateTime> createdAt,
      Value<String> settle,
      Value<int?> refundModeId,
      Value<double> untaxed,
      Value<double> tax,
      Value<double> total,
      Value<double?> balanceAfter,
      Value<String> note,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> status,
      Value<String> creditNoteName,
      Value<int?> serverReturnId,
      Value<String> verifyUrl,
      Value<String> flags,
      Value<String?> lastError,
      Value<int> rowid,
    });

class $$ReturnsTableFilterComposer
    extends Composer<_$AppDatabase, $ReturnsTable> {
  $$ReturnsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opUuid => $composableBuilder(
    column: $table.opUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerAddress => $composableBuilder(
    column: $table.customerAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerVat => $composableBuilder(
    column: $table.customerVat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get visitUuid => $composableBuilder(
    column: $table.visitUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get settle => $composableBuilder(
    column: $table.settle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get refundModeId => $composableBuilder(
    column: $table.refundModeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get untaxed => $composableBuilder(
    column: $table.untaxed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tax => $composableBuilder(
    column: $table.tax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get creditNoteName => $composableBuilder(
    column: $table.creditNoteName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverReturnId => $composableBuilder(
    column: $table.serverReturnId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verifyUrl => $composableBuilder(
    column: $table.verifyUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flags => $composableBuilder(
    column: $table.flags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReturnsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReturnsTable> {
  $$ReturnsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opUuid => $composableBuilder(
    column: $table.opUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerAddress => $composableBuilder(
    column: $table.customerAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerVat => $composableBuilder(
    column: $table.customerVat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get visitUuid => $composableBuilder(
    column: $table.visitUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get settle => $composableBuilder(
    column: $table.settle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get refundModeId => $composableBuilder(
    column: $table.refundModeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get untaxed => $composableBuilder(
    column: $table.untaxed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tax => $composableBuilder(
    column: $table.tax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get creditNoteName => $composableBuilder(
    column: $table.creditNoteName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverReturnId => $composableBuilder(
    column: $table.serverReturnId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verifyUrl => $composableBuilder(
    column: $table.verifyUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flags => $composableBuilder(
    column: $table.flags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReturnsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReturnsTable> {
  $$ReturnsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get opUuid =>
      $composableBuilder(column: $table.opUuid, builder: (column) => column);

  GeneratedColumn<int> get localSeq =>
      $composableBuilder(column: $table.localSeq, builder: (column) => column);

  GeneratedColumn<String> get receiptNo =>
      $composableBuilder(column: $table.receiptNo, builder: (column) => column);

  GeneratedColumn<int> get partnerId =>
      $composableBuilder(column: $table.partnerId, builder: (column) => column);

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerAddress => $composableBuilder(
    column: $table.customerAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerVat => $composableBuilder(
    column: $table.customerVat,
    builder: (column) => column,
  );

  GeneratedColumn<String> get visitUuid =>
      $composableBuilder(column: $table.visitUuid, builder: (column) => column);

  GeneratedColumn<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get settle =>
      $composableBuilder(column: $table.settle, builder: (column) => column);

  GeneratedColumn<int> get refundModeId => $composableBuilder(
    column: $table.refundModeId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get untaxed =>
      $composableBuilder(column: $table.untaxed, builder: (column) => column);

  GeneratedColumn<double> get tax =>
      $composableBuilder(column: $table.tax, builder: (column) => column);

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get creditNoteName => $composableBuilder(
    column: $table.creditNoteName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get serverReturnId => $composableBuilder(
    column: $table.serverReturnId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get verifyUrl =>
      $composableBuilder(column: $table.verifyUrl, builder: (column) => column);

  GeneratedColumn<String> get flags =>
      $composableBuilder(column: $table.flags, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);
}

class $$ReturnsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReturnsTable,
          ReturnRow,
          $$ReturnsTableFilterComposer,
          $$ReturnsTableOrderingComposer,
          $$ReturnsTableAnnotationComposer,
          $$ReturnsTableCreateCompanionBuilder,
          $$ReturnsTableUpdateCompanionBuilder,
          (ReturnRow, BaseReferences<_$AppDatabase, $ReturnsTable, ReturnRow>),
          ReturnRow,
          PrefetchHooks Function()
        > {
  $$ReturnsTableTableManager(_$AppDatabase db, $ReturnsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReturnsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReturnsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReturnsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> opUuid = const Value.absent(),
                Value<int> localSeq = const Value.absent(),
                Value<String> receiptNo = const Value.absent(),
                Value<int> partnerId = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> customerAddress = const Value.absent(),
                Value<String> customerVat = const Value.absent(),
                Value<String?> visitUuid = const Value.absent(),
                Value<String> businessDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> settle = const Value.absent(),
                Value<int?> refundModeId = const Value.absent(),
                Value<double> untaxed = const Value.absent(),
                Value<double> tax = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<double?> balanceAfter = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> creditNoteName = const Value.absent(),
                Value<int?> serverReturnId = const Value.absent(),
                Value<String> verifyUrl = const Value.absent(),
                Value<String> flags = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReturnsCompanion(
                uuid: uuid,
                opUuid: opUuid,
                localSeq: localSeq,
                receiptNo: receiptNo,
                partnerId: partnerId,
                customerName: customerName,
                customerCode: customerCode,
                customerAddress: customerAddress,
                customerVat: customerVat,
                visitUuid: visitUuid,
                businessDate: businessDate,
                createdAt: createdAt,
                settle: settle,
                refundModeId: refundModeId,
                untaxed: untaxed,
                tax: tax,
                total: total,
                balanceAfter: balanceAfter,
                note: note,
                latitude: latitude,
                longitude: longitude,
                status: status,
                creditNoteName: creditNoteName,
                serverReturnId: serverReturnId,
                verifyUrl: verifyUrl,
                flags: flags,
                lastError: lastError,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String opUuid,
                required int localSeq,
                required String receiptNo,
                required int partnerId,
                Value<String> customerName = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> customerAddress = const Value.absent(),
                Value<String> customerVat = const Value.absent(),
                Value<String?> visitUuid = const Value.absent(),
                required String businessDate,
                required DateTime createdAt,
                Value<String> settle = const Value.absent(),
                Value<int?> refundModeId = const Value.absent(),
                Value<double> untaxed = const Value.absent(),
                Value<double> tax = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<double?> balanceAfter = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> creditNoteName = const Value.absent(),
                Value<int?> serverReturnId = const Value.absent(),
                Value<String> verifyUrl = const Value.absent(),
                Value<String> flags = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReturnsCompanion.insert(
                uuid: uuid,
                opUuid: opUuid,
                localSeq: localSeq,
                receiptNo: receiptNo,
                partnerId: partnerId,
                customerName: customerName,
                customerCode: customerCode,
                customerAddress: customerAddress,
                customerVat: customerVat,
                visitUuid: visitUuid,
                businessDate: businessDate,
                createdAt: createdAt,
                settle: settle,
                refundModeId: refundModeId,
                untaxed: untaxed,
                tax: tax,
                total: total,
                balanceAfter: balanceAfter,
                note: note,
                latitude: latitude,
                longitude: longitude,
                status: status,
                creditNoteName: creditNoteName,
                serverReturnId: serverReturnId,
                verifyUrl: verifyUrl,
                flags: flags,
                lastError: lastError,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReturnsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReturnsTable,
      ReturnRow,
      $$ReturnsTableFilterComposer,
      $$ReturnsTableOrderingComposer,
      $$ReturnsTableAnnotationComposer,
      $$ReturnsTableCreateCompanionBuilder,
      $$ReturnsTableUpdateCompanionBuilder,
      (ReturnRow, BaseReferences<_$AppDatabase, $ReturnsTable, ReturnRow>),
      ReturnRow,
      PrefetchHooks Function()
    >;
typedef $$ReturnLinesTableCreateCompanionBuilder =
    ReturnLinesCompanion Function({
      Value<int> id,
      required String returnUuid,
      Value<int> position,
      required int productId,
      Value<String> name,
      Value<String> code,
      required int uomId,
      Value<String> uomName,
      Value<double> factor,
      required double qty,
      required double qtyBase,
      required double unitPrice,
      Value<String> taxIds,
      Value<double> taxPct,
      Value<double> untaxed,
      Value<double> tax,
      Value<double> total,
      required int reasonId,
      Value<String> reasonName,
      Value<String> condition,
      Value<int?> invoiceId,
      Value<String?> expiryDate,
      Value<String?> photoPath,
    });
typedef $$ReturnLinesTableUpdateCompanionBuilder =
    ReturnLinesCompanion Function({
      Value<int> id,
      Value<String> returnUuid,
      Value<int> position,
      Value<int> productId,
      Value<String> name,
      Value<String> code,
      Value<int> uomId,
      Value<String> uomName,
      Value<double> factor,
      Value<double> qty,
      Value<double> qtyBase,
      Value<double> unitPrice,
      Value<String> taxIds,
      Value<double> taxPct,
      Value<double> untaxed,
      Value<double> tax,
      Value<double> total,
      Value<int> reasonId,
      Value<String> reasonName,
      Value<String> condition,
      Value<int?> invoiceId,
      Value<String?> expiryDate,
      Value<String?> photoPath,
    });

class $$ReturnLinesTableFilterComposer
    extends Composer<_$AppDatabase, $ReturnLinesTable> {
  $$ReturnLinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get returnUuid => $composableBuilder(
    column: $table.returnUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get uomId => $composableBuilder(
    column: $table.uomId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uomName => $composableBuilder(
    column: $table.uomName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get factor => $composableBuilder(
    column: $table.factor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get qtyBase => $composableBuilder(
    column: $table.qtyBase,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get taxIds => $composableBuilder(
    column: $table.taxIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get taxPct => $composableBuilder(
    column: $table.taxPct,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get untaxed => $composableBuilder(
    column: $table.untaxed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get tax => $composableBuilder(
    column: $table.tax,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reasonId => $composableBuilder(
    column: $table.reasonId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reasonName => $composableBuilder(
    column: $table.reasonName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ReturnLinesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReturnLinesTable> {
  $$ReturnLinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get returnUuid => $composableBuilder(
    column: $table.returnUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get uomId => $composableBuilder(
    column: $table.uomId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uomName => $composableBuilder(
    column: $table.uomName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get factor => $composableBuilder(
    column: $table.factor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get qtyBase => $composableBuilder(
    column: $table.qtyBase,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get unitPrice => $composableBuilder(
    column: $table.unitPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get taxIds => $composableBuilder(
    column: $table.taxIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get taxPct => $composableBuilder(
    column: $table.taxPct,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get untaxed => $composableBuilder(
    column: $table.untaxed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get tax => $composableBuilder(
    column: $table.tax,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reasonId => $composableBuilder(
    column: $table.reasonId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reasonName => $composableBuilder(
    column: $table.reasonName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get condition => $composableBuilder(
    column: $table.condition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get invoiceId => $composableBuilder(
    column: $table.invoiceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ReturnLinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReturnLinesTable> {
  $$ReturnLinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get returnUuid => $composableBuilder(
    column: $table.returnUuid,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<int> get uomId =>
      $composableBuilder(column: $table.uomId, builder: (column) => column);

  GeneratedColumn<String> get uomName =>
      $composableBuilder(column: $table.uomName, builder: (column) => column);

  GeneratedColumn<double> get factor =>
      $composableBuilder(column: $table.factor, builder: (column) => column);

  GeneratedColumn<double> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<double> get qtyBase =>
      $composableBuilder(column: $table.qtyBase, builder: (column) => column);

  GeneratedColumn<double> get unitPrice =>
      $composableBuilder(column: $table.unitPrice, builder: (column) => column);

  GeneratedColumn<String> get taxIds =>
      $composableBuilder(column: $table.taxIds, builder: (column) => column);

  GeneratedColumn<double> get taxPct =>
      $composableBuilder(column: $table.taxPct, builder: (column) => column);

  GeneratedColumn<double> get untaxed =>
      $composableBuilder(column: $table.untaxed, builder: (column) => column);

  GeneratedColumn<double> get tax =>
      $composableBuilder(column: $table.tax, builder: (column) => column);

  GeneratedColumn<double> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<int> get reasonId =>
      $composableBuilder(column: $table.reasonId, builder: (column) => column);

  GeneratedColumn<String> get reasonName => $composableBuilder(
    column: $table.reasonName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get condition =>
      $composableBuilder(column: $table.condition, builder: (column) => column);

  GeneratedColumn<int> get invoiceId =>
      $composableBuilder(column: $table.invoiceId, builder: (column) => column);

  GeneratedColumn<String> get expiryDate => $composableBuilder(
    column: $table.expiryDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);
}

class $$ReturnLinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReturnLinesTable,
          ReturnLineRow,
          $$ReturnLinesTableFilterComposer,
          $$ReturnLinesTableOrderingComposer,
          $$ReturnLinesTableAnnotationComposer,
          $$ReturnLinesTableCreateCompanionBuilder,
          $$ReturnLinesTableUpdateCompanionBuilder,
          (
            ReturnLineRow,
            BaseReferences<_$AppDatabase, $ReturnLinesTable, ReturnLineRow>,
          ),
          ReturnLineRow,
          PrefetchHooks Function()
        > {
  $$ReturnLinesTableTableManager(_$AppDatabase db, $ReturnLinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReturnLinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReturnLinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReturnLinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> returnUuid = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<int> uomId = const Value.absent(),
                Value<String> uomName = const Value.absent(),
                Value<double> factor = const Value.absent(),
                Value<double> qty = const Value.absent(),
                Value<double> qtyBase = const Value.absent(),
                Value<double> unitPrice = const Value.absent(),
                Value<String> taxIds = const Value.absent(),
                Value<double> taxPct = const Value.absent(),
                Value<double> untaxed = const Value.absent(),
                Value<double> tax = const Value.absent(),
                Value<double> total = const Value.absent(),
                Value<int> reasonId = const Value.absent(),
                Value<String> reasonName = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<int?> invoiceId = const Value.absent(),
                Value<String?> expiryDate = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
              }) => ReturnLinesCompanion(
                id: id,
                returnUuid: returnUuid,
                position: position,
                productId: productId,
                name: name,
                code: code,
                uomId: uomId,
                uomName: uomName,
                factor: factor,
                qty: qty,
                qtyBase: qtyBase,
                unitPrice: unitPrice,
                taxIds: taxIds,
                taxPct: taxPct,
                untaxed: untaxed,
                tax: tax,
                total: total,
                reasonId: reasonId,
                reasonName: reasonName,
                condition: condition,
                invoiceId: invoiceId,
                expiryDate: expiryDate,
                photoPath: photoPath,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String returnUuid,
                Value<int> position = const Value.absent(),
                required int productId,
                Value<String> name = const Value.absent(),
                Value<String> code = const Value.absent(),
                required int uomId,
                Value<String> uomName = const Value.absent(),
                Value<double> factor = const Value.absent(),
                required double qty,
                required double qtyBase,
                required double unitPrice,
                Value<String> taxIds = const Value.absent(),
                Value<double> taxPct = const Value.absent(),
                Value<double> untaxed = const Value.absent(),
                Value<double> tax = const Value.absent(),
                Value<double> total = const Value.absent(),
                required int reasonId,
                Value<String> reasonName = const Value.absent(),
                Value<String> condition = const Value.absent(),
                Value<int?> invoiceId = const Value.absent(),
                Value<String?> expiryDate = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
              }) => ReturnLinesCompanion.insert(
                id: id,
                returnUuid: returnUuid,
                position: position,
                productId: productId,
                name: name,
                code: code,
                uomId: uomId,
                uomName: uomName,
                factor: factor,
                qty: qty,
                qtyBase: qtyBase,
                unitPrice: unitPrice,
                taxIds: taxIds,
                taxPct: taxPct,
                untaxed: untaxed,
                tax: tax,
                total: total,
                reasonId: reasonId,
                reasonName: reasonName,
                condition: condition,
                invoiceId: invoiceId,
                expiryDate: expiryDate,
                photoPath: photoPath,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ReturnLinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReturnLinesTable,
      ReturnLineRow,
      $$ReturnLinesTableFilterComposer,
      $$ReturnLinesTableOrderingComposer,
      $$ReturnLinesTableAnnotationComposer,
      $$ReturnLinesTableCreateCompanionBuilder,
      $$ReturnLinesTableUpdateCompanionBuilder,
      (
        ReturnLineRow,
        BaseReferences<_$AppDatabase, $ReturnLinesTable, ReturnLineRow>,
      ),
      ReturnLineRow,
      PrefetchHooks Function()
    >;
typedef $$CollectionsTableCreateCompanionBuilder =
    CollectionsCompanion Function({
      required String uuid,
      required String opUuid,
      required int localSeq,
      required String receiptNo,
      required int partnerId,
      Value<String> customerName,
      Value<String> customerCode,
      Value<String> customerAddress,
      Value<String> customerVat,
      Value<String?> visitUuid,
      required String businessDate,
      required DateTime createdAt,
      required int modeId,
      required String modeType,
      Value<String> modeName,
      required double amount,
      Value<String> reference,
      Value<String> checkNo,
      Value<String> bank,
      Value<String> checkDate,
      Value<String?> photoPath,
      Value<String> allocations,
      Value<double> unallocated,
      Value<double?> balanceAfter,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> status,
      Value<String> flags,
      Value<String?> lastError,
      Value<int> rowid,
    });
typedef $$CollectionsTableUpdateCompanionBuilder =
    CollectionsCompanion Function({
      Value<String> uuid,
      Value<String> opUuid,
      Value<int> localSeq,
      Value<String> receiptNo,
      Value<int> partnerId,
      Value<String> customerName,
      Value<String> customerCode,
      Value<String> customerAddress,
      Value<String> customerVat,
      Value<String?> visitUuid,
      Value<String> businessDate,
      Value<DateTime> createdAt,
      Value<int> modeId,
      Value<String> modeType,
      Value<String> modeName,
      Value<double> amount,
      Value<String> reference,
      Value<String> checkNo,
      Value<String> bank,
      Value<String> checkDate,
      Value<String?> photoPath,
      Value<String> allocations,
      Value<double> unallocated,
      Value<double?> balanceAfter,
      Value<double?> latitude,
      Value<double?> longitude,
      Value<String> status,
      Value<String> flags,
      Value<String?> lastError,
      Value<int> rowid,
    });

class $$CollectionsTableFilterComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opUuid => $composableBuilder(
    column: $table.opUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerAddress => $composableBuilder(
    column: $table.customerAddress,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerVat => $composableBuilder(
    column: $table.customerVat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get visitUuid => $composableBuilder(
    column: $table.visitUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get modeId => $composableBuilder(
    column: $table.modeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modeType => $composableBuilder(
    column: $table.modeType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get modeName => $composableBuilder(
    column: $table.modeName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checkNo => $composableBuilder(
    column: $table.checkNo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bank => $composableBuilder(
    column: $table.bank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get checkDate => $composableBuilder(
    column: $table.checkDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allocations => $composableBuilder(
    column: $table.allocations,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get unallocated => $composableBuilder(
    column: $table.unallocated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get flags => $composableBuilder(
    column: $table.flags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CollectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opUuid => $composableBuilder(
    column: $table.opUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptNo => $composableBuilder(
    column: $table.receiptNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerAddress => $composableBuilder(
    column: $table.customerAddress,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerVat => $composableBuilder(
    column: $table.customerVat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get visitUuid => $composableBuilder(
    column: $table.visitUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get modeId => $composableBuilder(
    column: $table.modeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modeType => $composableBuilder(
    column: $table.modeType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get modeName => $composableBuilder(
    column: $table.modeName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checkNo => $composableBuilder(
    column: $table.checkNo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bank => $composableBuilder(
    column: $table.bank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get checkDate => $composableBuilder(
    column: $table.checkDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allocations => $composableBuilder(
    column: $table.allocations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get unallocated => $composableBuilder(
    column: $table.unallocated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get flags => $composableBuilder(
    column: $table.flags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CollectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CollectionsTable> {
  $$CollectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get opUuid =>
      $composableBuilder(column: $table.opUuid, builder: (column) => column);

  GeneratedColumn<int> get localSeq =>
      $composableBuilder(column: $table.localSeq, builder: (column) => column);

  GeneratedColumn<String> get receiptNo =>
      $composableBuilder(column: $table.receiptNo, builder: (column) => column);

  GeneratedColumn<int> get partnerId =>
      $composableBuilder(column: $table.partnerId, builder: (column) => column);

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerCode => $composableBuilder(
    column: $table.customerCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerAddress => $composableBuilder(
    column: $table.customerAddress,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerVat => $composableBuilder(
    column: $table.customerVat,
    builder: (column) => column,
  );

  GeneratedColumn<String> get visitUuid =>
      $composableBuilder(column: $table.visitUuid, builder: (column) => column);

  GeneratedColumn<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get modeId =>
      $composableBuilder(column: $table.modeId, builder: (column) => column);

  GeneratedColumn<String> get modeType =>
      $composableBuilder(column: $table.modeType, builder: (column) => column);

  GeneratedColumn<String> get modeName =>
      $composableBuilder(column: $table.modeName, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<String> get checkNo =>
      $composableBuilder(column: $table.checkNo, builder: (column) => column);

  GeneratedColumn<String> get bank =>
      $composableBuilder(column: $table.bank, builder: (column) => column);

  GeneratedColumn<String> get checkDate =>
      $composableBuilder(column: $table.checkDate, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get allocations => $composableBuilder(
    column: $table.allocations,
    builder: (column) => column,
  );

  GeneratedColumn<double> get unallocated => $composableBuilder(
    column: $table.unallocated,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get flags =>
      $composableBuilder(column: $table.flags, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);
}

class $$CollectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CollectionsTable,
          CollectionRow,
          $$CollectionsTableFilterComposer,
          $$CollectionsTableOrderingComposer,
          $$CollectionsTableAnnotationComposer,
          $$CollectionsTableCreateCompanionBuilder,
          $$CollectionsTableUpdateCompanionBuilder,
          (
            CollectionRow,
            BaseReferences<_$AppDatabase, $CollectionsTable, CollectionRow>,
          ),
          CollectionRow,
          PrefetchHooks Function()
        > {
  $$CollectionsTableTableManager(_$AppDatabase db, $CollectionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CollectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CollectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CollectionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> opUuid = const Value.absent(),
                Value<int> localSeq = const Value.absent(),
                Value<String> receiptNo = const Value.absent(),
                Value<int> partnerId = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> customerAddress = const Value.absent(),
                Value<String> customerVat = const Value.absent(),
                Value<String?> visitUuid = const Value.absent(),
                Value<String> businessDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> modeId = const Value.absent(),
                Value<String> modeType = const Value.absent(),
                Value<String> modeName = const Value.absent(),
                Value<double> amount = const Value.absent(),
                Value<String> reference = const Value.absent(),
                Value<String> checkNo = const Value.absent(),
                Value<String> bank = const Value.absent(),
                Value<String> checkDate = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String> allocations = const Value.absent(),
                Value<double> unallocated = const Value.absent(),
                Value<double?> balanceAfter = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> flags = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CollectionsCompanion(
                uuid: uuid,
                opUuid: opUuid,
                localSeq: localSeq,
                receiptNo: receiptNo,
                partnerId: partnerId,
                customerName: customerName,
                customerCode: customerCode,
                customerAddress: customerAddress,
                customerVat: customerVat,
                visitUuid: visitUuid,
                businessDate: businessDate,
                createdAt: createdAt,
                modeId: modeId,
                modeType: modeType,
                modeName: modeName,
                amount: amount,
                reference: reference,
                checkNo: checkNo,
                bank: bank,
                checkDate: checkDate,
                photoPath: photoPath,
                allocations: allocations,
                unallocated: unallocated,
                balanceAfter: balanceAfter,
                latitude: latitude,
                longitude: longitude,
                status: status,
                flags: flags,
                lastError: lastError,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String opUuid,
                required int localSeq,
                required String receiptNo,
                required int partnerId,
                Value<String> customerName = const Value.absent(),
                Value<String> customerCode = const Value.absent(),
                Value<String> customerAddress = const Value.absent(),
                Value<String> customerVat = const Value.absent(),
                Value<String?> visitUuid = const Value.absent(),
                required String businessDate,
                required DateTime createdAt,
                required int modeId,
                required String modeType,
                Value<String> modeName = const Value.absent(),
                required double amount,
                Value<String> reference = const Value.absent(),
                Value<String> checkNo = const Value.absent(),
                Value<String> bank = const Value.absent(),
                Value<String> checkDate = const Value.absent(),
                Value<String?> photoPath = const Value.absent(),
                Value<String> allocations = const Value.absent(),
                Value<double> unallocated = const Value.absent(),
                Value<double?> balanceAfter = const Value.absent(),
                Value<double?> latitude = const Value.absent(),
                Value<double?> longitude = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> flags = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CollectionsCompanion.insert(
                uuid: uuid,
                opUuid: opUuid,
                localSeq: localSeq,
                receiptNo: receiptNo,
                partnerId: partnerId,
                customerName: customerName,
                customerCode: customerCode,
                customerAddress: customerAddress,
                customerVat: customerVat,
                visitUuid: visitUuid,
                businessDate: businessDate,
                createdAt: createdAt,
                modeId: modeId,
                modeType: modeType,
                modeName: modeName,
                amount: amount,
                reference: reference,
                checkNo: checkNo,
                bank: bank,
                checkDate: checkDate,
                photoPath: photoPath,
                allocations: allocations,
                unallocated: unallocated,
                balanceAfter: balanceAfter,
                latitude: latitude,
                longitude: longitude,
                status: status,
                flags: flags,
                lastError: lastError,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CollectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CollectionsTable,
      CollectionRow,
      $$CollectionsTableFilterComposer,
      $$CollectionsTableOrderingComposer,
      $$CollectionsTableAnnotationComposer,
      $$CollectionsTableCreateCompanionBuilder,
      $$CollectionsTableUpdateCompanionBuilder,
      (
        CollectionRow,
        BaseReferences<_$AppDatabase, $CollectionsTable, CollectionRow>,
      ),
      CollectionRow,
      PrefetchHooks Function()
    >;
typedef $$SettlementsTableCreateCompanionBuilder =
    SettlementsCompanion Function({
      required String uuid,
      required String opUuid,
      required String businessDate,
      required DateTime createdAt,
      Value<String> status,
      Value<String> counts,
      Value<double> expectedCash,
      Value<double> handoverAmount,
      Value<String> denominations,
      Value<double> cashVariance,
      Value<double> stockVarianceValue,
      Value<String> note,
      Value<String?> signaturePath,
      Value<String> result,
      Value<int> rowid,
    });
typedef $$SettlementsTableUpdateCompanionBuilder =
    SettlementsCompanion Function({
      Value<String> uuid,
      Value<String> opUuid,
      Value<String> businessDate,
      Value<DateTime> createdAt,
      Value<String> status,
      Value<String> counts,
      Value<double> expectedCash,
      Value<double> handoverAmount,
      Value<String> denominations,
      Value<double> cashVariance,
      Value<double> stockVarianceValue,
      Value<String> note,
      Value<String?> signaturePath,
      Value<String> result,
      Value<int> rowid,
    });

class $$SettlementsTableFilterComposer
    extends Composer<_$AppDatabase, $SettlementsTable> {
  $$SettlementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get opUuid => $composableBuilder(
    column: $table.opUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get counts => $composableBuilder(
    column: $table.counts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get expectedCash => $composableBuilder(
    column: $table.expectedCash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get handoverAmount => $composableBuilder(
    column: $table.handoverAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get denominations => $composableBuilder(
    column: $table.denominations,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cashVariance => $composableBuilder(
    column: $table.cashVariance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get stockVarianceValue => $composableBuilder(
    column: $table.stockVarianceValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signaturePath => $composableBuilder(
    column: $table.signaturePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SettlementsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettlementsTable> {
  $$SettlementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get opUuid => $composableBuilder(
    column: $table.opUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get counts => $composableBuilder(
    column: $table.counts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get expectedCash => $composableBuilder(
    column: $table.expectedCash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get handoverAmount => $composableBuilder(
    column: $table.handoverAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get denominations => $composableBuilder(
    column: $table.denominations,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cashVariance => $composableBuilder(
    column: $table.cashVariance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get stockVarianceValue => $composableBuilder(
    column: $table.stockVarianceValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signaturePath => $composableBuilder(
    column: $table.signaturePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get result => $composableBuilder(
    column: $table.result,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SettlementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettlementsTable> {
  $$SettlementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get opUuid =>
      $composableBuilder(column: $table.opUuid, builder: (column) => column);

  GeneratedColumn<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get counts =>
      $composableBuilder(column: $table.counts, builder: (column) => column);

  GeneratedColumn<double> get expectedCash => $composableBuilder(
    column: $table.expectedCash,
    builder: (column) => column,
  );

  GeneratedColumn<double> get handoverAmount => $composableBuilder(
    column: $table.handoverAmount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get denominations => $composableBuilder(
    column: $table.denominations,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cashVariance => $composableBuilder(
    column: $table.cashVariance,
    builder: (column) => column,
  );

  GeneratedColumn<double> get stockVarianceValue => $composableBuilder(
    column: $table.stockVarianceValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get signaturePath => $composableBuilder(
    column: $table.signaturePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get result =>
      $composableBuilder(column: $table.result, builder: (column) => column);
}

class $$SettlementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettlementsTable,
          SettlementRow,
          $$SettlementsTableFilterComposer,
          $$SettlementsTableOrderingComposer,
          $$SettlementsTableAnnotationComposer,
          $$SettlementsTableCreateCompanionBuilder,
          $$SettlementsTableUpdateCompanionBuilder,
          (
            SettlementRow,
            BaseReferences<_$AppDatabase, $SettlementsTable, SettlementRow>,
          ),
          SettlementRow,
          PrefetchHooks Function()
        > {
  $$SettlementsTableTableManager(_$AppDatabase db, $SettlementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettlementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettlementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettlementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> uuid = const Value.absent(),
                Value<String> opUuid = const Value.absent(),
                Value<String> businessDate = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> counts = const Value.absent(),
                Value<double> expectedCash = const Value.absent(),
                Value<double> handoverAmount = const Value.absent(),
                Value<String> denominations = const Value.absent(),
                Value<double> cashVariance = const Value.absent(),
                Value<double> stockVarianceValue = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String?> signaturePath = const Value.absent(),
                Value<String> result = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettlementsCompanion(
                uuid: uuid,
                opUuid: opUuid,
                businessDate: businessDate,
                createdAt: createdAt,
                status: status,
                counts: counts,
                expectedCash: expectedCash,
                handoverAmount: handoverAmount,
                denominations: denominations,
                cashVariance: cashVariance,
                stockVarianceValue: stockVarianceValue,
                note: note,
                signaturePath: signaturePath,
                result: result,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String uuid,
                required String opUuid,
                required String businessDate,
                required DateTime createdAt,
                Value<String> status = const Value.absent(),
                Value<String> counts = const Value.absent(),
                Value<double> expectedCash = const Value.absent(),
                Value<double> handoverAmount = const Value.absent(),
                Value<String> denominations = const Value.absent(),
                Value<double> cashVariance = const Value.absent(),
                Value<double> stockVarianceValue = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String?> signaturePath = const Value.absent(),
                Value<String> result = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettlementsCompanion.insert(
                uuid: uuid,
                opUuid: opUuid,
                businessDate: businessDate,
                createdAt: createdAt,
                status: status,
                counts: counts,
                expectedCash: expectedCash,
                handoverAmount: handoverAmount,
                denominations: denominations,
                cashVariance: cashVariance,
                stockVarianceValue: stockVarianceValue,
                note: note,
                signaturePath: signaturePath,
                result: result,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SettlementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettlementsTable,
      SettlementRow,
      $$SettlementsTableFilterComposer,
      $$SettlementsTableOrderingComposer,
      $$SettlementsTableAnnotationComposer,
      $$SettlementsTableCreateCompanionBuilder,
      $$SettlementsTableUpdateCompanionBuilder,
      (
        SettlementRow,
        BaseReferences<_$AppDatabase, $SettlementsTable, SettlementRow>,
      ),
      SettlementRow,
      PrefetchHooks Function()
    >;
typedef $$StockCountsTableCreateCompanionBuilder =
    StockCountsCompanion Function({
      required String businessDate,
      required int productId,
      required double counted,
      Value<int> rowid,
    });
typedef $$StockCountsTableUpdateCompanionBuilder =
    StockCountsCompanion Function({
      Value<String> businessDate,
      Value<int> productId,
      Value<double> counted,
      Value<int> rowid,
    });

class $$StockCountsTableFilterComposer
    extends Composer<_$AppDatabase, $StockCountsTable> {
  $$StockCountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get counted => $composableBuilder(
    column: $table.counted,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StockCountsTableOrderingComposer
    extends Composer<_$AppDatabase, $StockCountsTable> {
  $$StockCountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get productId => $composableBuilder(
    column: $table.productId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get counted => $composableBuilder(
    column: $table.counted,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StockCountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StockCountsTable> {
  $$StockCountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get businessDate => $composableBuilder(
    column: $table.businessDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get productId =>
      $composableBuilder(column: $table.productId, builder: (column) => column);

  GeneratedColumn<double> get counted =>
      $composableBuilder(column: $table.counted, builder: (column) => column);
}

class $$StockCountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StockCountsTable,
          StockCountRow,
          $$StockCountsTableFilterComposer,
          $$StockCountsTableOrderingComposer,
          $$StockCountsTableAnnotationComposer,
          $$StockCountsTableCreateCompanionBuilder,
          $$StockCountsTableUpdateCompanionBuilder,
          (
            StockCountRow,
            BaseReferences<_$AppDatabase, $StockCountsTable, StockCountRow>,
          ),
          StockCountRow,
          PrefetchHooks Function()
        > {
  $$StockCountsTableTableManager(_$AppDatabase db, $StockCountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StockCountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StockCountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StockCountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> businessDate = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<double> counted = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StockCountsCompanion(
                businessDate: businessDate,
                productId: productId,
                counted: counted,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String businessDate,
                required int productId,
                required double counted,
                Value<int> rowid = const Value.absent(),
              }) => StockCountsCompanion.insert(
                businessDate: businessDate,
                productId: productId,
                counted: counted,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StockCountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StockCountsTable,
      StockCountRow,
      $$StockCountsTableFilterComposer,
      $$StockCountsTableOrderingComposer,
      $$StockCountsTableAnnotationComposer,
      $$StockCountsTableCreateCompanionBuilder,
      $$StockCountsTableUpdateCompanionBuilder,
      (
        StockCountRow,
        BaseReferences<_$AppDatabase, $StockCountsTable, StockCountRow>,
      ),
      StockCountRow,
      PrefetchHooks Function()
    >;
typedef $$PrintersTableCreateCompanionBuilder =
    PrintersCompanion Function({
      required String id,
      Value<String> name,
      Value<String> kind,
      Value<int> paperMm,
      Value<bool> isDefault,
      Value<DateTime?> lastConnectedAt,
      Value<int> rowid,
    });
typedef $$PrintersTableUpdateCompanionBuilder =
    PrintersCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> kind,
      Value<int> paperMm,
      Value<bool> isDefault,
      Value<DateTime?> lastConnectedAt,
      Value<int> rowid,
    });

class $$PrintersTableFilterComposer
    extends Composer<_$AppDatabase, $PrintersTable> {
  $$PrintersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paperMm => $composableBuilder(
    column: $table.paperMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastConnectedAt => $composableBuilder(
    column: $table.lastConnectedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PrintersTableOrderingComposer
    extends Composer<_$AppDatabase, $PrintersTable> {
  $$PrintersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paperMm => $composableBuilder(
    column: $table.paperMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDefault => $composableBuilder(
    column: $table.isDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastConnectedAt => $composableBuilder(
    column: $table.lastConnectedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PrintersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PrintersTable> {
  $$PrintersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get paperMm =>
      $composableBuilder(column: $table.paperMm, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  GeneratedColumn<DateTime> get lastConnectedAt => $composableBuilder(
    column: $table.lastConnectedAt,
    builder: (column) => column,
  );
}

class $$PrintersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PrintersTable,
          PrinterRow,
          $$PrintersTableFilterComposer,
          $$PrintersTableOrderingComposer,
          $$PrintersTableAnnotationComposer,
          $$PrintersTableCreateCompanionBuilder,
          $$PrintersTableUpdateCompanionBuilder,
          (
            PrinterRow,
            BaseReferences<_$AppDatabase, $PrintersTable, PrinterRow>,
          ),
          PrinterRow,
          PrefetchHooks Function()
        > {
  $$PrintersTableTableManager(_$AppDatabase db, $PrintersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PrintersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PrintersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PrintersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> paperMm = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<DateTime?> lastConnectedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrintersCompanion(
                id: id,
                name: name,
                kind: kind,
                paperMm: paperMm,
                isDefault: isDefault,
                lastConnectedAt: lastConnectedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String> name = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int> paperMm = const Value.absent(),
                Value<bool> isDefault = const Value.absent(),
                Value<DateTime?> lastConnectedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PrintersCompanion.insert(
                id: id,
                name: name,
                kind: kind,
                paperMm: paperMm,
                isDefault: isDefault,
                lastConnectedAt: lastConnectedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PrintersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PrintersTable,
      PrinterRow,
      $$PrintersTableFilterComposer,
      $$PrintersTableOrderingComposer,
      $$PrintersTableAnnotationComposer,
      $$PrintersTableCreateCompanionBuilder,
      $$PrintersTableUpdateCompanionBuilder,
      (PrinterRow, BaseReferences<_$AppDatabase, $PrintersTable, PrinterRow>),
      PrinterRow,
      PrefetchHooks Function()
    >;
typedef $$TrackingPointsTableCreateCompanionBuilder =
    TrackingPointsCompanion Function({
      Value<int> seq,
      required String uuid,
      required double lat,
      required double lng,
      Value<double?> accuracy,
      Value<double?> speed,
      Value<double?> heading,
      Value<double?> altitude,
      Value<int?> battery,
      Value<bool> charging,
      Value<String> network,
      Value<bool> moving,
      required DateTime recordedAt,
    });
typedef $$TrackingPointsTableUpdateCompanionBuilder =
    TrackingPointsCompanion Function({
      Value<int> seq,
      Value<String> uuid,
      Value<double> lat,
      Value<double> lng,
      Value<double?> accuracy,
      Value<double?> speed,
      Value<double?> heading,
      Value<double?> altitude,
      Value<int?> battery,
      Value<bool> charging,
      Value<String> network,
      Value<bool> moving,
      Value<DateTime> recordedAt,
    });

class $$TrackingPointsTableFilterComposer
    extends Composer<_$AppDatabase, $TrackingPointsTable> {
  $$TrackingPointsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get speed => $composableBuilder(
    column: $table.speed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heading => $composableBuilder(
    column: $table.heading,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get altitude => $composableBuilder(
    column: $table.altitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get battery => $composableBuilder(
    column: $table.battery,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get charging => $composableBuilder(
    column: $table.charging,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get network => $composableBuilder(
    column: $table.network,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get moving => $composableBuilder(
    column: $table.moving,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TrackingPointsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrackingPointsTable> {
  $$TrackingPointsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lat => $composableBuilder(
    column: $table.lat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get lng => $composableBuilder(
    column: $table.lng,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get accuracy => $composableBuilder(
    column: $table.accuracy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get speed => $composableBuilder(
    column: $table.speed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heading => $composableBuilder(
    column: $table.heading,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get altitude => $composableBuilder(
    column: $table.altitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get battery => $composableBuilder(
    column: $table.battery,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get charging => $composableBuilder(
    column: $table.charging,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get network => $composableBuilder(
    column: $table.network,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get moving => $composableBuilder(
    column: $table.moving,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrackingPointsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrackingPointsTable> {
  $$TrackingPointsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<double> get lat =>
      $composableBuilder(column: $table.lat, builder: (column) => column);

  GeneratedColumn<double> get lng =>
      $composableBuilder(column: $table.lng, builder: (column) => column);

  GeneratedColumn<double> get accuracy =>
      $composableBuilder(column: $table.accuracy, builder: (column) => column);

  GeneratedColumn<double> get speed =>
      $composableBuilder(column: $table.speed, builder: (column) => column);

  GeneratedColumn<double> get heading =>
      $composableBuilder(column: $table.heading, builder: (column) => column);

  GeneratedColumn<double> get altitude =>
      $composableBuilder(column: $table.altitude, builder: (column) => column);

  GeneratedColumn<int> get battery =>
      $composableBuilder(column: $table.battery, builder: (column) => column);

  GeneratedColumn<bool> get charging =>
      $composableBuilder(column: $table.charging, builder: (column) => column);

  GeneratedColumn<String> get network =>
      $composableBuilder(column: $table.network, builder: (column) => column);

  GeneratedColumn<bool> get moving =>
      $composableBuilder(column: $table.moving, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );
}

class $$TrackingPointsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrackingPointsTable,
          TrackingPointRow,
          $$TrackingPointsTableFilterComposer,
          $$TrackingPointsTableOrderingComposer,
          $$TrackingPointsTableAnnotationComposer,
          $$TrackingPointsTableCreateCompanionBuilder,
          $$TrackingPointsTableUpdateCompanionBuilder,
          (
            TrackingPointRow,
            BaseReferences<
              _$AppDatabase,
              $TrackingPointsTable,
              TrackingPointRow
            >,
          ),
          TrackingPointRow,
          PrefetchHooks Function()
        > {
  $$TrackingPointsTableTableManager(
    _$AppDatabase db,
    $TrackingPointsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrackingPointsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrackingPointsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrackingPointsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<double> lat = const Value.absent(),
                Value<double> lng = const Value.absent(),
                Value<double?> accuracy = const Value.absent(),
                Value<double?> speed = const Value.absent(),
                Value<double?> heading = const Value.absent(),
                Value<double?> altitude = const Value.absent(),
                Value<int?> battery = const Value.absent(),
                Value<bool> charging = const Value.absent(),
                Value<String> network = const Value.absent(),
                Value<bool> moving = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
              }) => TrackingPointsCompanion(
                seq: seq,
                uuid: uuid,
                lat: lat,
                lng: lng,
                accuracy: accuracy,
                speed: speed,
                heading: heading,
                altitude: altitude,
                battery: battery,
                charging: charging,
                network: network,
                moving: moving,
                recordedAt: recordedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> seq = const Value.absent(),
                required String uuid,
                required double lat,
                required double lng,
                Value<double?> accuracy = const Value.absent(),
                Value<double?> speed = const Value.absent(),
                Value<double?> heading = const Value.absent(),
                Value<double?> altitude = const Value.absent(),
                Value<int?> battery = const Value.absent(),
                Value<bool> charging = const Value.absent(),
                Value<String> network = const Value.absent(),
                Value<bool> moving = const Value.absent(),
                required DateTime recordedAt,
              }) => TrackingPointsCompanion.insert(
                seq: seq,
                uuid: uuid,
                lat: lat,
                lng: lng,
                accuracy: accuracy,
                speed: speed,
                heading: heading,
                altitude: altitude,
                battery: battery,
                charging: charging,
                network: network,
                moving: moving,
                recordedAt: recordedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TrackingPointsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrackingPointsTable,
      TrackingPointRow,
      $$TrackingPointsTableFilterComposer,
      $$TrackingPointsTableOrderingComposer,
      $$TrackingPointsTableAnnotationComposer,
      $$TrackingPointsTableCreateCompanionBuilder,
      $$TrackingPointsTableUpdateCompanionBuilder,
      (
        TrackingPointRow,
        BaseReferences<_$AppDatabase, $TrackingPointsTable, TrackingPointRow>,
      ),
      TrackingPointRow,
      PrefetchHooks Function()
    >;
typedef $$OutboxOpsTableCreateCompanionBuilder =
    OutboxOpsCompanion Function({
      Value<int> localSeq,
      required String uuid,
      required String type,
      Value<int?> partnerId,
      Value<String?> refUuid,
      required String payload,
      required DateTime deviceTime,
      Value<String> status,
      Value<int> attempts,
      Value<String?> lastError,
      Value<String?> lastCode,
      required DateTime createdAt,
      Value<DateTime?> nextAttemptAt,
    });
typedef $$OutboxOpsTableUpdateCompanionBuilder =
    OutboxOpsCompanion Function({
      Value<int> localSeq,
      Value<String> uuid,
      Value<String> type,
      Value<int?> partnerId,
      Value<String?> refUuid,
      Value<String> payload,
      Value<DateTime> deviceTime,
      Value<String> status,
      Value<int> attempts,
      Value<String?> lastError,
      Value<String?> lastCode,
      Value<DateTime> createdAt,
      Value<DateTime?> nextAttemptAt,
    });

class $$OutboxOpsTableFilterComposer
    extends Composer<_$AppDatabase, $OutboxOpsTable> {
  $$OutboxOpsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refUuid => $composableBuilder(
    column: $table.refUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deviceTime => $composableBuilder(
    column: $table.deviceTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastCode => $composableBuilder(
    column: $table.lastCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutboxOpsTableOrderingComposer
    extends Composer<_$AppDatabase, $OutboxOpsTable> {
  $$OutboxOpsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get localSeq => $composableBuilder(
    column: $table.localSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get partnerId => $composableBuilder(
    column: $table.partnerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refUuid => $composableBuilder(
    column: $table.refUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deviceTime => $composableBuilder(
    column: $table.deviceTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastCode => $composableBuilder(
    column: $table.lastCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutboxOpsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutboxOpsTable> {
  $$OutboxOpsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get localSeq =>
      $composableBuilder(column: $table.localSeq, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<int> get partnerId =>
      $composableBuilder(column: $table.partnerId, builder: (column) => column);

  GeneratedColumn<String> get refUuid =>
      $composableBuilder(column: $table.refUuid, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<DateTime> get deviceTime => $composableBuilder(
    column: $table.deviceTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<String> get lastCode =>
      $composableBuilder(column: $table.lastCode, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => column,
  );
}

class $$OutboxOpsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutboxOpsTable,
          OutboxRow,
          $$OutboxOpsTableFilterComposer,
          $$OutboxOpsTableOrderingComposer,
          $$OutboxOpsTableAnnotationComposer,
          $$OutboxOpsTableCreateCompanionBuilder,
          $$OutboxOpsTableUpdateCompanionBuilder,
          (
            OutboxRow,
            BaseReferences<_$AppDatabase, $OutboxOpsTable, OutboxRow>,
          ),
          OutboxRow,
          PrefetchHooks Function()
        > {
  $$OutboxOpsTableTableManager(_$AppDatabase db, $OutboxOpsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxOpsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxOpsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxOpsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> localSeq = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<int?> partnerId = const Value.absent(),
                Value<String?> refUuid = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<DateTime> deviceTime = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<String?> lastCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> nextAttemptAt = const Value.absent(),
              }) => OutboxOpsCompanion(
                localSeq: localSeq,
                uuid: uuid,
                type: type,
                partnerId: partnerId,
                refUuid: refUuid,
                payload: payload,
                deviceTime: deviceTime,
                status: status,
                attempts: attempts,
                lastError: lastError,
                lastCode: lastCode,
                createdAt: createdAt,
                nextAttemptAt: nextAttemptAt,
              ),
          createCompanionCallback:
              ({
                Value<int> localSeq = const Value.absent(),
                required String uuid,
                required String type,
                Value<int?> partnerId = const Value.absent(),
                Value<String?> refUuid = const Value.absent(),
                required String payload,
                required DateTime deviceTime,
                Value<String> status = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<String?> lastCode = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> nextAttemptAt = const Value.absent(),
              }) => OutboxOpsCompanion.insert(
                localSeq: localSeq,
                uuid: uuid,
                type: type,
                partnerId: partnerId,
                refUuid: refUuid,
                payload: payload,
                deviceTime: deviceTime,
                status: status,
                attempts: attempts,
                lastError: lastError,
                lastCode: lastCode,
                createdAt: createdAt,
                nextAttemptAt: nextAttemptAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutboxOpsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutboxOpsTable,
      OutboxRow,
      $$OutboxOpsTableFilterComposer,
      $$OutboxOpsTableOrderingComposer,
      $$OutboxOpsTableAnnotationComposer,
      $$OutboxOpsTableCreateCompanionBuilder,
      $$OutboxOpsTableUpdateCompanionBuilder,
      (OutboxRow, BaseReferences<_$AppDatabase, $OutboxOpsTable, OutboxRow>),
      OutboxRow,
      PrefetchHooks Function()
    >;
typedef $$KeyValuesTableCreateCompanionBuilder =
    KeyValuesCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$KeyValuesTableUpdateCompanionBuilder =
    KeyValuesCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$KeyValuesTableFilterComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$KeyValuesTableOrderingComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KeyValuesTableAnnotationComposer
    extends Composer<_$AppDatabase, $KeyValuesTable> {
  $$KeyValuesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$KeyValuesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KeyValuesTable,
          KeyValueRow,
          $$KeyValuesTableFilterComposer,
          $$KeyValuesTableOrderingComposer,
          $$KeyValuesTableAnnotationComposer,
          $$KeyValuesTableCreateCompanionBuilder,
          $$KeyValuesTableUpdateCompanionBuilder,
          (
            KeyValueRow,
            BaseReferences<_$AppDatabase, $KeyValuesTable, KeyValueRow>,
          ),
          KeyValueRow,
          PrefetchHooks Function()
        > {
  $$KeyValuesTableTableManager(_$AppDatabase db, $KeyValuesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KeyValuesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KeyValuesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KeyValuesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KeyValuesCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => KeyValuesCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KeyValuesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KeyValuesTable,
      KeyValueRow,
      $$KeyValuesTableFilterComposer,
      $$KeyValuesTableOrderingComposer,
      $$KeyValuesTableAnnotationComposer,
      $$KeyValuesTableCreateCompanionBuilder,
      $$KeyValuesTableUpdateCompanionBuilder,
      (
        KeyValueRow,
        BaseReferences<_$AppDatabase, $KeyValuesTable, KeyValueRow>,
      ),
      KeyValueRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PartnersTableTableManager get partners =>
      $$PartnersTableTableManager(_db, _db.partners);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$ProductBarcodesTableTableManager get productBarcodes =>
      $$ProductBarcodesTableTableManager(_db, _db.productBarcodes);
  $$TaxesTableTableManager get taxes =>
      $$TaxesTableTableManager(_db, _db.taxes);
  $$FiscalPositionsTableTableManager get fiscalPositions =>
      $$FiscalPositionsTableTableManager(_db, _db.fiscalPositions);
  $$PricelistsTableTableManager get pricelists =>
      $$PricelistsTableTableManager(_db, _db.pricelists);
  $$PricelistTiersTableTableManager get pricelistTiers =>
      $$PricelistTiersTableTableManager(_db, _db.pricelistTiers);
  $$PlanDaysTableTableManager get planDays =>
      $$PlanDaysTableTableManager(_db, _db.planDays);
  $$LoadsTableTableManager get loads =>
      $$LoadsTableTableManager(_db, _db.loads);
  $$VanStockTableTableManager get vanStock =>
      $$VanStockTableTableManager(_db, _db.vanStock);
  $$VisitsTableTableManager get visits =>
      $$VisitsTableTableManager(_db, _db.visits);
  $$SalesTableTableManager get sales =>
      $$SalesTableTableManager(_db, _db.sales);
  $$SaleLinesTableTableManager get saleLines =>
      $$SaleLinesTableTableManager(_db, _db.saleLines);
  $$SalePaymentsTableTableManager get salePayments =>
      $$SalePaymentsTableTableManager(_db, _db.salePayments);
  $$ReturnsTableTableManager get returns =>
      $$ReturnsTableTableManager(_db, _db.returns);
  $$ReturnLinesTableTableManager get returnLines =>
      $$ReturnLinesTableTableManager(_db, _db.returnLines);
  $$CollectionsTableTableManager get collections =>
      $$CollectionsTableTableManager(_db, _db.collections);
  $$SettlementsTableTableManager get settlements =>
      $$SettlementsTableTableManager(_db, _db.settlements);
  $$StockCountsTableTableManager get stockCounts =>
      $$StockCountsTableTableManager(_db, _db.stockCounts);
  $$PrintersTableTableManager get printers =>
      $$PrintersTableTableManager(_db, _db.printers);
  $$TrackingPointsTableTableManager get trackingPoints =>
      $$TrackingPointsTableTableManager(_db, _db.trackingPoints);
  $$OutboxOpsTableTableManager get outboxOps =>
      $$OutboxOpsTableTableManager(_db, _db.outboxOps);
  $$KeyValuesTableTableManager get keyValues =>
      $$KeyValuesTableTableManager(_db, _db.keyValues);
}
