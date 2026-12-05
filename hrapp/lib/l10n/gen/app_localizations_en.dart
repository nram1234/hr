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
}
