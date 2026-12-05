import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ar'), Locale('en')];

  /// No description provided for @appName.
  ///
  /// In ar, this message translates to:
  /// **'HR SaaS'**
  String get appName;

  /// No description provided for @commonSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get commonSave;

  /// No description provided for @commonCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get commonCancel;

  /// No description provided for @commonConfirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get commonConfirm;

  /// No description provided for @commonRetry.
  ///
  /// In ar, this message translates to:
  /// **'حاول تاني'**
  String get commonRetry;

  /// No description provided for @commonClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get commonClose;

  /// No description provided for @commonBack.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get commonBack;

  /// No description provided for @commonNext.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get commonNext;

  /// No description provided for @commonSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get commonSend;

  /// No description provided for @commonLoading.
  ///
  /// In ar, this message translates to:
  /// **'جاري التحميل…'**
  String get commonLoading;

  /// No description provided for @commonEmpty.
  ///
  /// In ar, this message translates to:
  /// **'مفيش بيانات لسه'**
  String get commonEmpty;

  /// No description provided for @commonErrorTitle.
  ///
  /// In ar, this message translates to:
  /// **'حصلت مشكلة'**
  String get commonErrorTitle;

  /// No description provided for @commonErrorBody.
  ///
  /// In ar, this message translates to:
  /// **'مقدرناش نجيب البيانات. اتأكد من الاتصال وحاول تاني.'**
  String get commonErrorBody;

  /// No description provided for @commonOffline.
  ///
  /// In ar, this message translates to:
  /// **'مفيش إنترنت · بنحفظ على الموبايل'**
  String get commonOffline;

  /// No description provided for @commonRequired.
  ///
  /// In ar, this message translates to:
  /// **'مطلوب'**
  String get commonRequired;

  /// No description provided for @commonOptional.
  ///
  /// In ar, this message translates to:
  /// **'اختياري'**
  String get commonOptional;

  /// No description provided for @commonReason.
  ///
  /// In ar, this message translates to:
  /// **'السبب'**
  String get commonReason;

  /// No description provided for @commonNote.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة'**
  String get commonNote;

  /// No description provided for @commonMinutesShort.
  ///
  /// In ar, this message translates to:
  /// **'{n} د'**
  String commonMinutesShort(num n);

  /// No description provided for @commonHoursShort.
  ///
  /// In ar, this message translates to:
  /// **'{n} س'**
  String commonHoursShort(num n);

  /// No description provided for @commonDays.
  ///
  /// In ar, this message translates to:
  /// **'{n, plural, =1{يوم} =2{يومين} few{{n} أيام} other{{n} يوم}}'**
  String commonDays(num n);

  /// No description provided for @tabHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get tabHome;

  /// No description provided for @tabAttendance.
  ///
  /// In ar, this message translates to:
  /// **'الحضور'**
  String get tabAttendance;

  /// No description provided for @tabLeaves.
  ///
  /// In ar, this message translates to:
  /// **'الإجازات'**
  String get tabLeaves;

  /// No description provided for @tabProjects.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع'**
  String get tabProjects;

  /// No description provided for @tabProfile.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get tabProfile;

  /// No description provided for @tabApprovals.
  ///
  /// In ar, this message translates to:
  /// **'الموافقات'**
  String get tabApprovals;

  /// No description provided for @tabTeam.
  ///
  /// In ar, this message translates to:
  /// **'فريقي'**
  String get tabTeam;

  /// No description provided for @languageArabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @themeSystem.
  ///
  /// In ar, this message translates to:
  /// **'حسب الجهاز'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In ar, this message translates to:
  /// **'فاتح'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In ar, this message translates to:
  /// **'داكن'**
  String get themeDark;

  /// No description provided for @toastRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get toastRetry;

  /// No description provided for @commonErrorRetryHint.
  ///
  /// In ar, this message translates to:
  /// **'اتأكد من النت وجرّب تاني.'**
  String get commonErrorRetryHint;

  /// No description provided for @commonComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'الشاشة دي جاية قريب'**
  String get commonComingSoon;

  /// No description provided for @noAccessTitle.
  ///
  /// In ar, this message translates to:
  /// **'مالكش وصول للتطبيق'**
  String get noAccessTitle;

  /// No description provided for @noAccessBody.
  ///
  /// In ar, this message translates to:
  /// **'حسابك مش مفعّل في شركة دلوقتي. كلّم الـ HR في شركتك.'**
  String get noAccessBody;

  /// No description provided for @authSignOut.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get authSignOut;

  /// No description provided for @loginTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginTitle;

  /// No description provided for @tabNav.
  ///
  /// In ar, this message translates to:
  /// **'التنقل الرئيسي'**
  String get tabNav;

  /// No description provided for @notificationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notificationsTitle;

  /// No description provided for @approvalsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الموافقات'**
  String get approvalsTitle;

  /// No description provided for @teamTodayTitle.
  ///
  /// In ar, this message translates to:
  /// **'فريقي النهارده'**
  String get teamTodayTitle;

  /// No description provided for @consentTitle.
  ///
  /// In ar, this message translates to:
  /// **'الموقع وقت الحضور بس'**
  String get consentTitle;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
