import '../../../core/failures/failure.dart';
import '../../../l10n/gen/app_localizations.dart';

/// Why a check-in/out didn't go through — every `attendance_check` reject reason and raised error,
/// plus the on-phone location failures (M-14) and transport errors.
enum CheckError {
  // reject_reason (receipt with result = rejected)
  alreadyCheckedIn('already_checked_in'),
  deviceNotBound('device_not_bound'),
  gpsTooWeak('gps_too_weak'),
  invalidOfflineTime('invalid_offline_time'),
  locationRequired('location_required'),
  mockLocation('mock_location'),
  noCheckIn('no_check_in'),
  noSiteAssigned('no_site_assigned'),
  offlineNotAllowedWeb('offline_not_allowed_web'),
  offlineTooOld('offline_too_old'),
  outsideZone('outside_zone'),
  webDisabled('web_disabled'),
  exceptionRejected('exception_rejected'),
  // raised by the RPC
  notAnEmployee('not_an_employee'),
  tooManyAttempts('too_many_attempts'),
  // on the phone
  locationServiceOff('location_service_off'),
  locationPermissionDenied('location_permission_denied'),
  locationPermissionDeniedForever('location_permission_denied_forever'),
  gpsTimeout('gps_timeout'),
  // transport
  network('network'),
  sessionExpired('session_expired'),
  unknown('unknown');

  const CheckError(this.code);

  final String code;

  static final _byCode = {for (final e in values) e.code: e};

  /// Unknown codes → [unknown] (an older app meeting a newer server stays usable).
  static CheckError fromCode(String? code) => _byCode[code] ?? unknown;

  static CheckError fromFailure(Failure f) => switch (f) {
    NetworkFailure() => network,
    AuthFailure() => sessionExpired,
    // `not_an_employee` is raised as 42501, which toFailure maps to `forbidden`.
    ServerFailure(code: 'forbidden') => notAnEmployee,
    _ => fromCode(f.code),
  };

  /// Worth queueing offline and uploading later (M-21) — the server never saw the press.
  bool get canQueueOffline => this == network;

  /// Pressing again (with a fresh location) may succeed.
  bool get retryable => switch (this) {
    network || gpsTooWeak || gpsTimeout || locationServiceOff || unknown || mockLocation => true,
    _ => false,
  };
}

/// User-facing Arabic/English message for a [CheckError].
String checkErrorMessage(AppLocalizations l, CheckError e) => switch (e) {
  CheckError.alreadyCheckedIn => l.checkErrAlreadyCheckedIn,
  CheckError.deviceNotBound => l.checkErrDeviceNotBound,
  CheckError.gpsTooWeak => l.checkErrGpsTooWeak,
  CheckError.invalidOfflineTime => l.checkErrInvalidOfflineTime,
  CheckError.locationRequired => l.checkErrLocationRequired,
  CheckError.mockLocation => l.checkErrMockLocation,
  CheckError.noCheckIn => l.checkErrNoCheckIn,
  CheckError.noSiteAssigned => l.checkErrNoSiteAssigned,
  CheckError.offlineNotAllowedWeb => l.checkErrUnknown,
  CheckError.offlineTooOld => l.checkErrOfflineTooOld,
  CheckError.outsideZone => l.checkErrOutsideZone,
  CheckError.webDisabled => l.checkErrUnknown,
  CheckError.exceptionRejected => l.checkErrExceptionRejected,
  CheckError.notAnEmployee => l.checkErrNotAnEmployee,
  CheckError.tooManyAttempts => l.checkErrTooMany,
  CheckError.locationServiceOff => l.checkErrLocationServiceOff,
  CheckError.locationPermissionDenied => l.checkErrPermissionDenied,
  CheckError.locationPermissionDeniedForever => l.checkErrPermissionDeniedForever,
  CheckError.gpsTimeout => l.checkErrGpsTimeout,
  CheckError.network => l.checkErrNetwork,
  CheckError.sessionExpired => l.checkErrSessionExpired,
  CheckError.unknown => l.checkErrUnknown,
};
