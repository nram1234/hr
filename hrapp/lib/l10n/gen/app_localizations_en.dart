// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'HR SaaS';

  @override
  String get commonSave => 'Save';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonClose => 'Close';

  @override
  String get commonBack => 'Back';

  @override
  String get commonNext => 'Next';

  @override
  String get commonSend => 'Send';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get commonEmpty => 'No data yet';

  @override
  String get commonErrorTitle => 'Something went wrong';

  @override
  String get commonErrorBody => 'We couldn\'t load the data. Check your connection and try again.';

  @override
  String get commonOffline => 'No internet · saving on your phone';

  @override
  String get commonRequired => 'Required';

  @override
  String get commonOptional => 'Optional';

  @override
  String get commonReason => 'Reason';

  @override
  String get commonNote => 'Note';

  @override
  String commonMinutesShort(num n) {
    return '$n min';
  }

  @override
  String commonHoursShort(num n) {
    return '$n h';
  }

  @override
  String commonDays(num n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n days', one: '1 day');
    return '$_temp0';
  }

  @override
  String get tabHome => 'Home';

  @override
  String get tabAttendance => 'Attendance';

  @override
  String get tabLeaves => 'Leave';

  @override
  String get tabProjects => 'Projects';

  @override
  String get tabProfile => 'Profile';

  @override
  String get tabApprovals => 'Approvals';

  @override
  String get tabTeam => 'My team';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get toastRetry => 'Retry';

  @override
  String get commonErrorRetryHint => 'Check your connection and try again.';

  @override
  String get commonComingSoon => 'This screen is coming soon';

  @override
  String get noAccessTitle => 'No access to the app';

  @override
  String get noAccessBody => 'Your account isn\'t active in a company right now. Contact your HR.';

  @override
  String get authSignOut => 'Sign out';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get tabNav => 'Main navigation';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get approvalsTitle => 'Approvals';

  @override
  String get teamTodayTitle => 'My team today';

  @override
  String get consentTitle => 'Location at check-in only';

  @override
  String get loginWelcome => 'Welcome';

  @override
  String get loginSubtitle => 'Sign in with the account your company\'s HR sent you.';

  @override
  String get loginCompanyCode => 'Company code';

  @override
  String get loginIdentifier => 'Email or mobile number';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginShowPassword => 'Show password';

  @override
  String get loginHidePassword => 'Hide password';

  @override
  String get loginForgot => 'Forgot password?';

  @override
  String get loginSubmit => 'Sign in';

  @override
  String get loginDeviceNote =>
      'Your first sign-in links your account to this phone. Changing phones needs HR approval.';

  @override
  String get loginSwitchLanguage => 'العربية';

  @override
  String get loginSwitchLanguageLabel => 'التحويل للعربية';

  @override
  String get loginErrUnknownCompany => 'This company code doesn\'t exist. Check it with your HR.';

  @override
  String get loginErrInvalid => 'The email, mobile number or password is wrong.';

  @override
  String get loginErrWrongCompany => 'This account doesn\'t belong to this company. Check the company code.';

  @override
  String get loginErrNetwork => 'No internet. Check your connection and try again.';

  @override
  String get loginErrTooMany => 'Too many attempts. Wait a minute and try again.';

  @override
  String get loginForgotTitle => 'Forgot password';

  @override
  String get loginForgotBody => 'Enter your email and we\'ll send you a link to set a new password.';

  @override
  String get loginForgotEmail => 'Email';

  @override
  String get loginForgotSend => 'Send link';

  @override
  String get loginForgotSent => 'If this email is registered, a link will arrive in a few minutes.';

  @override
  String get commonInvalidEmail => 'Enter a valid email';

  @override
  String get deviceApprovalTitle => 'Your phone needs HR approval';

  @override
  String get deviceApprovalBody =>
      'We filed a request to link this phone. Until HR approves it you can\'t check in from it.';

  @override
  String get consentMapBadge => 'A 100 m circle around the office';

  @override
  String get consentHeading => 'We use your location only when you check in';

  @override
  String get consentLead =>
      'To confirm you\'re at work when you check in and out. No continuous tracking during the day.';

  @override
  String get consentWhenTitle => 'When?';

  @override
  String get consentWhenBody => 'Only when you tap Check in or Check out. A closed app never reads your location.';

  @override
  String get consentWhatTitle => 'What do we record?';

  @override
  String get consentWhatBody => 'Coordinates, GPS accuracy and the distance from the site.';

  @override
  String get consentWhoTitle => 'Who sees it?';

  @override
  String get consentWhoBody =>
      'Only your direct manager and HR. Coordinates are deleted after 90 days, and you can see your data under Profile.';

  @override
  String get consentAccept => 'OK, allow location';

  @override
  String get consentLater => 'Not now';

  @override
  String get consentPolicy => 'Read the full privacy policy';

  @override
  String get consentPolicyTitle => 'Privacy and location data';

  @override
  String get consentPolicyBody =>
      '• We read your location once when you tap Check in or Check out — no background or all-day tracking.\n• We record the coordinates, GPS accuracy, distance from the work site and the result.\n• Only your direct manager and your company\'s HR see them. Executives see numbers without coordinates.\n• Coordinates are deleted automatically after 90 days; only the distance and result remain.\n• You can see your last 90 days under Profile → My location data.\n• You can revoke location permission in your phone settings at any time, but then GPS check-in won\'t work.';

  @override
  String get consentDeniedForever => 'Location permission is off for this app. Turn it on in Settings to check in.';

  @override
  String get consentOpenSettings => 'Open Settings';

  @override
  String get checkErrAlreadyCheckedIn => 'You\'re already checked in.';

  @override
  String get checkErrDeviceNotBound => 'This phone isn\'t registered to you. A device request was sent to HR.';

  @override
  String get checkErrGpsTooWeak =>
      'Your location isn\'t accurate enough. Move to an open spot or near a window and try again.';

  @override
  String get checkErrInvalidOfflineTime => 'The offline check-in time isn\'t valid.';

  @override
  String get checkErrLocationRequired => 'We need your location to check you in.';

  @override
  String get checkErrMockLocation => 'Your location looks spoofed. Close any location-changing app and try again.';

  @override
  String get checkErrNoCheckIn => 'There\'s no check-in today to check out from.';

  @override
  String get checkErrNoSiteAssigned => 'You have no work site assigned. Contact HR.';

  @override
  String get checkErrOfflineTooOld => 'This offline check-in is too old to upload.';

  @override
  String get checkErrOutsideZone => 'You\'re outside the work zone.';

  @override
  String get checkErrExceptionRejected => 'The exception request was rejected.';

  @override
  String get checkErrNotAnEmployee => 'Your account has no active employee record. Contact HR.';

  @override
  String get checkErrTooMany => 'Too many attempts. Wait a few minutes and try again.';

  @override
  String get checkErrLocationServiceOff => 'Location is off on your phone. Turn it on and try again.';

  @override
  String get checkErrPermissionDenied => 'We need location permission to check you in.';

  @override
  String get checkErrPermissionDeniedForever =>
      'Location permission is off for this app. Turn it on in Settings to check in.';

  @override
  String get checkErrGpsTimeout => 'We couldn\'t get your location. Move to an open spot and try again.';

  @override
  String get checkErrNetwork => 'No internet. Check your connection and try again.';

  @override
  String get checkErrSessionExpired => 'Your session expired. Sign in again.';

  @override
  String get checkErrUnknown => 'Check-in didn\'t go through. Try again.';

  @override
  String homeGreetingMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String homeGreetingEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String get homeNotifications => 'Notifications';

  @override
  String get homeZoneSection => 'Your location relative to the work site';

  @override
  String get homeYou => 'You';

  @override
  String get homeLocateOnPress => 'We check your location only when you tap Check in';

  @override
  String homeDistanceAccuracy(int meters, int accuracy) {
    return '$meters m away · GPS accuracy ±$accuracy m';
  }

  @override
  String get homeInside => 'Inside zone';

  @override
  String get homeOutside => 'Outside zone';

  @override
  String get homeRemoteDay => 'Remote work day';

  @override
  String get homeRemoteHint => 'Check in from anywhere — your location is recorded without a zone';

  @override
  String get homeFieldDay => 'Field day';

  @override
  String get homeFieldHint => 'You\'ll pick the visit site when you check in';

  @override
  String get homeNoSite => 'No work site assigned';

  @override
  String get homeNoSiteHint => 'Contact HR to assign your work site';

  @override
  String get homeTapToCheckIn => 'Tap to check in';

  @override
  String get homeCheckInNow => 'Check in now';

  @override
  String homeFlexibleShift(String hours) {
    return 'Flexible shift · $hours h required';
  }

  @override
  String homeCheckedInAt(String time) {
    return 'Checked in at $time';
  }

  @override
  String get homeDayDone => 'Your day is done. See you tomorrow!';

  @override
  String get homeUnavailable => 'Not available now';

  @override
  String homeDistanceFromCentre(int meters) {
    return '$meters m from the centre of the zone';
  }

  @override
  String homeOutsideAlert(int meters, int radius) {
    return 'You\'re $meters m from the site. Get within $radius m to check in, or request an exception.';
  }

  @override
  String homeOutsideAlertReject(int meters, int radius) {
    return 'You\'re $meters m from the site. Get within $radius m to check in — your company doesn\'t allow check-in from outside the zone.';
  }

  @override
  String get homeRequestException => 'Request an exception';

  @override
  String get homeRecheck => 'Update my location';

  @override
  String get exceptionTitle => 'Exception request';

  @override
  String get exceptionBody =>
      'Write why you\'re checking in from outside the zone. We\'ll record your current location and send the request to your direct manager to approve or reject.';

  @override
  String get exceptionReasonLabel => 'Reason';

  @override
  String get exceptionReasonRequired => 'Write a reason (at least 5 characters).';

  @override
  String get exceptionQuickClient => 'Client visit';

  @override
  String get exceptionQuickOtherSite => 'Working at another site';

  @override
  String get exceptionQuickGps => 'GPS is inaccurate';

  @override
  String get exceptionSend => 'Send request';

  @override
  String get exceptionSent => 'Your request was sent to your manager. You\'ll get a notification with the decision.';

  @override
  String get homeWorkedToday => 'Worked today';

  @override
  String homeInAt(String time) {
    return 'In $time';
  }

  @override
  String homeOutAt(String time) {
    return 'Out $time';
  }

  @override
  String homeExpectedOut(String time) {
    return 'Expected out $time';
  }

  @override
  String get homeDayProgress => 'Day progress';

  @override
  String get homeCheckOut => 'Check out';

  @override
  String get homeDailyReport => 'Daily report';

  @override
  String get homeStartBreak => 'Start break';

  @override
  String get homePresent => 'Present';

  @override
  String get homePendingException => 'Awaiting manager approval';

  @override
  String homeWorkedSemantics(int hours, int minutes) {
    return 'Worked today $hours h $minutes min';
  }

  @override
  String durationHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n hours', one: '1 hour');
    return '$_temp0';
  }

  @override
  String durationMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n minutes', one: '1 minute');
    return '$_temp0';
  }

  @override
  String durationJoin(String hours, String minutes) {
    return '$hours $minutes';
  }

  @override
  String homeTimeToStart(String duration) {
    return '$duration until your shift starts';
  }

  @override
  String homeStartedAgo(String duration) {
    return 'Your shift started $duration ago';
  }
}
