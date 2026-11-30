import '../../../core/utils/geo.dart';
import '../../session/models/remote_config.dart';
import '../../tracking/domain/tracking_policy.dart';

/// Outcome of the check "is the phone at the outlet?".
enum GeoResult {
  /// Inside the geofence with a good GPS fix.
  ok,

  /// The phone is farther from the outlet than the geofence radius.
  tooFar,

  /// The GPS fix is less accurate than `geofence.max_accuracy_m`: the distance cannot be trusted.
  accuracyLow,

  /// No position at all (permission, GPS off, indoors).
  noGps,

  /// The outlet has no coordinates: the check cannot be made (the visit is allowed).
  outletWithoutLocation,

  /// `geofence.enforce` is off: the distance is recorded but never blocks.
  notEnforced,
}

class GeoCheck {
  const GeoCheck({required this.result, this.distanceM, required this.radiusM, this.accuracyM, required this.maxAccuracyM, required this.enforced});

  final GeoResult result;

  /// Metres between the phone and the outlet (null when unknown).
  final double? distanceM;

  /// The radius that applies: `partner.geofence_radius_m` or else `config.geofence.radius_m`.
  final int radiusM;
  final double? accuracyM;
  final int maxAccuracyM;
  final bool enforced;

  /// The visit may start without an override.
  bool get allowed => result == GeoResult.ok || result == GeoResult.outletWithoutLocation || result == GeoResult.notEnforced;

  /// Value of `in_geofence` in the `visit_start` payload.
  bool get inGeofence => distanceM == null ? result != GeoResult.noGps : distanceM! <= radiusM;
}

/// Pure geo-verification of a visit start.
class VisitGeofence {
  const VisitGeofence._();

  static GeoCheck evaluate({
    required Fix? fix,
    required double? outletLat,
    required double? outletLng,
    required int? outletRadiusM,
    required GeofenceConfig config,
  }) {
    final radius = outletRadiusM != null && outletRadiusM > 0 ? outletRadiusM : config.radiusMeters;
    GeoCheck make(GeoResult r, {double? distance}) => GeoCheck(
          result: r,
          distanceM: distance,
          radiusM: radius,
          accuracyM: fix?.accuracy,
          maxAccuracyM: config.maxAccuracyMeters,
          enforced: config.enforce,
        );

    final hasOutlet = outletLat != null && outletLng != null && !(outletLat == 0 && outletLng == 0);
    final distance = (fix != null && hasOutlet) ? distanceMeters(fix.lat, fix.lng, outletLat, outletLng) : null;

    if (!config.enforce) return make(GeoResult.notEnforced, distance: distance);
    if (!hasOutlet) return make(GeoResult.outletWithoutLocation);
    if (fix == null) return make(GeoResult.noGps);
    if (fix.accuracy != null && fix.accuracy! > config.maxAccuracyMeters) return make(GeoResult.accuracyLow, distance: distance);
    if (distance! > radius) return make(GeoResult.tooFar, distance: distance);
    return make(GeoResult.ok, distance: distance);
  }
}
