import 'package:flutter_test/flutter_test.dart';
import 'package:taqnix_van_sales_app/features/session/models/remote_config.dart';
import 'package:taqnix_van_sales_app/features/tracking/domain/tracking_policy.dart';
import 'package:taqnix_van_sales_app/features/visits/domain/geofence_check.dart';

Fix fix(double lat, double lng, {double? accuracy = 10}) => Fix(lat: lat, lng: lng, accuracy: accuracy, time: DateTime.utc(2026, 10, 26, 9));

const config = GeofenceConfig(enforce: true, radiusMeters: 100, maxAccuracyMeters: 50, allowOverrideReason: true);

GeoCheck check(Fix? f, {double? lat = 25.2048, double? lng = 55.2708, int? radius, GeofenceConfig cfg = config}) =>
    VisitGeofence.evaluate(fix: f, outletLat: lat, outletLng: lng, outletRadiusM: radius, config: cfg);

void main() {
  test('inside the radius with a good fix is allowed', () {
    final c = check(fix(25.2050, 55.2708));
    expect(c.result, GeoResult.ok);
    expect(c.allowed, isTrue);
    expect(c.inGeofence, isTrue);
    expect(c.distanceM, lessThan(50));
  });

  test('outside the radius is blocked and reports the distance', () {
    final c = check(fix(25.2148, 55.2708)); // about 1.1 km north
    expect(c.result, GeoResult.tooFar);
    expect(c.allowed, isFalse);
    expect(c.inGeofence, isFalse);
    expect(c.distanceM, closeTo(1112, 20));
  });

  test('the outlet radius wins over the company radius', () {
    final f = fix(25.2048, 55.2718); // about 100.5 m east
    expect(check(f).result, GeoResult.tooFar);
    expect(check(f, radius: 150).result, GeoResult.ok);
    expect(check(f, radius: 150).radiusM, 150);
    expect(check(f, radius: null).radiusM, 100);
  });

  test('a fix less accurate than max_accuracy_m cannot be trusted even inside the radius', () {
    final c = check(fix(25.2048, 55.2708, accuracy: 51));
    expect(c.result, GeoResult.accuracyLow);
    expect(c.allowed, isFalse);
    expect(check(fix(25.2048, 55.2708, accuracy: 50)).result, GeoResult.ok);
  });

  test('no position at all blocks (and the override path stays available)', () {
    final c = check(null);
    expect(c.result, GeoResult.noGps);
    expect(c.allowed, isFalse);
    expect(c.inGeofence, isFalse);
  });

  test('an outlet without coordinates cannot be verified and is allowed', () {
    expect(check(fix(1, 1), lat: null, lng: null).result, GeoResult.outletWithoutLocation);
    expect(check(fix(1, 1), lat: 0, lng: 0).allowed, isTrue);
  });

  test('when the company does not enforce the geofence the distance is recorded but never blocks', () {
    final c = check(fix(25.30, 55.40), cfg: const GeofenceConfig(enforce: false));
    expect(c.allowed, isTrue);
    expect(c.distanceM, greaterThan(1000));
    expect(c.inGeofence, isFalse);
  });
}
