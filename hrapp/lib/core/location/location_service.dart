import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../failures/failure.dart';
import 'location_permission.dart';

/// One location reading taken when the user pressed check-in / check-out.
@immutable
class LocationFix {
  const LocationFix({
    required this.lat,
    required this.lng,
    required this.accuracyM,
    required this.isMocked,
    required this.capturedAt,
  });

  final double lat;
  final double lng;

  /// Radius (m) of 68 % confidence reported by the OS.
  final double accuracyM;

  /// Android "mock location" flag (always false on iOS < 15 where it isn't reported).
  /// The server rejects mocked fixes; the client only forwards the flag.
  final bool isMocked;
  final DateTime capturedAt;
}

/// Reads the current position — implemented over geolocator; faked in tests.
typedef PositionReader = Future<Position> Function(Duration timeLimit);

Future<Position> _geolocatorRead(Duration timeLimit) => Geolocator.getCurrentPosition(
  locationSettings: defaultTargetPlatform == TargetPlatform.android
      ? AndroidSettings(timeLimit: timeLimit) // accuracy defaults to best
      : AppleSettings(timeLimit: timeLimit),
);

/// On-demand location (privacy rule: **one read per button press — never a stream, never in the background**).
///
/// Failure codes (`DeviceFailure`): `location_service_off`, `location_permission_denied`,
/// `location_permission_denied_forever`, `gps_timeout`.
class LocationService {
  LocationService({
    required LocationPermissionGateway permission,
    PositionReader? read,
    this.timeLimit = const Duration(seconds: 15),
  }) : _permission = permission,
       _read = read ?? _geolocatorRead;

  final LocationPermissionGateway _permission;
  final PositionReader _read;
  final Duration timeLimit;

  Future<Result<LocationFix>> readOnce() async {
    var access = await _permission.current();
    if (access == LocationAccess.serviceOff) return const Err(DeviceFailure('location_service_off'));
    if (access == LocationAccess.denied) access = await _permission.request();
    switch (access) {
      case LocationAccess.granted:
        break;
      case LocationAccess.serviceOff:
        return const Err(DeviceFailure('location_service_off'));
      case LocationAccess.denied:
        return const Err(DeviceFailure('location_permission_denied'));
      case LocationAccess.deniedForever:
        return const Err(DeviceFailure('location_permission_denied_forever'));
    }
    try {
      final p = await _read(timeLimit);
      return Ok(
        LocationFix(
          lat: p.latitude,
          lng: p.longitude,
          accuracyM: p.accuracy,
          isMocked: p.isMocked,
          capturedAt: p.timestamp.toUtc(),
        ),
      );
    } on TimeoutException {
      return const Err(DeviceFailure('gps_timeout'));
    } on LocationServiceDisabledException {
      return const Err(DeviceFailure('location_service_off'));
    } on PermissionDeniedException {
      return const Err(DeviceFailure('location_permission_denied'));
    }
  }
}

final locationServiceProvider = Provider<LocationService>(
  (ref) => LocationService(permission: ref.watch(locationPermissionProvider)),
);
