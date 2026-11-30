import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_provider.dart';
import '../../../core/utils/formatters.dart';
import '../../session/providers/session_provider.dart';
import '../providers/route_providers.dart';
import '../widgets/status_ui.dart';

/// The route on an OpenStreetMap map: numbered pins coloured by status and the salesman's position.
class RouteMapScreen extends ConsumerStatefulWidget {
  const RouteMapScreen({super.key});

  @override
  ConsumerState<RouteMapScreen> createState() => _RouteMapScreenState();
}

class _RouteMapScreenState extends ConsumerState<RouteMapScreen> {
  final _controller = MapController();
  int? _selected;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => ref.read(positionProvider.notifier).refresh());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = ref.watch(localeProvider).languageCode;
    final map = ref.watch(configProvider).map;
    final stops = (ref.watch(routeStopsProvider).value ?? const <RouteStop>[]).where((s) => s.partner.hasLocation).toList();
    final fix = ref.watch(positionProvider);
    final me = fix == null ? null : LatLng(fix.lat, fix.lng);
    final points = [for (final s in stops) LatLng(s.partner.latitude!, s.partner.longitude!), ?me];
    final selected = stops.where((s) => s.partner.id == _selected).firstOrNull;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.routeMap, style: const TextStyle(fontWeight: FontWeight.w800))),
      floatingActionButton: me == null
          ? null
          : FloatingActionButton.small(
              onPressed: () => _controller.move(me, 15),
              child: const Icon(Icons.my_location),
            ),
      body: Stack(children: [
        FlutterMap(
          mapController: _controller,
          options: MapOptions(
            initialCenter: points.isEmpty ? const LatLng(25.2048, 55.2708) : points.first,
            initialZoom: 11,
            initialCameraFit: points.length > 1
                ? CameraFit.bounds(bounds: LatLngBounds.fromPoints(points), padding: const EdgeInsets.fromLTRB(48, 48, 48, 120), maxZoom: 16)
                : null,
            onTap: (_, _) => setState(() => _selected = null),
          ),
          children: [
            TileLayer(urlTemplate: map.tileUrl, userAgentPackageName: 'com.example.vansales'),
            if (stops.length > 1)
              PolylineLayer(polylines: [
                Polyline(points: [for (final s in stops) LatLng(s.partner.latitude!, s.partner.longitude!)], strokeWidth: 3, color: theme.colorScheme.primary.withValues(alpha: 0.45), pattern: StrokePattern.dashed(segments: const [8, 6])),
              ]),
            MarkerLayer(markers: [
              for (final s in stops)
                Marker(
                  point: LatLng(s.partner.latitude!, s.partner.longitude!),
                  width: 44,
                  height: 52,
                  alignment: Alignment.topCenter,
                  child: GestureDetector(
                    onTap: () => setState(() => _selected = s.partner.id),
                    child: _Pin(number: s.sequence, color: s.status.color, selected: s.partner.id == _selected, done: s.status.name == 'visited'),
                  ),
                ),
              if (me != null)
                Marker(
                  point: me,
                  width: 30,
                  height: 30,
                  child: Container(
                    decoration: BoxDecoration(color: const Color(0xFF2563EB), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3), boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6)]),
                  ),
                ),
            ]),
            RichAttributionWidget(attributions: [TextSourceAttribution(map.attribution)]),
          ],
        ),
        if (selected != null)
          Positioned(
            left: 12,
            right: 12,
            bottom: 12,
            child: Card(
              elevation: 4,
              child: ListTile(
                contentPadding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                leading: CircleAvatar(backgroundColor: selected.status.color, child: Text('${selected.sequence}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800))),
                title: Text(selected.partner.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                subtitle: Text([selected.status.label(l10n), if (selected.distanceM != null) Fmt.distanceKm(selected.distanceM! / 1000, l10n, locale)].join(' · ')),
                trailing: FilledButton(onPressed: () => context.push('/outlet/${selected.partner.id}'), child: Text(l10n.open)),
              ),
            ),
          ),
      ]),
    );
  }
}

class _Pin extends StatelessWidget {
  const _Pin({required this.number, required this.color, required this.selected, required this.done});
  final int number;
  final Color color;
  final bool selected;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: selected ? 40 : 34,
        height: selected ? 40 : 34,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2.5), boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 5, offset: Offset(0, 2))]),
        child: done ? const Icon(Icons.check, color: Colors.white, size: 20) : Text('$number', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
      ),
      CustomPaint(size: const Size(12, 8), painter: _Tip(color)),
    ]);
  }
}

class _Tip extends CustomPainter {
  _Tip(this.color);
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final path = ui.Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _Tip old) => old.color != color;
}
