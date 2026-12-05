import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hrapp/core/failures/failure.dart';
import 'package:hrapp/core/location/location_permission.dart';
import 'package:hrapp/core/location/location_service.dart';

class FakeGate implements LocationPermissionGateway {
  FakeGate(this.now, [this.afterRequest]);
  LocationAccess now;
  LocationAccess? afterRequest;
  int requests = 0;

  @override
  Future<LocationAccess> current() async => now;

  @override
  Future<LocationAccess> request() async {
    requests++;
    return afterRequest ?? now;
  }

  @override
  Future<void> openSettings() async {}
}

Position pos({double acc = 8, bool mocked = false}) => Position(
  latitude: 30.0275,
  longitude: 31.4913,
  timestamp: DateTime.utc(2026, 12, 3, 6, 42),
  accuracy: acc,
  altitude: 0,
  altitudeAccuracy: 0,
  heading: 0,
  headingAccuracy: 0,
  speed: 0,
  speedAccuracy: 0,
  isMocked: mocked,
);

void main() {
  test('granted → one read with accuracy and mock flag', () async {
    var reads = 0;
    final s = LocationService(
      permission: FakeGate(LocationAccess.granted),
      read: (limit) async {
        reads++;
        expect(limit, const Duration(seconds: 15));
        return pos(acc: 12.5, mocked: true);
      },
    );
    final fix = (await s.readOnce()).valueOrNull!;
    expect(reads, 1);
    expect(fix.lat, 30.0275);
    expect(fix.accuracyM, 12.5);
    expect(fix.isMocked, isTrue);
    expect(fix.capturedAt, DateTime.utc(2026, 12, 3, 6, 42));
  });

  test('denied → asks once; granted after asking → reads', () async {
    final gate = FakeGate(LocationAccess.denied, LocationAccess.granted);
    final s = LocationService(permission: gate, read: (_) async => pos());
    expect((await s.readOnce()).isOk, isTrue);
    expect(gate.requests, 1);
  });

  test('permission / service failures map to device codes', () async {
    Future<String?> code(LocationAccess now, [LocationAccess? after]) async => (await LocationService(
      permission: FakeGate(now, after),
      read: (_) async => pos(),
    ).readOnce()).failureOrNull?.code;
    expect(await code(LocationAccess.serviceOff), 'location_service_off');
    expect(await code(LocationAccess.denied), 'location_permission_denied');
    expect(await code(LocationAccess.deniedForever), 'location_permission_denied_forever');
    expect(await code(LocationAccess.denied, LocationAccess.deniedForever), 'location_permission_denied_forever');
  });

  test('no fix in time → gps_timeout; GPS switched off mid-read → service off', () async {
    final slow = LocationService(
      permission: FakeGate(LocationAccess.granted),
      read: (_) async => throw TimeoutException('no fix'),
    );
    expect((await slow.readOnce()).failureOrNull, isA<DeviceFailure>());
    expect((await slow.readOnce()).failureOrNull!.code, 'gps_timeout');
    final off = LocationService(
      permission: FakeGate(LocationAccess.granted),
      read: (_) async => throw const LocationServiceDisabledException(),
    );
    expect((await off.readOnce()).failureOrNull!.code, 'location_service_off');
  });
}
