import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/providers.dart';
import '../../../core/service_providers.dart';
import '../../../core/services/location_service.dart';
import '../../../core/utils/launchers.dart';
import '../../../core/widgets/big_button.dart';
import '../../../core/widgets/pills.dart';
import '../../../core/widgets/snack.dart';
import '../../../core/widgets/state_views.dart';
import '../../master/models/partner.dart';
import '../../route/providers/route_providers.dart';
import '../../session/providers/session_provider.dart';
import '../../tracking/domain/tracking_policy.dart';
import '../domain/geofence_check.dart';

/// Geo-verification of a visit start. Inside the outlet geofence (with a good GPS fix) the visit starts at once; otherwise
/// the screen explains why it is blocked, offers "Retry" and, when the company allows it, a supervisor override with a
/// mandatory reason that is recorded with the visit.
class VisitCheckScreen extends ConsumerStatefulWidget {
  const VisitCheckScreen({super.key, required this.partnerId});

  final int partnerId;

  @override
  ConsumerState<VisitCheckScreen> createState() => _VisitCheckScreenState();
}

class _VisitCheckScreenState extends ConsumerState<VisitCheckScreen> {
  bool _checking = true;
  bool _starting = false;
  GeoCheck? _check;
  Fix? _fix;
  LocationAccess _access = LocationAccess.whileInUse;
  final _reason = TextEditingController();
  bool _showOverride = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _run());
  }

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _run() async {
    setState(() => _checking = true);
    final partner = await ref.read(masterRepositoryProvider).getPartner(widget.partnerId);
    if (partner == null || !mounted) return;
    final source = ref.read(locationSourceProvider);
    var access = await source.access();
    if (access == LocationAccess.notDetermined) access = await source.requestWhenInUse();
    final fix = (access == LocationAccess.whileInUse || access == LocationAccess.always) ? await ref.read(positionProvider.notifier).refresh() : null;
    final config = ref.read(configProvider);
    final check = VisitGeofence.evaluate(
      fix: fix,
      outletLat: partner.latitude,
      outletLng: partner.longitude,
      outletRadiusM: partner.geofenceRadiusM,
      config: config.geofence,
    );
    if (!mounted) return;
    setState(() {
      _access = access;
      _fix = fix;
      _check = check;
      _checking = false;
    });
    if (check.allowed) await _start(partner, check, fix);
  }

  Future<void> _start(Partner partner, GeoCheck check, Fix? fix, {String? overrideReason}) async {
    if (_starting) return;
    setState(() => _starting = true);
    try {
      final plan = ref.read(planProvider).value ?? const [];
      final planned = plan.any((e) => e.partner.id == partner.id);
      await ref.read(visitServiceProvider).start(
            partner: partner,
            planned: planned,
            lat: fix?.lat,
            lng: fix?.lng,
            accuracy: fix?.accuracy,
            distanceM: check.distanceM,
            inGeofence: overrideReason == null ? check.inGeofence : false,
            overrideReason: overrideReason,
          );
      ref.read(syncControllerProvider).requestSoon();
      if (mounted) context.pop(true);
    } catch (_) {
      if (mounted) {
        setState(() => _starting = false);
        showSnack(context, context.l10n.somethingWentWrong, error: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final partner = ref.watch(partnerProvider(widget.partnerId)).value;
    final config = ref.watch(configProvider);
    final open = ref.watch(openVisitProvider).value;
    final check = _check;

    Widget body;
    if (partner == null) {
      body = const LoadingView();
    } else if (open != null && open.partnerId != partner.id) {
      body = EmptyState(
        icon: Icons.directions_walk,
        title: l10n.visitAlreadyOpenTitle,
        message: l10n.visitAlreadyOpenMessage(open.partnerName),
        action: FilledButton(onPressed: () => context.pushReplacement('/outlet/${open.partnerId}'), child: Text(l10n.openVisit)),
      );
    } else if (_checking || check == null || check.allowed) {
      body = Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const SizedBox(width: 56, height: 56, child: CircularProgressIndicator(strokeWidth: 5)),
          const SizedBox(height: 24),
          Text(_starting ? l10n.startingVisit : l10n.checkingLocation, style: theme.textTheme.titleMedium),
        ]),
      );
    } else {
      body = _Blocked(
        check: check,
        fix: _fix,
        access: _access,
        partner: partner,
        reason: _reason,
        showOverride: _showOverride,
        allowOverride: config.geofence.allowOverrideReason,
        busy: _starting,
        onRetry: _run,
        onToggleOverride: () => setState(() => _showOverride = !_showOverride),
        onOverride: () {
          final text = _reason.text.trim();
          if (text.length < 3) {
            showSnack(context, l10n.overrideReasonRequired, error: true);
            return;
          }
          _start(partner, check, _fix, overrideReason: text);
        },
      );
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.startVisit, style: const TextStyle(fontWeight: FontWeight.w800))),
      body: SafeArea(child: body),
    );
  }
}

class _Blocked extends StatelessWidget {
  const _Blocked({
    required this.check,
    required this.fix,
    required this.access,
    required this.partner,
    required this.reason,
    required this.showOverride,
    required this.allowOverride,
    required this.busy,
    required this.onRetry,
    required this.onToggleOverride,
    required this.onOverride,
  });

  final GeoCheck check;
  final Fix? fix;
  final LocationAccess access;
  final Partner partner;
  final TextEditingController reason;
  final bool showOverride;
  final bool allowOverride;
  final bool busy;
  final VoidCallback onRetry;
  final VoidCallback onToggleOverride;
  final VoidCallback onOverride;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    String dist(double m) => m >= 1000 ? l10n.distanceKilometers((m / 1000).toStringAsFixed(1)) : l10n.distanceMeters('${m.round()}');
    final noPermission = access == LocationAccess.denied || access == LocationAccess.deniedForever || access == LocationAccess.serviceDisabled;
    final (IconData icon, String title, String message) = switch (check.result) {
      GeoResult.tooFar => (Icons.wrong_location_outlined, l10n.geoTooFarTitle, l10n.geoTooFarMessage(partner.name)),
      GeoResult.accuracyLow => (Icons.gps_not_fixed, l10n.geoAccuracyTitle, l10n.geoAccuracyMessage('${(check.accuracyM ?? 0).round()}', '${check.maxAccuracyM}')),
      _ => (Icons.location_off_outlined, l10n.geoNoGpsTitle, noPermission ? l10n.geoNoPermissionMessage : l10n.geoNoGpsMessage),
    };
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 8),
        Center(
          child: Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(color: scheme.errorContainer, shape: BoxShape.circle),
            child: Icon(icon, size: 48, color: scheme.onErrorContainer),
          ),
        ),
        const SizedBox(height: 20),
        Text(title, textAlign: TextAlign.center, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        Text(message, textAlign: TextAlign.center, style: theme.textTheme.bodyLarge?.copyWith(color: scheme.onSurfaceVariant)),
        if (check.distanceM != null) ...[
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              child: Row(children: [
                Expanded(
                  child: Column(children: [
                    Text(dist(check.distanceM!), style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900, color: scheme.error)),
                    Text(l10n.geoDistanceAway, style: theme.textTheme.bodySmall),
                  ]),
                ),
                Container(width: 1, height: 44, color: scheme.outlineVariant),
                Expanded(
                  child: Column(children: [
                    Text(dist(check.radiusM.toDouble()), style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
                    Text(l10n.geoAllowedRadius, style: theme.textTheme.bodySmall),
                  ]),
                ),
              ]),
            ),
          ),
        ],
        if (fix?.accuracy != null) ...[
          const SizedBox(height: 8),
          Center(child: StatusPill(label: l10n.geoAccuracyValue('${fix!.accuracy!.round()}'), color: scheme.onSurfaceVariant, icon: Icons.gps_fixed)),
        ],
        const SizedBox(height: 24),
        BigButton(label: l10n.retry, icon: Icons.refresh, onPressed: busy ? null : onRetry),
        if (partner.hasLocation) ...[
          const SizedBox(height: 10),
          BigButton(label: l10n.navigate, icon: Icons.navigation_outlined, outlined: true, height: 56, onPressed: () => Launchers.googleMaps(partner.latitude!, partner.longitude!)),
        ],
        if (noPermission) ...[
          const SizedBox(height: 10),
          BigButton(label: l10n.openSettings, icon: Icons.settings_outlined, outlined: true, height: 56, onPressed: () => Launchers.url('app-settings:')),
        ],
        if (allowOverride) ...[
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 8),
          TextButton.icon(onPressed: onToggleOverride, icon: Icon(showOverride ? Icons.expand_less : Icons.admin_panel_settings_outlined), label: Text(l10n.supervisorOverride)),
          if (showOverride) ...[
            NoticeBanner(message: l10n.overrideExplain, kind: NoticeKind.warning, icon: Icons.warning_amber_rounded),
            const SizedBox(height: 12),
            TextField(
              controller: reason,
              minLines: 2,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(labelText: l10n.overrideReason, hintText: l10n.overrideReasonHint),
            ),
            const SizedBox(height: 12),
            BigButton(label: l10n.startWithOverride, icon: Icons.verified_user_outlined, color: const Color(0xFFD97706), height: 58, busy: busy, onPressed: onOverride),
          ],
        ],
      ],
    );
  }

}
