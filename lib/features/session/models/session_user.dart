import '../../../core/utils/json_utils.dart';

/// The signed-in salesman (`user` of the login answer).
class SessionUser {
  const SessionUser({required this.id, required this.name, this.email = ''});

  final int id;
  final String name;
  final String email;

  factory SessionUser.fromJson(Map<String, dynamic> j) =>
      SessionUser(id: asInt(j['id']), name: asString(j['name']), email: asString(j['email']));
}

/// The van assigned to the salesman (`van` of the login answer).
class VanInfo {
  const VanInfo({
    required this.id,
    required this.name,
    this.code = '',
    this.locationId,
    this.locationName = '',
    this.pricelistId,
    this.allowUnplanned = false,
    this.allowNewCustomers = false,
    this.devicePrefix = '',
  });

  final int id;
  final String name;
  final String code;
  final int? locationId;
  final String locationName;
  final int? pricelistId;
  final bool allowUnplanned;
  final bool allowNewCustomers;

  /// Prefix of the receipt numbers of this van, e.g. `V01`.
  final String devicePrefix;

  factory VanInfo.fromJson(Map<String, dynamic> j) => VanInfo(
        id: asInt(j['id']),
        name: asString(j['name']),
        code: asString(j['code']),
        locationId: asIntOrNull(j['location_id']),
        locationName: asString(j['location_name']),
        pricelistId: asIntOrNull(j['pricelist_id']),
        allowUnplanned: asBool(j['allow_unplanned']),
        allowNewCustomers: asBool(j['allow_new_customers']),
        devicePrefix: asString(j['device_prefix']),
      );
}
