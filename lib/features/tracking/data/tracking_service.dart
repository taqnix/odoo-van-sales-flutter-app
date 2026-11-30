import 'dart:async';

import 'package:battery_plus/battery_plus.dart';
import 'package:flutter/foundation.dart';

import '../../../core/constants/app_config.dart';
import '../../../core/services/connectivity_service.dart';
import '../../../core/services/location_service.dart';
import '../../session/models/remote_config.dart';
import '../domain/tracking_policy.dart';
import 'tracking_repository.dart';
import 'tracking_uploader.dart';

/// Battery level and charging state (replaceable in tests).
abstract class BatteryReader {
  Future<({int? level, bool charging})> read();
}

class PluginBatteryReader implements BatteryReader {
  final Battery _battery = Battery();

  @override
  Future<({int? level, bool charging})> read() async {
    try {
      final level = await _battery.batteryLevel;
      final state = await _battery.batteryState;
      return (level: level < 0 ? null : level, charging: state == BatteryState.charging || state == BatteryState.full);
    } catch (_) {
      return (level: null, charging: false);
    }
  }
}

/// Why the tracking service is idle.
enum TrackingIdleReason { none, off, outsideHours, noVisit, noPermission, serviceDisabled, signedOut }

class TrackingState {
  const TrackingState({
    this.running = false,
    this.recording = false,
    this.access = LocationAccess.notDetermined,
    this.lastFix,
    this.battery,
    this.charging = false,
    this.lowBattery = false,
    this.idleReason = TrackingIdleReason.off,
    this.lastRecordedAt,
    this.lastError,
  });

  /// The location stream is active.
  final bool running;

  /// Points are being stored for the server (tracking mode allows it right now).
  final bool recording;
  final LocationAccess access;
  final Fix? lastFix;
  final int? battery;
  final bool charging;
  final bool lowBattery;
  final TrackingIdleReason idleReason;
  final DateTime? lastRecordedAt;
  final String? lastError;

  TrackingState copyWith({
    bool? running,
    bool? recording,
    LocationAccess? access,
    Fix? lastFix,
    int? battery,
    bool? charging,
    bool? lowBattery,
    TrackingIdleReason? idleReason,
    DateTime? lastRecordedAt,
    String? lastError,
    bool clearError = false,
  }) =>
      TrackingState(
        running: running ?? this.running,
        recording: recording ?? this.recording,
        access: access ?? this.access,
        lastFix: lastFix ?? this.lastFix,
        battery: battery ?? this.battery,
        charging: charging ?? this.charging,
        lowBattery: lowBattery ?? this.lowBattery,
        idleReason: idleReason ?? this.idleReason,
        lastRecordedAt: lastRecordedAt ?? this.lastRecordedAt,
        lastError: clearError ? null : (lastError ?? this.lastError),
      );
}

/// Background GPS tracking (breadcrumbs).
///
/// * runs the position stream while `config.tracking` allows it (mode, work hours, open visit, day opened);
/// * stores a point per adaptive interval (half the frequency on a low battery) in the Drift queue and flushes the queue
///   in batches to `POST /tracking/batch`; offline the queue just grows (capped) and is sent later.
class TrackingService {
  TrackingService({
    required this.location,
    required this.repo,
    required this.uploader,
    required this.connectivity,
    BatteryReader? battery,
    required this.notificationTitle,
    required this.notificationText,
    this.onFix,
    DateTime Function()? clock,
  })  : battery = battery ?? PluginBatteryReader(),
        _clock = clock ?? DateTime.now;

  final LocationSource location;
  final TrackingRepository repo;
  final TrackingUploader uploader;
  final ConnectivityService connectivity;
  final BatteryReader battery;

  /// Text of the Android foreground-service notification.
  final String Function() notificationTitle;
  final String Function() notificationText;
  final DateTime Function() _clock;

  /// Called with every fix (the app keeps the last position for background syncs).
  final void Function(Fix fix)? onFix;

  final _states = StreamController<TrackingState>.broadcast();

  TrackingConfig _tracking = const TrackingConfig();
  bool _visiting = false;
  bool _dayOpen = false;
  bool _signedIn = false;

  TrackingState _state = const TrackingState();
  StreamSubscription<Fix>? _sub;
  String? _streamKey;
  Timer? _timer;
  Fix? _lastRecorded;
  DateTime? _lastFlush;
  bool _disposed = false;

  TrackingState get state => _state;
  Stream<TrackingState> get states => _states.stream;

  void _emit(TrackingState s) {
    _state = s;
    if (!_disposed && !_states.isClosed) _states.add(s);
  }

  /// Call whenever the configuration, the visit / day state or the sign-in state change.
  Future<void> update({required bool signedIn, required TrackingConfig tracking, required bool visiting, bool dayOpen = false}) async {
    _signedIn = signedIn;
    _tracking = tracking;
    _visiting = visiting;
    _dayOpen = dayOpen;
    await _reconcile();
  }

  Future<void> _reconcile() async {
    if (_disposed) return;
    final now = _clock();
    final policy = TrackingPolicy(_tracking);
    final wantRecord = _signedIn && policy.shouldRun(visiting: _visiting, dayOpen: _dayOpen, now: now);

    if (!wantRecord) {
      await _stop(reason: !_signedIn
          ? TrackingIdleReason.signedOut
          : _tracking.mode == TrackingMode.off
              ? TrackingIdleReason.off
              : _tracking.mode == TrackingMode.onJob
                  ? TrackingIdleReason.noVisit
                  : TrackingIdleReason.outsideHours);
      return;
    }

    final access = await location.access();
    if (access != LocationAccess.whileInUse && access != LocationAccess.always) {
      await _stop(
        reason: access == LocationAccess.serviceDisabled ? TrackingIdleReason.serviceDisabled : TrackingIdleReason.noPermission,
        access: access,
      );
      return;
    }

    final streamConfig = LocationStreamConfig(
      distanceFilterMeters: _tracking.distanceFilterMeters,
      interval: Duration(seconds: _tracking.intervalMovingSeconds),
      notificationTitle: notificationTitle(),
      notificationText: notificationText(),
      background: wantRecord,
    );
    final key = '${streamConfig.distanceFilterMeters}|${streamConfig.interval.inSeconds}|${streamConfig.background}';
    if (_sub == null || _streamKey != key) {
      await _sub?.cancel();
      _streamKey = key;
      _sub = location.positionStream(streamConfig).listen(
            _onFix,
            onError: (Object e) {
              debugPrint('[tracking] location error: $e');
              _emit(_state.copyWith(lastError: e.toString()));
            },
          );
    }
    _timer ??= Timer.periodic(const Duration(seconds: 15), (_) => _tick());
    _emit(_state.copyWith(running: true, recording: wantRecord, access: access, idleReason: TrackingIdleReason.none, clearError: true));
  }

  Future<void> _stop({required TrackingIdleReason reason, LocationAccess? access}) async {
    await _sub?.cancel();
    _sub = null;
    _streamKey = null;
    _timer?.cancel();
    _timer = null;
    _lastRecorded = null;
    _emit(_state.copyWith(running: false, recording: false, idleReason: reason, access: access ?? _state.access));
  }

  Future<void> _onFix(Fix fix) async {
    if (_disposed) return;
    _emit(_state.copyWith(lastFix: fix));
    onFix?.call(fix);
    if (_state.recording) await _maybeRecord(fix);
  }

  Future<void> _maybeRecord(Fix fix, {bool force = false}) async {
    final bat = await battery.read();
    final policy = TrackingPolicy(_tracking);
    if (!force && !policy.shouldRecord(last: _lastRecorded, fix: fix, batteryPercent: bat.level, charging: bat.charging)) {
      _emit(_state.copyWith(battery: bat.level, charging: bat.charging, lowBattery: policy.isLowBattery(batteryPercent: bat.level, charging: bat.charging)));
      return;
    }
    final moving = policy.isMoving(fix, _lastRecorded);
    await repo.add(
      lat: fix.lat,
      lng: fix.lng,
      accuracy: fix.accuracy,
      speed: fix.speed,
      heading: fix.heading,
      altitude: fix.altitude,
      battery: bat.level,
      charging: bat.charging,
      network: connectivity.kind.apiName,
      moving: moving,
      recordedAt: fix.time,
    );
    _lastRecorded = fix;
    _emit(_state.copyWith(
      lastRecordedAt: _clock().toUtc(),
      battery: bat.level,
      charging: bat.charging,
      lowBattery: policy.isLowBattery(batteryPercent: bat.level, charging: bat.charging),
    ));
    await _maybeFlush();
  }

  /// Every 15 s: idle heartbeat points, work-hour boundaries and the periodic flush.
  Future<void> _tick() async {
    if (_disposed) return;
    final policy = TrackingPolicy(_tracking);
    final shouldRecord = _signedIn && policy.shouldRun(visiting: _visiting, dayOpen: _dayOpen, now: _clock());
    if (shouldRecord != _state.recording) {
      await _reconcile();
    }
    if (_state.recording) {
      final last = _lastRecorded;
      final bat = await battery.read();
      final idle = policy.intervalFor(moving: false, batteryPercent: bat.level, charging: bat.charging);
      if (last == null || _clock().toUtc().difference(last.time) >= idle) {
        // The phone is still: no new fixes arrive. Store a heartbeat from the latest position.
        final fix = await location.currentFix(timeout: const Duration(seconds: 3));
        if (fix != null) {
          final stamped = Fix(
            lat: fix.lat,
            lng: fix.lng,
            accuracy: fix.accuracy,
            speed: fix.speed,
            heading: fix.heading,
            altitude: fix.altitude,
            time: _clock().toUtc(),
          );
          await _maybeRecord(stamped);
        }
      }
    }
    await _maybeFlush();
  }

  Future<void> _maybeFlush({bool force = false}) async {
    if (!connectivity.isOnline) return;
    final now = _clock();
    final count = await repo.count();
    if (count == 0) return;
    final due = _lastFlush == null || now.difference(_lastFlush!) >= const Duration(seconds: 60);
    if (!force && count < _tracking.batchSize && !due) return;
    _lastFlush = now;
    final result = await uploader.flush(batchSize: _tracking.batchSize);
    _emit(_state.copyWith(lastError: result.error));
  }

  /// Manual "Send now" in the diagnostics screen.
  Future<FlushResult> sendNow() async {
    final result = await uploader.flush(batchSize: _tracking.batchSize);
    _emit(_state.copyWith(lastError: result.error, clearError: result.error == null));
    return result;
  }

  /// Refreshes the permission shown in the diagnostics screen.
  Future<void> refreshAccess() async {
    final a = await location.access();
    final bat = await battery.read();
    _emit(_state.copyWith(access: a, battery: bat.level, charging: bat.charging));
  }

  Future<void> dispose() async {
    _disposed = true;
    _timer?.cancel();
    await _sub?.cancel();
    await _states.close();
  }

  /// Tracking cap check helper for tests.
  @visibleForTesting
  Future<void> debugFeed(Fix fix) => _onFix(fix);

  @visibleForTesting
  int get debugQueueCap => AppConfig.trackingQueueCap;
}
