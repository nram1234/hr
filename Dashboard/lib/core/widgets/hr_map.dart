import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../theme/theme.dart';

class HrMapCircle {
  const HrMapCircle({required this.center, required this.radiusM, this.label});
  final LatLng center;
  final double radiusM;
  final String? label;
}

class HrMapPoint {
  const HrMapPoint({required this.at, required this.color, this.tooltip, this.size = 12});
  final LatLng at;
  final Color color;
  final String? tooltip;
  final double size;
}

/// OpenStreetMap tiles (Q13) with geofence circles and check-in points. Not live tracking: points are check-in places.
class HrMap extends StatelessWidget {
  const HrMap({
    super.key,
    required this.center,
    this.zoom = 16,
    this.circles = const [],
    this.points = const [],
    this.labels = const [],
    this.onTap,
    this.semanticLabel,
    this.controller,
    this.fit = const [],
  });

  final LatLng center;
  final double zoom;
  final List<HrMapCircle> circles;
  final List<HrMapPoint> points;
  /// Free-form markers (e.g. branch count bubbles).
  final List<Marker> labels;
  final void Function(LatLng)? onTap;
  final String? semanticLabel;
  final MapController? controller;

  /// When ≥ 2 coordinates are given the camera fits all of them (overrides [center]/[zoom]).
  final List<LatLng> fit;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Semantics(
      label: semanticLabel,
      image: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(HrRadius.md),
        child: FlutterMap(
          // FlutterMap reads initialCenter/zoom once; re-create it when they change (e.g. data arrives after first build).
          key: ValueKey('${center.latitude},${center.longitude},$zoom,${fit.length}'),
          mapController: controller,
          options: MapOptions(
            initialCenter: center,
            initialZoom: zoom,
            initialCameraFit: fit.length < 2
                ? null
                : CameraFit.coordinates(coordinates: fit, padding: const EdgeInsets.all(56), maxZoom: 15),
            onTap: onTap == null ? null : (_, p) => onTap!(p),
            interactionOptions: const InteractionOptions(flags: InteractiveFlag.all & ~InteractiveFlag.rotate),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.nrk.hrapp.dashboard',
            ),
            CircleLayer(circles: [
              for (final ci in circles)
                CircleMarker(
                  point: ci.center,
                  radius: ci.radiusM,
                  useRadiusInMeter: true,
                  color: c.primary.withValues(alpha: 0.14),
                  borderColor: c.primary,
                  borderStrokeWidth: 2,
                ),
            ]),
            MarkerLayer(markers: [
              for (final p in points)
                Marker(
                  point: p.at,
                  width: p.size + 4,
                  height: p.size + 4,
                  child: Tooltip(
                    message: p.tooltip ?? '',
                    child: Container(
                      decoration: BoxDecoration(
                        color: p.color,
                        shape: BoxShape.circle,
                        border: Border.all(color: c.bgSurface, width: 2),
                      ),
                    ),
                  ),
                ),
              ...labels,
            ]),
            SimpleAttributionLayer.singleLink(text: '© OpenStreetMap'),
          ],
        ),
      ),
    );
  }
}
