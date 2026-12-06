import 'dart:math';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/core/device/device_identity.dart';
import 'package:hrapp/core/location/location_service.dart';
import 'package:hrapp/features/attendance/data/attendance_repository.dart';
import 'package:hrapp/features/attendance/domain/today.dart';
import 'package:hrapp/features/attendance/presentation/home/home_page.dart';

void main() {
  group('dayMode (mirrors employee_day_mode)', () {
    // Live seed: hybrid, thu/tue remote, others office.
    const hybrid = {'sun': 'office', 'mon': 'office', 'tue': 'remote', 'wed': 'office', 'thu': 'remote'};
    test('fixed work types', () {
      expect(dayMode('remote', null, DateTime.utc(2026, 12, 6)), DayMode.remote);
      expect(dayMode('field', null, DateTime.utc(2026, 12, 6)), DayMode.field);
      expect(dayMode('office', null, DateTime.utc(2026, 12, 6)), DayMode.office);
      expect(dayMode(null, null, DateTime.utc(2026, 12, 6)), DayMode.office);
    });
    test('hybrid by weekday', () {
      expect(dayMode('hybrid', hybrid, DateTime.utc(2026, 12, 6)), DayMode.office); // Sunday
      expect(dayMode('hybrid', hybrid, DateTime.utc(2026, 12, 8)), DayMode.remote); // Tuesday
      expect(dayMode('hybrid', hybrid, DateTime.utc(2026, 12, 10)), DayMode.remote); // Thursday
      expect(dayMode('hybrid', hybrid, DateTime.utc(2026, 12, 5)), DayMode.office); // Saturday, unset
      expect(dayMode('hybrid', {'sat': 'field'}, DateTime.utc(2026, 12, 5)), DayMode.field);
    });
  });

  test('distanceM ≈ 111 km per degree of latitude', () {
    expect(distanceM(30, 31, 31, 31), closeTo(111195, 50));
    expect(distanceM(30.02, 31.45, 30.02, 31.45), 0);
  });

  group('assess', () {
    const hq = WorkSite(id: 'hq', nameAr: 'المقر', lat: 30.0, lng: 31.0, radiusM: 100);
    const branch = WorkSite(
      id: 'br',
      nameAr: 'فرع',
      lat: 30.01,
      lng: 31.0,
      radiusM: 300,
      accuracyLimitM: 20,
      policy: OutOfZonePolicy.reject,
    );
    const defaults = GeofenceDefaults();
    // ~ 55 m north of HQ
    test('inside the nearest circle', () {
      final a = assess(
        lat: 30.0005,
        lng: 31.0,
        accuracyM: 10,
        sites: [hq, branch],
        mode: DayMode.office,
        defaults: defaults,
      );
      expect(a.site?.id, 'hq');
      expect(a.inside, isTrue);
      expect(a.distanceM, closeTo(56, 1));
      expect(a.accuracyOk, isTrue);
      expect(a.policy, OutOfZonePolicy.exception);
    });
    test('nearest by edge distance; site overrides accuracy + policy', () {
      final a = assess(
        lat: 30.008,
        lng: 31.0,
        accuracyM: 30,
        sites: [hq, branch],
        mode: DayMode.office,
        defaults: defaults,
      );
      expect(a.site?.id, 'br');
      expect(a.inside, isTrue);
      expect(a.accuracyLimitM, 20);
      expect(a.accuracyOk, isFalse);
      expect(a.policy, OutOfZonePolicy.reject);
    });
    test('no sites → outside, tenant limits', () {
      final a = assess(lat: 30, lng: 31, accuracyM: 60, sites: const [], mode: DayMode.office, defaults: defaults);
      expect(a.inside, isFalse);
      expect(a.site, isNull);
      expect(a.accuracyOk, isFalse);
    });
    test('remote day → no geofence', () {
      final a = assess(lat: 30, lng: 31, accuracyM: 10, sites: const [hq], mode: DayMode.remote, defaults: defaults);
      expect(a.inside, isNull);
      expect(a.site, isNull);
    });
  });

  test('GeofenceDefaults from live tenant settings', () {
    final d = GeofenceDefaults.fromSettings({
      'geofence': {'radius_m': 100, 'accuracy_limit_m': 35, 'out_of_zone_policy': 'reject'},
      'offline_window_hours': 6,
    });
    expect(d.accuracyLimitM, 35);
    expect(d.policy, OutOfZonePolicy.reject);
    expect(d.offlineWindowHours, 6);
    expect(GeofenceDefaults.fromSettings(null).accuracyLimitM, 50);
  });

  group('shift', () {
    test('day and night shifts', () {
      final day = ShiftInfo.fromRow({'name_ar': 'صباحي', 'start_time': '09:00:00', 'end_time': '17:00:00'});
      expect(day.start, 540);
      expect(day.lengthMinutes, 480);
      final night = ShiftInfo.fromRow({'name_ar': 'ليلي', 'start_time': '22:00', 'end_time': '06:00'});
      expect(night.lengthMinutes, 480);
      final flex = ShiftInfo.fromRow({'name_ar': 'مرن', 'flexible': true, 'required_minutes': 420});
      expect(flex.lengthMinutes, 420);
    });
  });

  group('dayPhase', () {
    TodayEvent e(String kind, String result, String t) =>
        TodayEvent.fromRow({'kind': kind, 'result': result, 'server_time': t});
    test('nothing yet', () => expect(dayPhase(const []).phase, DayPhase.notCheckedIn));
    test('rejected events are ignored', () {
      expect(dayPhase([e('in', 'rejected', '2026-12-03T06:00:00Z')]).phase, DayPhase.notCheckedIn);
    });
    test('in (pending exception counts) → checked in, then out', () {
      final evs = [e('in', 'pending_exception', '2026-12-03T06:42:00Z')];
      expect(dayPhase(evs).phase, DayPhase.checkedIn);
      expect(dayPhase(evs).lastIn, DateTime.utc(2026, 12, 3, 6, 42));
      final out = [e('out', 'accepted', '2026-12-03T15:04:00+00:00'), ...evs];
      expect(dayPhase(out).phase, DayPhase.checkedOut);
      expect(dayPhase(out).lastIn, DateTime.utc(2026, 12, 3, 6, 42));
    });
  });

  group('tenantDate', () {
    test('Cairo is ahead of UTC: 23:30Z is already tomorrow', () {
      expect(tenantDate(DateTime.utc(2026, 12, 3, 23, 30), 'Africa/Cairo'), DateTime.utc(2026, 12, 4));
      expect(tenantDate(DateTime.utc(2026, 12, 3, 20), 'Africa/Cairo'), DateTime.utc(2026, 12, 3));
    });
    test('Riyadh and unknown zone fallback', () {
      expect(tenantDate(DateTime.utc(2026, 12, 3, 21, 30), 'Asia/Riyadh'), DateTime.utc(2026, 12, 4));
      expect(tenantDate(DateTime.utc(2026, 12, 3, 23, 30), 'Mars/Base'), DateTime.utc(2026, 12, 4));
    });
  });

  group('CheckRequest', () {
    final fix = LocationFix(
      lat: 30.02,
      lng: 31.45,
      accuracyM: 8,
      isMocked: false,
      capturedAt: DateTime.utc(2026, 12, 3, 6, 42),
    );
    const device = DeviceIdentity(hash: 'abc', platform: 'android', model: 'samsung SM-A225F', osVersion: '13');

    test('mobile params', () {
      final p = CheckRequest(kind: 'in', fix: fix, idempotencyKey: 'key-12345678').toParams(device);
      expect(p, {
        'p_kind': 'in',
        'p_lat': 30.02,
        'p_lng': 31.45,
        'p_accuracy': 8.0,
        'p_is_mock': false,
        'p_device_hash': 'abc',
        'p_idempotency_key': 'key-12345678',
        'p_method': 'gps',
        'p_channel': 'mobile',
        'p_client_time': '2026-12-03T06:42:00.000Z',
        'p_platform': 'android',
        'p_device_model': 'samsung SM-A225F',
        'p_os_version': '13',
      });
    });
    test('exception retry keeps the idempotency key', () {
      final r = CheckRequest(kind: 'in', fix: fix);
      final again = r.copyWith(exceptionReason: 'زيارة عميل');
      expect(again.idempotencyKey, r.idempotencyKey);
      expect(again.toParams(device)['p_exception_reason'], 'زيارة عميل');
    });
    test('offline capture is sent', () {
      final p = CheckRequest(kind: 'out', fix: fix, capturedOfflineAt: DateTime.utc(2026, 12, 3, 15)).toParams(device);
      expect(p['p_captured_offline_at'], '2026-12-03T15:00:00.000Z');
    });
    test('idempotency key is a UUID v4, unique per press', () {
      final k = newIdempotencyKey(Random(1));
      expect(k, matches(RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$')));
      expect(newIdempotencyKey(), isNot(newIdempotencyKey()));
    });
  });

  group('ZoneMapGeometry', () {
    const size = Size(350, 186);
    test('no reading → full circle', () {
      final g = ZoneMapGeometry.fit(size, null);
      expect(g.radius, 74);
      expect(g.you, isNull);
    });
    test('inside reading keeps the 74 px scale', () {
      final g = ZoneMapGeometry.fit(size, const Offset(0, -.42));
      expect(g.radius, 74);
      expect(g.you!.dy, closeTo(93 - .42 * 74, .01));
    });
    test('far reading north: circle shrinks, dot stays in the map and outside the circle', () {
      final g = ZoneMapGeometry.fit(size, const Offset(0, -3.8));
      expect(g.you!.dy, greaterThanOrEqualTo(22));
      expect((g.you! - g.centre).distance, greaterThan(g.radius));
      expect(g.radius, lessThan(74));
    });
    test('very far reading: circle floor 12 px', () {
      expect(ZoneMapGeometry.fit(size, const Offset(50, 0)).radius, 12);
    });
  });
}
