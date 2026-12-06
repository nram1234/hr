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

  /// No description provided for @loginWelcome.
  ///
  /// In ar, this message translates to:
  /// **'أهلًا بيك'**
  String get loginWelcome;

  /// No description provided for @loginSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سجّل دخولك بالحساب اللي بعتته لك إدارة الموارد البشرية في شركتك.'**
  String get loginSubtitle;

  /// No description provided for @loginCompanyCode.
  ///
  /// In ar, this message translates to:
  /// **'كود الشركة'**
  String get loginCompanyCode;

  /// No description provided for @loginIdentifier.
  ///
  /// In ar, this message translates to:
  /// **'البريد أو رقم الموبايل'**
  String get loginIdentifier;

  /// No description provided for @loginPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get loginPassword;

  /// No description provided for @loginShowPassword.
  ///
  /// In ar, this message translates to:
  /// **'إظهار كلمة المرور'**
  String get loginShowPassword;

  /// No description provided for @loginHidePassword.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء كلمة المرور'**
  String get loginHidePassword;

  /// No description provided for @loginForgot.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get loginForgot;

  /// No description provided for @loginSubmit.
  ///
  /// In ar, this message translates to:
  /// **'دخول'**
  String get loginSubmit;

  /// No description provided for @loginDeviceNote.
  ///
  /// In ar, this message translates to:
  /// **'أول دخول بيربط حسابك بالموبايل ده. لو غيّرت جهازك هتحتاج موافقة الـ HR.'**
  String get loginDeviceNote;

  /// No description provided for @loginSwitchLanguage.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get loginSwitchLanguage;

  /// No description provided for @loginSwitchLanguageLabel.
  ///
  /// In ar, this message translates to:
  /// **'Switch to English'**
  String get loginSwitchLanguageLabel;

  /// No description provided for @loginErrUnknownCompany.
  ///
  /// In ar, this message translates to:
  /// **'كود الشركة ده مش موجود. اتأكد منه مع الـ HR.'**
  String get loginErrUnknownCompany;

  /// No description provided for @loginErrInvalid.
  ///
  /// In ar, this message translates to:
  /// **'البريد أو الموبايل أو كلمة المرور مش صح.'**
  String get loginErrInvalid;

  /// No description provided for @loginErrWrongCompany.
  ///
  /// In ar, this message translates to:
  /// **'الحساب ده مش تبع الشركة دي. اتأكد من كود الشركة.'**
  String get loginErrWrongCompany;

  /// No description provided for @loginErrNetwork.
  ///
  /// In ar, this message translates to:
  /// **'مفيش إنترنت. اتأكد من الاتصال وجرّب تاني.'**
  String get loginErrNetwork;

  /// No description provided for @loginErrTooMany.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كتير ورا بعض. استنى دقيقة وجرّب تاني.'**
  String get loginErrTooMany;

  /// No description provided for @loginForgotTitle.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور'**
  String get loginForgotTitle;

  /// No description provided for @loginForgotBody.
  ///
  /// In ar, this message translates to:
  /// **'اكتب بريدك وهنبعتلك لينك تغيّر بيه كلمة المرور.'**
  String get loginForgotBody;

  /// No description provided for @loginForgotEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get loginForgotEmail;

  /// No description provided for @loginForgotSend.
  ///
  /// In ar, this message translates to:
  /// **'ابعت اللينك'**
  String get loginForgotSend;

  /// No description provided for @loginForgotSent.
  ///
  /// In ar, this message translates to:
  /// **'لو البريد ده مسجّل، هيوصلك لينك في دقايق.'**
  String get loginForgotSent;

  /// No description provided for @commonInvalidEmail.
  ///
  /// In ar, this message translates to:
  /// **'اكتب بريد صحيح'**
  String get commonInvalidEmail;

  /// No description provided for @deviceApprovalTitle.
  ///
  /// In ar, this message translates to:
  /// **'جهازك محتاج موافقة الـ HR'**
  String get deviceApprovalTitle;

  /// No description provided for @deviceApprovalBody.
  ///
  /// In ar, this message translates to:
  /// **'سجّلنا طلب ربط الموبايل ده. لحد ما الـ HR يوافق مش هتقدر تسجّل حضور منه.'**
  String get deviceApprovalBody;

  /// No description provided for @consentMapBadge.
  ///
  /// In ar, this message translates to:
  /// **'دائرة 100 متر حوالين المقر'**
  String get consentMapBadge;

  /// No description provided for @consentHeading.
  ///
  /// In ar, this message translates to:
  /// **'بنستخدم موقعك لحظة التسجيل بس'**
  String get consentHeading;

  /// No description provided for @consentLead.
  ///
  /// In ar, this message translates to:
  /// **'عشان نتأكد إنك في مكان الشغل وقت الحضور والانصراف. مفيش أي تتبع مستمر طول اليوم.'**
  String get consentLead;

  /// No description provided for @consentWhenTitle.
  ///
  /// In ar, this message translates to:
  /// **'إمتى؟'**
  String get consentWhenTitle;

  /// No description provided for @consentWhenBody.
  ///
  /// In ar, this message translates to:
  /// **'لما تضغط «حضور» أو «انصراف» بس، والتطبيق مقفول مش بيقرأ موقعك.'**
  String get consentWhenBody;

  /// No description provided for @consentWhatTitle.
  ///
  /// In ar, this message translates to:
  /// **'بنسجّل إيه؟'**
  String get consentWhatTitle;

  /// No description provided for @consentWhatBody.
  ///
  /// In ar, this message translates to:
  /// **'الإحداثيات ودقة الـ GPS والمسافة من الموقع.'**
  String get consentWhatBody;

  /// No description provided for @consentWhoTitle.
  ///
  /// In ar, this message translates to:
  /// **'مين يشوفه؟'**
  String get consentWhoTitle;

  /// No description provided for @consentWhoBody.
  ///
  /// In ar, this message translates to:
  /// **'مديرك المباشر والـ HR بس. الإحداثيات بتتمسح بعد 90 يوم، وتقدر تشوف بياناتك من «حسابي».'**
  String get consentWhoBody;

  /// No description provided for @consentAccept.
  ///
  /// In ar, this message translates to:
  /// **'موافق، اسمح بالموقع'**
  String get consentAccept;

  /// No description provided for @consentLater.
  ///
  /// In ar, this message translates to:
  /// **'مش دلوقتي'**
  String get consentLater;

  /// No description provided for @consentPolicy.
  ///
  /// In ar, this message translates to:
  /// **'اقرأ سياسة الخصوصية الكاملة'**
  String get consentPolicy;

  /// No description provided for @consentPolicyTitle.
  ///
  /// In ar, this message translates to:
  /// **'الخصوصية وبيانات الموقع'**
  String get consentPolicyTitle;

  /// No description provided for @consentPolicyBody.
  ///
  /// In ar, this message translates to:
  /// **'• بنقرأ الموقع مرة واحدة لما تضغط «حضور» أو «انصراف» — مفيش تتبع في الخلفية ولا طول اليوم.\n• بنسجّل الإحداثيات ودقة الـ GPS والمسافة من موقع الشغل، ونتيجة التسجيل.\n• يشوفها مديرك المباشر والـ HR في شركتك بس. الإدارة التنفيذية بتشوف الأرقام من غير إحداثيات.\n• الإحداثيات بتتمسح تلقائيًا بعد 90 يوم، ويفضل المسافة والنتيجة بس.\n• تقدر تشوف آخر 90 يوم من بياناتك من «حسابي» ← «بيانات موقعي».\n• تقدر تسحب إذن الموقع من إعدادات الموبايل في أي وقت، بس ساعتها مش هتقدر تسجّل حضور بالـ GPS.'**
  String get consentPolicyBody;

  /// No description provided for @consentDeniedForever.
  ///
  /// In ar, this message translates to:
  /// **'إذن الموقع مقفول للتطبيق. افتحه من الإعدادات علشان تقدر تسجّل حضور.'**
  String get consentDeniedForever;

  /// No description provided for @consentOpenSettings.
  ///
  /// In ar, this message translates to:
  /// **'افتح الإعدادات'**
  String get consentOpenSettings;

  /// No description provided for @checkErrAlreadyCheckedIn.
  ///
  /// In ar, this message translates to:
  /// **'إنت مسجّل حضور خلاص.'**
  String get checkErrAlreadyCheckedIn;

  /// No description provided for @checkErrDeviceNotBound.
  ///
  /// In ar, this message translates to:
  /// **'الموبايل ده مش متسجّل باسمك. اتبعت طلب ربط للـ HR.'**
  String get checkErrDeviceNotBound;

  /// No description provided for @checkErrGpsTooWeak.
  ///
  /// In ar, this message translates to:
  /// **'الموقع مش دقيق كفاية. اطلع مكان مفتوح أو جنب شباك وجرّب تاني.'**
  String get checkErrGpsTooWeak;

  /// No description provided for @checkErrInvalidOfflineTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت التسجيل اللي من غير نت مش مظبوط.'**
  String get checkErrInvalidOfflineTime;

  /// No description provided for @checkErrLocationRequired.
  ///
  /// In ar, this message translates to:
  /// **'لازم نعرف موقعك عشان نسجّل.'**
  String get checkErrLocationRequired;

  /// No description provided for @checkErrMockLocation.
  ///
  /// In ar, this message translates to:
  /// **'الموقع شكله متغيّر ببرنامج. اقفل أي تطبيق بيغيّر الموقع وجرّب تاني.'**
  String get checkErrMockLocation;

  /// No description provided for @checkErrNoCheckIn.
  ///
  /// In ar, this message translates to:
  /// **'مفيش حضور متسجّل النهارده عشان تسجّل انصراف.'**
  String get checkErrNoCheckIn;

  /// No description provided for @checkErrNoSiteAssigned.
  ///
  /// In ar, this message translates to:
  /// **'مفيش موقع شغل متحدد ليك. كلّم الـ HR.'**
  String get checkErrNoSiteAssigned;

  /// No description provided for @checkErrOfflineTooOld.
  ///
  /// In ar, this message translates to:
  /// **'التسجيل اللي اتعمل من غير نت قديم ومينفعش يترفع.'**
  String get checkErrOfflineTooOld;

  /// No description provided for @checkErrOutsideZone.
  ///
  /// In ar, this message translates to:
  /// **'إنت بره نطاق الشغل.'**
  String get checkErrOutsideZone;

  /// No description provided for @checkErrExceptionRejected.
  ///
  /// In ar, this message translates to:
  /// **'طلب الاستثناء اترفض.'**
  String get checkErrExceptionRejected;

  /// No description provided for @checkErrNotAnEmployee.
  ///
  /// In ar, this message translates to:
  /// **'حسابك مالوش ملف موظف نشط. كلّم الـ HR.'**
  String get checkErrNotAnEmployee;

  /// No description provided for @checkErrTooMany.
  ///
  /// In ar, this message translates to:
  /// **'محاولات كتير ورا بعض. استنى كام دقيقة وجرّب تاني.'**
  String get checkErrTooMany;

  /// No description provided for @checkErrLocationServiceOff.
  ///
  /// In ar, this message translates to:
  /// **'الموقع مقفول في الموبايل. افتحه وجرّب تاني.'**
  String get checkErrLocationServiceOff;

  /// No description provided for @checkErrPermissionDenied.
  ///
  /// In ar, this message translates to:
  /// **'محتاجين إذن الموقع عشان نسجّلك.'**
  String get checkErrPermissionDenied;

  /// No description provided for @checkErrPermissionDeniedForever.
  ///
  /// In ar, this message translates to:
  /// **'إذن الموقع مقفول للتطبيق. افتحه من الإعدادات عشان تسجّل.'**
  String get checkErrPermissionDeniedForever;

  /// No description provided for @checkErrGpsTimeout.
  ///
  /// In ar, this message translates to:
  /// **'معرفناش نحدد موقعك. اطلع مكان مفتوح وجرّب تاني.'**
  String get checkErrGpsTimeout;

  /// No description provided for @checkErrNetwork.
  ///
  /// In ar, this message translates to:
  /// **'مفيش إنترنت. اتأكد من الاتصال وجرّب تاني.'**
  String get checkErrNetwork;

  /// No description provided for @checkErrSessionExpired.
  ///
  /// In ar, this message translates to:
  /// **'الجلسة خلصت. سجّل دخول تاني.'**
  String get checkErrSessionExpired;

  /// No description provided for @checkErrUnknown.
  ///
  /// In ar, this message translates to:
  /// **'التسجيل ما تمّش. جرّب تاني.'**
  String get checkErrUnknown;

  /// No description provided for @homeGreetingMorning.
  ///
  /// In ar, this message translates to:
  /// **'صباح الخير يا {name}'**
  String homeGreetingMorning(String name);

  /// No description provided for @homeGreetingEvening.
  ///
  /// In ar, this message translates to:
  /// **'مساء الخير يا {name}'**
  String homeGreetingEvening(String name);

  /// No description provided for @homeNotifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get homeNotifications;

  /// No description provided for @homeZoneSection.
  ///
  /// In ar, this message translates to:
  /// **'موقعك بالنسبة لمقر الشركة'**
  String get homeZoneSection;

  /// No description provided for @homeYou.
  ///
  /// In ar, this message translates to:
  /// **'موقعك'**
  String get homeYou;

  /// No description provided for @homeLocateOnPress.
  ///
  /// In ar, this message translates to:
  /// **'بنحدد موقعك بس لما تضغط تسجيل الحضور'**
  String get homeLocateOnPress;

  /// No description provided for @homeDistanceAccuracy.
  ///
  /// In ar, this message translates to:
  /// **'على بعد {meters} متر · دقة GPS ±{accuracy} م'**
  String homeDistanceAccuracy(int meters, int accuracy);

  /// No description provided for @homeInside.
  ///
  /// In ar, this message translates to:
  /// **'داخل النطاق'**
  String get homeInside;

  /// No description provided for @homeOutside.
  ///
  /// In ar, this message translates to:
  /// **'خارج النطاق'**
  String get homeOutside;

  /// No description provided for @homeRemoteDay.
  ///
  /// In ar, this message translates to:
  /// **'يوم شغل من البيت'**
  String get homeRemoteDay;

  /// No description provided for @homeRemoteHint.
  ///
  /// In ar, this message translates to:
  /// **'سجّل من أي مكان — الموقع بيتسجّل من غير نطاق'**
  String get homeRemoteHint;

  /// No description provided for @homeFieldDay.
  ///
  /// In ar, this message translates to:
  /// **'يوم ميداني'**
  String get homeFieldDay;

  /// No description provided for @homeFieldHint.
  ///
  /// In ar, this message translates to:
  /// **'هتختار موقع الزيارة وإنت بتسجّل'**
  String get homeFieldHint;

  /// No description provided for @homeNoSite.
  ///
  /// In ar, this message translates to:
  /// **'مفيش موقع شغل متحدد'**
  String get homeNoSite;

  /// No description provided for @homeNoSiteHint.
  ///
  /// In ar, this message translates to:
  /// **'كلّم الـ HR يحددلك موقع الشغل'**
  String get homeNoSiteHint;

  /// No description provided for @homeTapToCheckIn.
  ///
  /// In ar, this message translates to:
  /// **'اضغط لتسجيل الحضور'**
  String get homeTapToCheckIn;

  /// No description provided for @homeCheckInNow.
  ///
  /// In ar, this message translates to:
  /// **'سجّل حضورك الآن'**
  String get homeCheckInNow;

  /// No description provided for @homeFlexibleShift.
  ///
  /// In ar, this message translates to:
  /// **'وردية مرنة · {hours} ساعات مطلوبة'**
  String homeFlexibleShift(String hours);

  /// No description provided for @homeCheckedInAt.
  ///
  /// In ar, this message translates to:
  /// **'سجّلت حضور الساعة {time}'**
  String homeCheckedInAt(String time);

  /// No description provided for @homeDayDone.
  ///
  /// In ar, this message translates to:
  /// **'يومك خلص. نشوفك بكرة!'**
  String get homeDayDone;

  /// No description provided for @homeUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'غير متاح الآن'**
  String get homeUnavailable;

  /// No description provided for @homeDistanceFromCentre.
  ///
  /// In ar, this message translates to:
  /// **'على بعد {meters} متر من مركز الدائرة'**
  String homeDistanceFromCentre(int meters);

  /// No description provided for @homeOutsideAlert.
  ///
  /// In ar, this message translates to:
  /// **'إنت على بعد {meters} متر من المقر. قرّب لحد {radius} متر عشان الحضور يتفعّل، أو اطلب تسجيل استثنائي.'**
  String homeOutsideAlert(int meters, int radius);

  /// No description provided for @homeOutsideAlertReject.
  ///
  /// In ar, this message translates to:
  /// **'إنت على بعد {meters} متر من المقر. قرّب لحد {radius} متر عشان الحضور يتفعّل — الشركة مش بتسمح بالتسجيل من بره النطاق.'**
  String homeOutsideAlertReject(int meters, int radius);

  /// No description provided for @homeRequestException.
  ///
  /// In ar, this message translates to:
  /// **'اطلب تسجيلًا استثنائيًا'**
  String get homeRequestException;

  /// No description provided for @homeRecheck.
  ///
  /// In ar, this message translates to:
  /// **'حدّث موقعي'**
  String get homeRecheck;

  /// No description provided for @exceptionTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلب تسجيل استثنائي'**
  String get exceptionTitle;

  /// No description provided for @exceptionBody.
  ///
  /// In ar, this message translates to:
  /// **'اكتب سبب التسجيل من بره النطاق. هنسجّل موقعك الحالي، والطلب هيروح لمديرك المباشر يوافق أو يرفض.'**
  String get exceptionBody;

  /// No description provided for @exceptionReasonLabel.
  ///
  /// In ar, this message translates to:
  /// **'السبب'**
  String get exceptionReasonLabel;

  /// No description provided for @exceptionReasonRequired.
  ///
  /// In ar, this message translates to:
  /// **'اكتب السبب (5 حروف على الأقل).'**
  String get exceptionReasonRequired;

  /// No description provided for @exceptionQuickClient.
  ///
  /// In ar, this message translates to:
  /// **'زيارة عميل'**
  String get exceptionQuickClient;

  /// No description provided for @exceptionQuickOtherSite.
  ///
  /// In ar, this message translates to:
  /// **'شغل في موقع تاني'**
  String get exceptionQuickOtherSite;

  /// No description provided for @exceptionQuickGps.
  ///
  /// In ar, this message translates to:
  /// **'الـ GPS مش مظبوط'**
  String get exceptionQuickGps;

  /// No description provided for @exceptionSend.
  ///
  /// In ar, this message translates to:
  /// **'ابعت الطلب'**
  String get exceptionSend;

  /// No description provided for @exceptionSent.
  ///
  /// In ar, this message translates to:
  /// **'اتبعت طلبك لمديرك. هيوصلك إشعار بالقرار.'**
  String get exceptionSent;

  /// No description provided for @homeWorkedToday.
  ///
  /// In ar, this message translates to:
  /// **'مدة العمل النهارده'**
  String get homeWorkedToday;

  /// No description provided for @homeInAt.
  ///
  /// In ar, this message translates to:
  /// **'حضور {time}'**
  String homeInAt(String time);

  /// No description provided for @homeOutAt.
  ///
  /// In ar, this message translates to:
  /// **'انصراف {time}'**
  String homeOutAt(String time);

  /// No description provided for @homeExpectedOut.
  ///
  /// In ar, this message translates to:
  /// **'انصراف متوقع {time}'**
  String homeExpectedOut(String time);

  /// No description provided for @homeDayProgress.
  ///
  /// In ar, this message translates to:
  /// **'نسبة اليوم'**
  String get homeDayProgress;

  /// No description provided for @homeCheckOut.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الانصراف'**
  String get homeCheckOut;

  /// No description provided for @homeDailyReport.
  ///
  /// In ar, this message translates to:
  /// **'التقرير اليومي'**
  String get homeDailyReport;

  /// No description provided for @homeStartBreak.
  ///
  /// In ar, this message translates to:
  /// **'بدء استراحة'**
  String get homeStartBreak;

  /// No description provided for @homePresent.
  ///
  /// In ar, this message translates to:
  /// **'حاضر'**
  String get homePresent;

  /// No description provided for @homePendingException.
  ///
  /// In ar, this message translates to:
  /// **'مستني موافقة المدير'**
  String get homePendingException;

  /// No description provided for @homeWorkedSemantics.
  ///
  /// In ar, this message translates to:
  /// **'مدة العمل النهارده {hours} ساعة و{minutes} دقيقة'**
  String homeWorkedSemantics(int hours, int minutes);

  /// No description provided for @durationHours.
  ///
  /// In ar, this message translates to:
  /// **'{n, plural, =1{ساعة} =2{ساعتين} few{{n} ساعات} other{{n} ساعة}}'**
  String durationHours(int n);

  /// No description provided for @durationMinutes.
  ///
  /// In ar, this message translates to:
  /// **'{n, plural, =1{دقيقة} =2{دقيقتين} few{{n} دقايق} other{{n} دقيقة}}'**
  String durationMinutes(int n);

  /// No description provided for @durationJoin.
  ///
  /// In ar, this message translates to:
  /// **'{hours} و{minutes}'**
  String durationJoin(String hours, String minutes);

  /// No description provided for @homeTimeToStart.
  ///
  /// In ar, this message translates to:
  /// **'فاضل {duration} على بداية الوردية'**
  String homeTimeToStart(String duration);

  /// No description provided for @homeStartedAgo.
  ///
  /// In ar, this message translates to:
  /// **'الوردية بدأت من {duration}'**
  String homeStartedAgo(String duration);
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
