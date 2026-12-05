import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/core/failures/failure.dart';
import 'package:hrapp/core/models/models.dart';
import 'package:hrapp/features/attendance/data/attendance_repository.dart';
import 'package:hrapp/features/attendance/domain/check_error.dart';
import 'package:hrapp/l10n/gen/app_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  final ar = lookupAppLocalizations(const Locale('ar'));
  final en = lookupAppLocalizations(const Locale('en'));

  // Every reject reason / raised error of attendance_check (migrations) + the phone's location codes.
  const serverCodes = {
    'already_checked_in': CheckError.alreadyCheckedIn,
    'device_not_bound': CheckError.deviceNotBound,
    'gps_too_weak': CheckError.gpsTooWeak,
    'invalid_offline_time': CheckError.invalidOfflineTime,
    'location_required': CheckError.locationRequired,
    'mock_location': CheckError.mockLocation,
    'no_check_in': CheckError.noCheckIn,
    'no_site_assigned': CheckError.noSiteAssigned,
    'offline_not_allowed_web': CheckError.offlineNotAllowedWeb,
    'offline_too_old': CheckError.offlineTooOld,
    'outside_zone': CheckError.outsideZone,
    'web_disabled': CheckError.webDisabled,
    'exception_rejected': CheckError.exceptionRejected,
    'not_an_employee': CheckError.notAnEmployee,
    'too_many_attempts': CheckError.tooManyAttempts,
    'location_service_off': CheckError.locationServiceOff,
    'location_permission_denied': CheckError.locationPermissionDenied,
    'location_permission_denied_forever': CheckError.locationPermissionDeniedForever,
    'gps_timeout': CheckError.gpsTimeout,
  };

  group('CheckError.fromCode', () {
    for (final MapEntry(:key, :value) in serverCodes.entries) {
      test('$key → ${value.name}', () => expect(CheckError.fromCode(key), value));
    }
    test('unknown / null code → unknown', () {
      expect(CheckError.fromCode('brand_new_reason'), CheckError.unknown);
      expect(CheckError.fromCode(null), CheckError.unknown);
    });
  });

  group('CheckError.fromFailure', () {
    test('rate limit (22023 too_many_attempts)', () {
      final f = toFailure(const PostgrestException(message: 'too_many_attempts', code: '22023'));
      // 22023 isn't P0001: toFailure keeps the SQLSTATE, so the message must be read too.
      expect(CheckError.fromFailure(f), CheckError.tooManyAttempts);
    });
    test('not_an_employee (42501) → notAnEmployee', () {
      final f = toFailure(const PostgrestException(message: 'not_an_employee', code: '42501'));
      expect(CheckError.fromFailure(f), CheckError.notAnEmployee);
    });
    test('P0001 reason', () {
      final f = toFailure(const PostgrestException(message: 'device_not_bound', code: 'P0001'));
      expect(CheckError.fromFailure(f), CheckError.deviceNotBound);
    });
    test('network', () => expect(CheckError.fromFailure(const NetworkFailure()), CheckError.network));
    test('auth', () => expect(CheckError.fromFailure(const AuthFailure('jwt_expired')), CheckError.sessionExpired));
    test('device failure from location service', () {
      expect(CheckError.fromFailure(const DeviceFailure('gps_timeout')), CheckError.gpsTimeout);
    });
    test('anything else → unknown', () {
      expect(CheckError.fromFailure(const UnknownFailure('boom')), CheckError.unknown);
    });
  });

  test('only network presses are queued offline', () {
    expect(
      [
        for (final e in CheckError.values)
          if (e.canQueueOffline) e,
      ],
      [CheckError.network],
    );
    expect(CheckError.outsideZone.retryable, isFalse);
    expect(CheckError.gpsTooWeak.retryable, isTrue);
  });

  test('every error has a non-empty Arabic and English message', () {
    for (final e in CheckError.values) {
      final a = checkErrorMessage(ar, e);
      final b = checkErrorMessage(en, e);
      expect(a, isNotEmpty, reason: e.name);
      expect(b, isNotEmpty, reason: e.name);
      expect(RegExp('[؀-ۿ]').hasMatch(a), isTrue, reason: '${e.name} ar is Arabic');
    }
  });

  test('mobile-relevant reasons get their own message (not the generic one)', () {
    final generic = checkErrorMessage(ar, CheckError.unknown);
    const webOnly = {CheckError.webDisabled, CheckError.offlineNotAllowedWeb, CheckError.unknown};
    for (final e in CheckError.values.where((e) => !webOnly.contains(e))) {
      expect(checkErrorMessage(ar, e), isNot(generic), reason: e.name);
    }
  });

  group('receipt.error', () {
    Map<String, dynamic> receipt(String result, [String? reason]) => {
      'event_id': 'e1',
      'kind': 'in',
      'result': result,
      'reject_reason': reason,
      'server_time': '2026-12-03T06:42:10Z',
      'effective_time': '2026-12-03T06:42:10Z',
      'work_date': '2026-12-03',
      'distance_m': 240.0,
      'accuracy_m': 8,
      'site': {'id': 's1', 'name_ar': 'المقر', 'radius_m': 100},
    };
    test('accepted / pending → null', () {
      expect(CheckReceipt.fromJson(receipt('accepted')).error, isNull);
      expect(CheckReceipt.fromJson(receipt('pending_exception')).error, isNull);
    });
    test('rejected → reason, keeps distance for the UI', () {
      final r = CheckReceipt.fromJson(receipt('rejected', 'outside_zone'));
      expect(r.error, CheckError.outsideZone);
      expect(r.distanceM, 240);
    });
  });
}
