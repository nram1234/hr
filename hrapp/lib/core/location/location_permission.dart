import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

enum LocationAccess { granted, denied, deniedForever, serviceOff }

/// OS "while using the app" location permission. Only ever requested after the user accepts the
/// LocationConsent explainer, or when they press check-in. Never background permission.
abstract interface class LocationPermissionGateway {
  Future<LocationAccess> current();
  Future<LocationAccess> request();
  Future<void> openSettings();
}

class GeolocatorPermissionGateway implements LocationPermissionGateway {
  const GeolocatorPermissionGateway();

  static LocationAccess _map(LocationPermission p) => switch (p) {
    LocationPermission.always || LocationPermission.whileInUse => LocationAccess.granted,
    LocationPermission.deniedForever => LocationAccess.deniedForever,
    LocationPermission.denied || LocationPermission.unableToDetermine => LocationAccess.denied,
  };

  @override
  Future<LocationAccess> current() async {
    if (!await Geolocator.isLocationServiceEnabled()) return LocationAccess.serviceOff;
    return _map(await Geolocator.checkPermission());
  }

  @override
  Future<LocationAccess> request() async {
    final now = await Geolocator.checkPermission();
    if (now == LocationPermission.deniedForever) return LocationAccess.deniedForever;
    return _map(now == LocationPermission.denied ? await Geolocator.requestPermission() : now);
  }

  @override
  Future<void> openSettings() async => Geolocator.openAppSettings();
}

final locationPermissionProvider = Provider<LocationPermissionGateway>((ref) => const GeolocatorPermissionGateway());
