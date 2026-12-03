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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In ar, this message translates to:
  /// **'HR SaaS'**
  String get appName;

  /// No description provided for @commonSearch.
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get commonSearch;

  /// No description provided for @commonAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get commonAll;

  /// No description provided for @commonSave.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التغييرات'**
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

  /// No description provided for @commonApprove.
  ///
  /// In ar, this message translates to:
  /// **'موافقة'**
  String get commonApprove;

  /// No description provided for @commonReject.
  ///
  /// In ar, this message translates to:
  /// **'رفض'**
  String get commonReject;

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

  /// No description provided for @commonEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get commonEdit;

  /// No description provided for @commonAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get commonAdd;

  /// No description provided for @commonDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get commonDelete;

  /// No description provided for @commonView.
  ///
  /// In ar, this message translates to:
  /// **'عرض'**
  String get commonView;

  /// No description provided for @commonNext.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get commonNext;

  /// No description provided for @commonBack.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get commonBack;

  /// No description provided for @commonExportExcel.
  ///
  /// In ar, this message translates to:
  /// **'تصدير Excel'**
  String get commonExportExcel;

  /// No description provided for @commonExportPdf.
  ///
  /// In ar, this message translates to:
  /// **'تصدير PDF'**
  String get commonExportPdf;

  /// No description provided for @commonAllBranches.
  ///
  /// In ar, this message translates to:
  /// **'كل الفروع'**
  String get commonAllBranches;

  /// No description provided for @commonAllDepartments.
  ///
  /// In ar, this message translates to:
  /// **'كل الأقسام'**
  String get commonAllDepartments;

  /// No description provided for @commonAllTypes.
  ///
  /// In ar, this message translates to:
  /// **'كل الأنواع'**
  String get commonAllTypes;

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

  /// No description provided for @commonNoAccessTitle.
  ///
  /// In ar, this message translates to:
  /// **'مالكش صلاحية هنا'**
  String get commonNoAccessTitle;

  /// No description provided for @commonNoAccessBody.
  ///
  /// In ar, this message translates to:
  /// **'الصفحة دي للـ HR والإدارة بس. لو محتاج وصول كلّم مسؤول شركتك.'**
  String get commonNoAccessBody;

  /// No description provided for @commonOffline.
  ///
  /// In ar, this message translates to:
  /// **'مفيش اتصال بالإنترنت'**
  String get commonOffline;

  /// No description provided for @commonNote.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة'**
  String get commonNote;

  /// No description provided for @commonReason.
  ///
  /// In ar, this message translates to:
  /// **'السبب'**
  String get commonReason;

  /// No description provided for @commonOptional.
  ///
  /// In ar, this message translates to:
  /// **'اختياري'**
  String get commonOptional;

  /// No description provided for @commonRequired.
  ///
  /// In ar, this message translates to:
  /// **'مطلوب'**
  String get commonRequired;

  /// No description provided for @commonYes.
  ///
  /// In ar, this message translates to:
  /// **'أيوه'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In ar, this message translates to:
  /// **'لأ'**
  String get commonNo;

  /// No description provided for @commonMinutesShort.
  ///
  /// In ar, this message translates to:
  /// **'{n} د'**
  String commonMinutesShort(Object n);

  /// No description provided for @commonMetersShort.
  ///
  /// In ar, this message translates to:
  /// **'{n} م'**
  String commonMetersShort(Object n);

  /// No description provided for @commonHoursShort.
  ///
  /// In ar, this message translates to:
  /// **'{n} س'**
  String commonHoursShort(Object n);

  /// No description provided for @commonDaysCount.
  ///
  /// In ar, this message translates to:
  /// **'{n} يوم'**
  String commonDaysCount(Object n);

  /// No description provided for @commonShowingRange.
  ///
  /// In ar, this message translates to:
  /// **'عرض {from} – {to} من {total}'**
  String commonShowingRange(Object from, Object to, Object total);

  /// No description provided for @commonRowsPerPage.
  ///
  /// In ar, this message translates to:
  /// **'صفوف في الصفحة'**
  String get commonRowsPerPage;

  /// No description provided for @commonLastUpdated.
  ///
  /// In ar, this message translates to:
  /// **'آخر تحديث {time}'**
  String commonLastUpdated(Object time);

  /// No description provided for @commonLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get commonLanguage;

  /// No description provided for @commonLanguageToggle.
  ///
  /// In ar, this message translates to:
  /// **'English'**
  String get commonLanguageToggle;

  /// No description provided for @commonTheme.
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get commonTheme;

  /// No description provided for @commonThemeSystem.
  ///
  /// In ar, this message translates to:
  /// **'حسب الجهاز'**
  String get commonThemeSystem;

  /// No description provided for @commonThemeLight.
  ///
  /// In ar, this message translates to:
  /// **'فاتح'**
  String get commonThemeLight;

  /// No description provided for @commonThemeDark.
  ///
  /// In ar, this message translates to:
  /// **'داكن'**
  String get commonThemeDark;

  /// No description provided for @commonSignOut.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get commonSignOut;

  /// No description provided for @navMainMenu.
  ///
  /// In ar, this message translates to:
  /// **'القائمة الرئيسية'**
  String get navMainMenu;

  /// No description provided for @navOverview.
  ///
  /// In ar, this message translates to:
  /// **'نظرة عامة'**
  String get navOverview;

  /// No description provided for @navEmployees.
  ///
  /// In ar, this message translates to:
  /// **'الموظفين'**
  String get navEmployees;

  /// No description provided for @navAttendance.
  ///
  /// In ar, this message translates to:
  /// **'الحضور'**
  String get navAttendance;

  /// No description provided for @navLeaves.
  ///
  /// In ar, this message translates to:
  /// **'الإجازات'**
  String get navLeaves;

  /// No description provided for @navProjects.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع والتايم شيت'**
  String get navProjects;

  /// No description provided for @navEvaluations.
  ///
  /// In ar, this message translates to:
  /// **'التقييمات'**
  String get navEvaluations;

  /// No description provided for @navReports.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get navReports;

  /// No description provided for @navSettings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get navSettings;

  /// No description provided for @navTenants.
  ///
  /// In ar, this message translates to:
  /// **'الشركات'**
  String get navTenants;

  /// No description provided for @navPlans.
  ///
  /// In ar, this message translates to:
  /// **'الباقات والاشتراكات'**
  String get navPlans;

  /// No description provided for @navUsage.
  ///
  /// In ar, this message translates to:
  /// **'الاستخدام'**
  String get navUsage;

  /// No description provided for @navSupport.
  ///
  /// In ar, this message translates to:
  /// **'الدعم'**
  String get navSupport;

  /// No description provided for @navSaPanel.
  ///
  /// In ar, this message translates to:
  /// **'لوحة مالك المنتج'**
  String get navSaPanel;

  /// No description provided for @navProductTeam.
  ///
  /// In ar, this message translates to:
  /// **'فريق المنتج'**
  String get navProductTeam;

  /// No description provided for @navComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'قريبًا'**
  String get navComingSoon;

  /// No description provided for @roleEmployee.
  ///
  /// In ar, this message translates to:
  /// **'موظف'**
  String get roleEmployee;

  /// No description provided for @roleTeamLead.
  ///
  /// In ar, this message translates to:
  /// **'مدير مباشر'**
  String get roleTeamLead;

  /// No description provided for @roleProjectManager.
  ///
  /// In ar, this message translates to:
  /// **'مدير مشروع'**
  String get roleProjectManager;

  /// No description provided for @roleHr.
  ///
  /// In ar, this message translates to:
  /// **'موارد بشرية'**
  String get roleHr;

  /// No description provided for @roleCompanyAdmin.
  ///
  /// In ar, this message translates to:
  /// **'مسؤول الشركة'**
  String get roleCompanyAdmin;

  /// No description provided for @roleExecutive.
  ///
  /// In ar, this message translates to:
  /// **'إدارة عليا'**
  String get roleExecutive;

  /// No description provided for @roleSuperAdmin.
  ///
  /// In ar, this message translates to:
  /// **'مالك المنتج'**
  String get roleSuperAdmin;

  /// No description provided for @statusPresent.
  ///
  /// In ar, this message translates to:
  /// **'حاضر'**
  String get statusPresent;

  /// No description provided for @statusLate.
  ///
  /// In ar, this message translates to:
  /// **'متأخر'**
  String get statusLate;

  /// No description provided for @statusAbsent.
  ///
  /// In ar, this message translates to:
  /// **'غائب'**
  String get statusAbsent;

  /// No description provided for @statusLeave.
  ///
  /// In ar, this message translates to:
  /// **'إجازة'**
  String get statusLeave;

  /// No description provided for @statusRemote.
  ///
  /// In ar, this message translates to:
  /// **'عن بعد'**
  String get statusRemote;

  /// No description provided for @statusField.
  ///
  /// In ar, this message translates to:
  /// **'ميداني'**
  String get statusField;

  /// No description provided for @statusHoliday.
  ///
  /// In ar, this message translates to:
  /// **'عطلة رسمية'**
  String get statusHoliday;

  /// No description provided for @statusHalfDay.
  ///
  /// In ar, this message translates to:
  /// **'نصف يوم'**
  String get statusHalfDay;

  /// No description provided for @statusWeekend.
  ///
  /// In ar, this message translates to:
  /// **'عطلة أسبوعية'**
  String get statusWeekend;

  /// No description provided for @statusNotYet.
  ///
  /// In ar, this message translates to:
  /// **'لسه مسجّلش'**
  String get statusNotYet;

  /// No description provided for @statusMissingOut.
  ///
  /// In ar, this message translates to:
  /// **'ناقص'**
  String get statusMissingOut;

  /// No description provided for @statusOnTime.
  ///
  /// In ar, this message translates to:
  /// **'في الموعد'**
  String get statusOnTime;

  /// No description provided for @statusOutOfZone.
  ///
  /// In ar, this message translates to:
  /// **'خارج الدائرة'**
  String get statusOutOfZone;

  /// No description provided for @statusRejected.
  ///
  /// In ar, this message translates to:
  /// **'مرفوض'**
  String get statusRejected;

  /// No description provided for @statusLateUpload.
  ///
  /// In ar, this message translates to:
  /// **'رفع متأخر'**
  String get statusLateUpload;

  /// No description provided for @statusPendingManager.
  ///
  /// In ar, this message translates to:
  /// **'عند المدير'**
  String get statusPendingManager;

  /// No description provided for @statusPendingHr.
  ///
  /// In ar, this message translates to:
  /// **'بعد المدير · مستني HR'**
  String get statusPendingHr;

  /// No description provided for @statusApproved.
  ///
  /// In ar, this message translates to:
  /// **'اتوافق عليها'**
  String get statusApproved;

  /// No description provided for @statusRequestRejected.
  ///
  /// In ar, this message translates to:
  /// **'مرفوضة'**
  String get statusRequestRejected;

  /// No description provided for @statusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'اتلغت'**
  String get statusCancelled;

  /// No description provided for @workTypeOffice.
  ///
  /// In ar, this message translates to:
  /// **'مكتبي'**
  String get workTypeOffice;

  /// No description provided for @workTypeRemote.
  ///
  /// In ar, this message translates to:
  /// **'عن بعد'**
  String get workTypeRemote;

  /// No description provided for @workTypeField.
  ///
  /// In ar, this message translates to:
  /// **'ميداني'**
  String get workTypeField;

  /// No description provided for @workTypeHybrid.
  ///
  /// In ar, this message translates to:
  /// **'هجين'**
  String get workTypeHybrid;

  /// No description provided for @authTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get authTitle;

  /// No description provided for @authSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'لوحة تحكم الموارد البشرية'**
  String get authSubtitle;

  /// No description provided for @authCompanyCode.
  ///
  /// In ar, this message translates to:
  /// **'كود الشركة'**
  String get authCompanyCode;

  /// No description provided for @authCompanyCodeHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: NILE-TECH'**
  String get authCompanyCodeHint;

  /// No description provided for @authEmail.
  ///
  /// In ar, this message translates to:
  /// **'الإيميل'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة السر'**
  String get authPassword;

  /// No description provided for @authShowPassword.
  ///
  /// In ar, this message translates to:
  /// **'إظهار كلمة السر'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء كلمة السر'**
  String get authHidePassword;

  /// No description provided for @authSignIn.
  ///
  /// In ar, this message translates to:
  /// **'دخول'**
  String get authSignIn;

  /// No description provided for @authForgotPassword.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة السر؟'**
  String get authForgotPassword;

  /// No description provided for @authResetSent.
  ///
  /// In ar, this message translates to:
  /// **'بعتنالك لينك تغيير كلمة السر على الإيميل.'**
  String get authResetSent;

  /// No description provided for @authErrorCompanyNotFound.
  ///
  /// In ar, this message translates to:
  /// **'كود الشركة ده مش موجود أو الشركة موقوفة.'**
  String get authErrorCompanyNotFound;

  /// No description provided for @authErrorInvalidCredentials.
  ///
  /// In ar, this message translates to:
  /// **'الإيميل أو كلمة السر غلط.'**
  String get authErrorInvalidCredentials;

  /// No description provided for @authErrorWrongCompany.
  ///
  /// In ar, this message translates to:
  /// **'الحساب ده مش تبع الشركة دي.'**
  String get authErrorWrongCompany;

  /// No description provided for @authErrorGeneric.
  ///
  /// In ar, this message translates to:
  /// **'مقدرناش ندخلك دلوقتي. حاول تاني.'**
  String get authErrorGeneric;

  /// No description provided for @authSuperAdminLink.
  ///
  /// In ar, this message translates to:
  /// **'دخول مالك المنتج'**
  String get authSuperAdminLink;

  /// No description provided for @authSetPasswordTitle.
  ///
  /// In ar, this message translates to:
  /// **'اختار كلمة سر'**
  String get authSetPasswordTitle;

  /// No description provided for @authSetPasswordAction.
  ///
  /// In ar, this message translates to:
  /// **'حفظ ودخول'**
  String get authSetPasswordAction;

  /// No description provided for @authPasswordTooShort.
  ///
  /// In ar, this message translates to:
  /// **'كلمة السر لازم تكون ٨ حروف على الأقل.'**
  String get authPasswordTooShort;

  /// No description provided for @authSessionExpired.
  ///
  /// In ar, this message translates to:
  /// **'الجلسة خلصت، سجّل دخول تاني.'**
  String get authSessionExpired;

  /// No description provided for @overviewTitle.
  ///
  /// In ar, this message translates to:
  /// **'لوحة اليوم'**
  String get overviewTitle;

  /// No description provided for @overviewSearchEmployee.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن موظف'**
  String get overviewSearchEmployee;

  /// No description provided for @overviewOfEmployees.
  ///
  /// In ar, this message translates to:
  /// **'من {n} موظف'**
  String overviewOfEmployees(Object n);

  /// No description provided for @overviewAvgLate.
  ///
  /// In ar, this message translates to:
  /// **'متوسط {n} دقيقة'**
  String overviewAvgLate(Object n);

  /// No description provided for @overviewRemoteWithPlan.
  ///
  /// In ar, this message translates to:
  /// **'{n} بعتوا خطة اليوم'**
  String overviewRemoteWithPlan(Object n);

  /// No description provided for @overviewFieldVisits.
  ///
  /// In ar, this message translates to:
  /// **'{n} زيارات جارية'**
  String overviewFieldVisits(Object n);

  /// No description provided for @overviewSickLeave.
  ///
  /// In ar, this message translates to:
  /// **'{n} مرضية'**
  String overviewSickLeave(Object n);

  /// No description provided for @overviewAbsentNoPermission.
  ///
  /// In ar, this message translates to:
  /// **'بدون إذن'**
  String get overviewAbsentNoPermission;

  /// No description provided for @overviewNotYetHint.
  ///
  /// In ar, this message translates to:
  /// **'لسه في وقت الوردية'**
  String get overviewNotYetHint;

  /// No description provided for @overviewBranchMap.
  ///
  /// In ar, this message translates to:
  /// **'مواقع آخر تسجيل'**
  String get overviewBranchMap;

  /// No description provided for @overviewOpenFullMap.
  ///
  /// In ar, this message translates to:
  /// **'فتح الخريطة الكاملة'**
  String get overviewOpenFullMap;

  /// No description provided for @overviewBranchMapA11y.
  ///
  /// In ar, this message translates to:
  /// **'خريطة الفروع وعدد الحاضرين في كل فرع'**
  String get overviewBranchMapA11y;

  /// No description provided for @overviewAlerts.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات'**
  String get overviewAlerts;

  /// No description provided for @overviewAlertsNew.
  ///
  /// In ar, this message translates to:
  /// **'{n} جديدة'**
  String overviewAlertsNew(Object n);

  /// No description provided for @overviewAlertMock.
  ///
  /// In ar, this message translates to:
  /// **'تلاعب محتمل في الموقع'**
  String get overviewAlertMock;

  /// No description provided for @overviewAlertMockBody.
  ///
  /// In ar, this message translates to:
  /// **'جهاز {name} بلّغ عن Mock Location الساعة {time} — التسجيل اترفض.'**
  String overviewAlertMockBody(Object name, Object time);

  /// No description provided for @overviewAlertAbsence.
  ///
  /// In ar, this message translates to:
  /// **'غياب متكرر'**
  String get overviewAlertAbsence;

  /// No description provided for @overviewAlertAbsenceBody.
  ///
  /// In ar, this message translates to:
  /// **'{name} غاب {n} أيام في آخر ١٠ أيام عمل.'**
  String overviewAlertAbsenceBody(Object name, Object n);

  /// No description provided for @overviewAlertDevice.
  ///
  /// In ar, this message translates to:
  /// **'طلب تغيير جهاز'**
  String get overviewAlertDevice;

  /// No description provided for @overviewAlertDeviceBody.
  ///
  /// In ar, this message translates to:
  /// **'{name} عايز يربط جهاز جديد بدل القديم.'**
  String overviewAlertDeviceBody(Object name);

  /// No description provided for @overviewNoAlerts.
  ///
  /// In ar, this message translates to:
  /// **'مفيش تنبيهات النهارده'**
  String get overviewNoAlerts;

  /// No description provided for @overviewPending.
  ///
  /// In ar, this message translates to:
  /// **'مستني موافقتك'**
  String get overviewPending;

  /// No description provided for @overviewPendingLeaves.
  ///
  /// In ar, this message translates to:
  /// **'طلبات إجازة'**
  String get overviewPendingLeaves;

  /// No description provided for @overviewPendingRegularizations.
  ///
  /// In ar, this message translates to:
  /// **'تصحيحات حضور'**
  String get overviewPendingRegularizations;

  /// No description provided for @overviewPendingExceptions.
  ///
  /// In ar, this message translates to:
  /// **'استثناءات موقع'**
  String get overviewPendingExceptions;

  /// No description provided for @overviewPendingTimesheets.
  ///
  /// In ar, this message translates to:
  /// **'تايم شيت للمراجعة'**
  String get overviewPendingTimesheets;

  /// No description provided for @overviewPendingDevices.
  ///
  /// In ar, this message translates to:
  /// **'أجهزة مستنية موافقة'**
  String get overviewPendingDevices;

  /// No description provided for @overviewTrend.
  ///
  /// In ar, this message translates to:
  /// **'نسبة الحضور · آخر ١٤ يوم عمل'**
  String get overviewTrend;

  /// No description provided for @overviewTrendSummary.
  ///
  /// In ar, this message translates to:
  /// **'في آخر {days} يوم عمل: متوسط {onTime} في الموعد و{late} متأخر يوميًا.'**
  String overviewTrendSummary(Object days, Object onTime, Object late);

  /// No description provided for @overviewFieldVisitsLabel.
  ///
  /// In ar, this message translates to:
  /// **'زيارات ميدانية'**
  String get overviewFieldVisitsLabel;

  /// No description provided for @employeesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الموظفين'**
  String get employeesTitle;

  /// No description provided for @employeesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{n} موظف · {branches} فروع · {departments} أقسام'**
  String employeesSubtitle(Object n, Object branches, Object departments);

  /// No description provided for @employeesImport.
  ///
  /// In ar, this message translates to:
  /// **'استيراد من Excel'**
  String get employeesImport;

  /// No description provided for @employeesInvite.
  ///
  /// In ar, this message translates to:
  /// **'دعوة بالإيميل'**
  String get employeesInvite;

  /// No description provided for @employeesAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة موظف'**
  String get employeesAdd;

  /// No description provided for @employeesSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'الاسم، الإيميل أو الرقم الوظيفي'**
  String get employeesSearchHint;

  /// No description provided for @employeesType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الموظف'**
  String get employeesType;

  /// No description provided for @employeesColEmployee.
  ///
  /// In ar, this message translates to:
  /// **'الموظف'**
  String get employeesColEmployee;

  /// No description provided for @employeesColDepartment.
  ///
  /// In ar, this message translates to:
  /// **'القسم'**
  String get employeesColDepartment;

  /// No description provided for @employeesColManager.
  ///
  /// In ar, this message translates to:
  /// **'المدير'**
  String get employeesColManager;

  /// No description provided for @employeesColType.
  ///
  /// In ar, this message translates to:
  /// **'النوع'**
  String get employeesColType;

  /// No description provided for @employeesColShift.
  ///
  /// In ar, this message translates to:
  /// **'الوردية'**
  String get employeesColShift;

  /// No description provided for @employeesColToday.
  ///
  /// In ar, this message translates to:
  /// **'النهارده'**
  String get employeesColToday;

  /// No description provided for @employeesColDevice.
  ///
  /// In ar, this message translates to:
  /// **'الجهاز'**
  String get employeesColDevice;

  /// No description provided for @employeesColBranch.
  ///
  /// In ar, this message translates to:
  /// **'الفرع'**
  String get employeesColBranch;

  /// No description provided for @employeesDevicePending.
  ///
  /// In ar, this message translates to:
  /// **'طلب تغيير معلّق'**
  String get employeesDevicePending;

  /// No description provided for @employeesDeviceNone.
  ///
  /// In ar, this message translates to:
  /// **'مفيش جهاز'**
  String get employeesDeviceNone;

  /// No description provided for @employeesDeviceMock.
  ///
  /// In ar, this message translates to:
  /// **'محاولة Mock'**
  String get employeesDeviceMock;

  /// No description provided for @employeesInvited.
  ///
  /// In ar, this message translates to:
  /// **'مدعو'**
  String get employeesInvited;

  /// No description provided for @employeesEmpty.
  ///
  /// In ar, this message translates to:
  /// **'مفيش موظفين بالفلاتر دي'**
  String get employeesEmpty;

  /// No description provided for @employeesFormTitleNew.
  ///
  /// In ar, this message translates to:
  /// **'موظف جديد'**
  String get employeesFormTitleNew;

  /// No description provided for @employeesFormTitleEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل بيانات الموظف'**
  String get employeesFormTitleEdit;

  /// No description provided for @employeesFieldNameAr.
  ///
  /// In ar, this message translates to:
  /// **'الاسم بالعربي'**
  String get employeesFieldNameAr;

  /// No description provided for @employeesFieldNameEn.
  ///
  /// In ar, this message translates to:
  /// **'الاسم بالإنجليزي'**
  String get employeesFieldNameEn;

  /// No description provided for @employeesFieldEmail.
  ///
  /// In ar, this message translates to:
  /// **'الإيميل'**
  String get employeesFieldEmail;

  /// No description provided for @employeesFieldPhone.
  ///
  /// In ar, this message translates to:
  /// **'الموبايل'**
  String get employeesFieldPhone;

  /// No description provided for @employeesFieldEmployeeNo.
  ///
  /// In ar, this message translates to:
  /// **'الرقم الوظيفي'**
  String get employeesFieldEmployeeNo;

  /// No description provided for @employeesFieldJobTitle.
  ///
  /// In ar, this message translates to:
  /// **'المسمى الوظيفي'**
  String get employeesFieldJobTitle;

  /// No description provided for @employeesFieldHiredAt.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ التعيين'**
  String get employeesFieldHiredAt;

  /// No description provided for @employeesFieldWorkType.
  ///
  /// In ar, this message translates to:
  /// **'نوع العمل'**
  String get employeesFieldWorkType;

  /// No description provided for @employeesFieldHybridSchedule.
  ///
  /// In ar, this message translates to:
  /// **'جدول الهجين'**
  String get employeesFieldHybridSchedule;

  /// No description provided for @employeesFieldSites.
  ///
  /// In ar, this message translates to:
  /// **'المواقع المسموحة'**
  String get employeesFieldSites;

  /// No description provided for @employeesFieldStatus.
  ///
  /// In ar, this message translates to:
  /// **'الحالة'**
  String get employeesFieldStatus;

  /// No description provided for @employeesEmailOrPhone.
  ///
  /// In ar, this message translates to:
  /// **'لازم إيميل أو موبايل'**
  String get employeesEmailOrPhone;

  /// No description provided for @employeesInvalidEmail.
  ///
  /// In ar, this message translates to:
  /// **'الإيميل مش صحيح'**
  String get employeesInvalidEmail;

  /// No description provided for @employeesSaved.
  ///
  /// In ar, this message translates to:
  /// **'اتحفظ'**
  String get employeesSaved;

  /// No description provided for @employeesInviteSent.
  ///
  /// In ar, this message translates to:
  /// **'اتبعتت {n} دعوة'**
  String employeesInviteSent(Object n);

  /// No description provided for @employeesInviteUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الدعوات مش متاح لسه على السيرفر. الموظفين اتحفظوا ومستنيين الدعوة.'**
  String get employeesInviteUnavailable;

  /// No description provided for @employeesStatusActive.
  ///
  /// In ar, this message translates to:
  /// **'نشط'**
  String get employeesStatusActive;

  /// No description provided for @employeesStatusInvited.
  ///
  /// In ar, this message translates to:
  /// **'مدعو'**
  String get employeesStatusInvited;

  /// No description provided for @employeesStatusSuspended.
  ///
  /// In ar, this message translates to:
  /// **'موقوف'**
  String get employeesStatusSuspended;

  /// No description provided for @employeesStatusTerminated.
  ///
  /// In ar, this message translates to:
  /// **'انتهى التعاقد'**
  String get employeesStatusTerminated;

  /// No description provided for @employeesHybridOffice.
  ///
  /// In ar, this message translates to:
  /// **'مكتب'**
  String get employeesHybridOffice;

  /// No description provided for @employeesHybridRemote.
  ///
  /// In ar, this message translates to:
  /// **'بيت'**
  String get employeesHybridRemote;

  /// No description provided for @importTitle.
  ///
  /// In ar, this message translates to:
  /// **'استيراد الموظفين من Excel'**
  String get importTitle;

  /// No description provided for @importStep1.
  ///
  /// In ar, this message translates to:
  /// **'نزّل القالب'**
  String get importStep1;

  /// No description provided for @importStep2.
  ///
  /// In ar, this message translates to:
  /// **'ارفع الملف'**
  String get importStep2;

  /// No description provided for @importStep3.
  ///
  /// In ar, this message translates to:
  /// **'راجع واستورد'**
  String get importStep3;

  /// No description provided for @importDownloadTemplate.
  ///
  /// In ar, this message translates to:
  /// **'تنزيل القالب'**
  String get importDownloadTemplate;

  /// No description provided for @importPickFile.
  ///
  /// In ar, this message translates to:
  /// **'اختار ملف .xlsx'**
  String get importPickFile;

  /// No description provided for @importRows.
  ///
  /// In ar, this message translates to:
  /// **'{n} صف'**
  String importRows(Object n);

  /// No description provided for @importValid.
  ///
  /// In ar, this message translates to:
  /// **'{n} صالح'**
  String importValid(Object n);

  /// No description provided for @importErrors.
  ///
  /// In ar, this message translates to:
  /// **'{n} خطأ'**
  String importErrors(Object n);

  /// No description provided for @importCommit.
  ///
  /// In ar, this message translates to:
  /// **'استيراد {n} موظف'**
  String importCommit(Object n);

  /// No description provided for @importDone.
  ///
  /// In ar, this message translates to:
  /// **'اتضاف {n} موظف'**
  String importDone(Object n);

  /// No description provided for @importFixErrors.
  ///
  /// In ar, this message translates to:
  /// **'صلّح الأخطاء في الملف وارفعه تاني.'**
  String get importFixErrors;

  /// No description provided for @importRow.
  ///
  /// In ar, this message translates to:
  /// **'صف {n}'**
  String importRow(Object n);

  /// No description provided for @importErrRequired.
  ///
  /// In ar, this message translates to:
  /// **'مطلوب'**
  String get importErrRequired;

  /// No description provided for @importErrEmailOrPhone.
  ///
  /// In ar, this message translates to:
  /// **'لازم إيميل أو موبايل'**
  String get importErrEmailOrPhone;

  /// No description provided for @importErrInvalid.
  ///
  /// In ar, this message translates to:
  /// **'قيمة مش صحيحة'**
  String get importErrInvalid;

  /// No description provided for @importErrDuplicate.
  ///
  /// In ar, this message translates to:
  /// **'مكرر'**
  String get importErrDuplicate;

  /// No description provided for @importErrNotFound.
  ///
  /// In ar, this message translates to:
  /// **'مش موجود'**
  String get importErrNotFound;

  /// No description provided for @importSendInvites.
  ///
  /// In ar, this message translates to:
  /// **'ابعت الدعوات دلوقتي'**
  String get importSendInvites;

  /// No description provided for @profileManager.
  ///
  /// In ar, this message translates to:
  /// **'المدير: {name}'**
  String profileManager(Object name);

  /// No description provided for @profileHiredSince.
  ///
  /// In ar, this message translates to:
  /// **'معيّن من {date}'**
  String profileHiredSince(Object date);

  /// No description provided for @profileResetDevice.
  ///
  /// In ar, this message translates to:
  /// **'إعادة ربط الجهاز'**
  String get profileResetDevice;

  /// No description provided for @profileResetDeviceConfirm.
  ///
  /// In ar, this message translates to:
  /// **'الجهاز الحالي هيتلغى، وأول جهاز يدخل بعد كده هيتربط. متأكد؟'**
  String get profileResetDeviceConfirm;

  /// No description provided for @profileResetDeviceDone.
  ///
  /// In ar, this message translates to:
  /// **'اتلغى ربط الجهاز'**
  String get profileResetDeviceDone;

  /// No description provided for @profileEdit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل البيانات'**
  String get profileEdit;

  /// No description provided for @profileTabOverview.
  ///
  /// In ar, this message translates to:
  /// **'نظرة عامة'**
  String get profileTabOverview;

  /// No description provided for @profileTabAttendance.
  ///
  /// In ar, this message translates to:
  /// **'الحضور'**
  String get profileTabAttendance;

  /// No description provided for @profileTabLeaves.
  ///
  /// In ar, this message translates to:
  /// **'الإجازات'**
  String get profileTabLeaves;

  /// No description provided for @profileTabProjects.
  ///
  /// In ar, this message translates to:
  /// **'المشاريع'**
  String get profileTabProjects;

  /// No description provided for @profileTabEvaluations.
  ///
  /// In ar, this message translates to:
  /// **'التقييمات'**
  String get profileTabEvaluations;

  /// No description provided for @profileTabAudit.
  ///
  /// In ar, this message translates to:
  /// **'سجل التدقيق'**
  String get profileTabAudit;

  /// No description provided for @profileRecentCheckins.
  ///
  /// In ar, this message translates to:
  /// **'آخر تسجيلات الحضور'**
  String get profileRecentCheckins;

  /// No description provided for @profilePrivacyNote.
  ///
  /// In ar, this message translates to:
  /// **'الإحداثيات بتتمسح بعد ٩٠ يوم · ظاهرة للمدير والـ HR بس'**
  String get profilePrivacyNote;

  /// No description provided for @profileColDay.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get profileColDay;

  /// No description provided for @profileColIn.
  ///
  /// In ar, this message translates to:
  /// **'حضور'**
  String get profileColIn;

  /// No description provided for @profileColOut.
  ///
  /// In ar, this message translates to:
  /// **'انصراف'**
  String get profileColOut;

  /// No description provided for @profileColPlace.
  ///
  /// In ar, this message translates to:
  /// **'المكان · المسافة'**
  String get profileColPlace;

  /// No description provided for @profileColMethod.
  ///
  /// In ar, this message translates to:
  /// **'الطريقة'**
  String get profileColMethod;

  /// No description provided for @profileColStatus.
  ///
  /// In ar, this message translates to:
  /// **'الحالة'**
  String get profileColStatus;

  /// No description provided for @profileNoOut.
  ///
  /// In ar, this message translates to:
  /// **'مفيش'**
  String get profileNoOut;

  /// No description provided for @profileHome.
  ///
  /// In ar, this message translates to:
  /// **'البيت · بدون دائرة'**
  String get profileHome;

  /// No description provided for @profileStatDays.
  ///
  /// In ar, this message translates to:
  /// **'أيام حضور ({month})'**
  String profileStatDays(Object month);

  /// No description provided for @profileStatLate.
  ///
  /// In ar, this message translates to:
  /// **'تأخير'**
  String get profileStatLate;

  /// No description provided for @profileStatOvertime.
  ///
  /// In ar, this message translates to:
  /// **'ساعات إضافية'**
  String get profileStatOvertime;

  /// No description provided for @profileStatProjectHours.
  ///
  /// In ar, this message translates to:
  /// **'ساعات المشاريع'**
  String get profileStatProjectHours;

  /// No description provided for @profileLeavesAndEval.
  ///
  /// In ar, this message translates to:
  /// **'الإجازات والتقييم'**
  String get profileLeavesAndEval;

  /// No description provided for @profileLastEvaluation.
  ///
  /// In ar, this message translates to:
  /// **'آخر تقييم'**
  String get profileLastEvaluation;

  /// No description provided for @profileProjectOngoing.
  ///
  /// In ar, this message translates to:
  /// **'جاري'**
  String get profileProjectOngoing;

  /// No description provided for @profileProjectScore.
  ///
  /// In ar, this message translates to:
  /// **'تقييم {n}'**
  String profileProjectScore(Object n);

  /// No description provided for @profileDevice.
  ///
  /// In ar, this message translates to:
  /// **'الجهاز المربوط'**
  String get profileDevice;

  /// No description provided for @profileApproveDevice.
  ///
  /// In ar, this message translates to:
  /// **'الموافقة على الجهاز الجديد'**
  String get profileApproveDevice;

  /// No description provided for @attendanceTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحضور'**
  String get attendanceTitle;

  /// No description provided for @attendanceLiveSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{date} · تحديث لحظي'**
  String attendanceLiveSubtitle(Object date);

  /// No description provided for @attendanceTabLive.
  ///
  /// In ar, this message translates to:
  /// **'لحظي'**
  String get attendanceTabLive;

  /// No description provided for @attendanceTabMonthly.
  ///
  /// In ar, this message translates to:
  /// **'السجل الشهري'**
  String get attendanceTabMonthly;

  /// No description provided for @attendanceTabRegularizations.
  ///
  /// In ar, this message translates to:
  /// **'التصحيحات'**
  String get attendanceTabRegularizations;

  /// No description provided for @attendanceTabExceptions.
  ///
  /// In ar, this message translates to:
  /// **'الاستثناءات'**
  String get attendanceTabExceptions;

  /// No description provided for @attendanceMapA11y.
  ///
  /// In ar, this message translates to:
  /// **'خريطة الموقع ودائرته ومواقع تسجيل الحضور'**
  String get attendanceMapA11y;

  /// No description provided for @attendanceCircleLabel.
  ///
  /// In ar, this message translates to:
  /// **'{site} · دائرة {r} م'**
  String attendanceCircleLabel(Object site, Object r);

  /// No description provided for @attendanceLegendOutRejected.
  ///
  /// In ar, this message translates to:
  /// **'خارج الدائرة / مرفوض'**
  String get attendanceLegendOutRejected;

  /// No description provided for @attendanceMapPrivacy.
  ///
  /// In ar, this message translates to:
  /// **'النقط هي مكان التسجيل لحظة الحضور بس — مفيش تتبع مستمر.'**
  String get attendanceMapPrivacy;

  /// No description provided for @attendanceFeed.
  ///
  /// In ar, this message translates to:
  /// **'آخر التسجيلات'**
  String get attendanceFeed;

  /// No description provided for @attendanceFeedLive.
  ///
  /// In ar, this message translates to:
  /// **'مباشر'**
  String get attendanceFeedLive;

  /// No description provided for @attendanceFeedEmpty.
  ///
  /// In ar, this message translates to:
  /// **'مفيش تسجيلات النهارده لسه'**
  String get attendanceFeedEmpty;

  /// No description provided for @attendanceFeedPendingManager.
  ///
  /// In ar, this message translates to:
  /// **'مستني موافقة المدير'**
  String get attendanceFeedPendingManager;

  /// No description provided for @attendanceFeedOffline.
  ///
  /// In ar, this message translates to:
  /// **'سُجّل {captured} وهو Offline، اترفع {uploaded}'**
  String attendanceFeedOffline(Object captured, Object uploaded);

  /// No description provided for @attendanceFeedMock.
  ///
  /// In ar, this message translates to:
  /// **'Mock Location اتكشف · التسجيل اترفض'**
  String get attendanceFeedMock;

  /// No description provided for @attendanceFeedHome.
  ///
  /// In ar, this message translates to:
  /// **'البيت · موقع مسجّل'**
  String get attendanceFeedHome;

  /// No description provided for @attendanceFromSite.
  ///
  /// In ar, this message translates to:
  /// **'{m} م من {site}'**
  String attendanceFromSite(Object m, Object site);

  /// No description provided for @attendanceDecisionNote.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة للموظف (اختياري)'**
  String get attendanceDecisionNote;

  /// No description provided for @attendanceApproved.
  ///
  /// In ar, this message translates to:
  /// **'اتقبل'**
  String get attendanceApproved;

  /// No description provided for @attendanceRejectedDone.
  ///
  /// In ar, this message translates to:
  /// **'اترفض'**
  String get attendanceRejectedDone;

  /// No description provided for @attendanceRegRequested.
  ///
  /// In ar, this message translates to:
  /// **'المطلوب'**
  String get attendanceRegRequested;

  /// No description provided for @attendanceMonth.
  ///
  /// In ar, this message translates to:
  /// **'الشهر'**
  String get attendanceMonth;

  /// No description provided for @attendanceColWorked.
  ///
  /// In ar, this message translates to:
  /// **'ساعات العمل'**
  String get attendanceColWorked;

  /// No description provided for @attendanceColLate.
  ///
  /// In ar, this message translates to:
  /// **'تأخير'**
  String get attendanceColLate;

  /// No description provided for @attendanceColOvertime.
  ///
  /// In ar, this message translates to:
  /// **'إضافي'**
  String get attendanceColOvertime;

  /// No description provided for @attendanceNoExceptions.
  ///
  /// In ar, this message translates to:
  /// **'مفيش استثناءات مستنية'**
  String get attendanceNoExceptions;

  /// No description provided for @attendanceNoRegularizations.
  ///
  /// In ar, this message translates to:
  /// **'مفيش تصحيحات مستنية'**
  String get attendanceNoRegularizations;

  /// No description provided for @leavesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإجازات'**
  String get leavesTitle;

  /// No description provided for @leavesSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{pending} طلب مستني · {today} في إجازة النهارده'**
  String leavesSubtitle(Object pending, Object today);

  /// No description provided for @leavesTabRequests.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات'**
  String get leavesTabRequests;

  /// No description provided for @leavesTabBalances.
  ///
  /// In ar, this message translates to:
  /// **'الأرصدة'**
  String get leavesTabBalances;

  /// No description provided for @leavesTabPolicies.
  ///
  /// In ar, this message translates to:
  /// **'السياسات'**
  String get leavesTabPolicies;

  /// No description provided for @leavesTabHolidays.
  ///
  /// In ar, this message translates to:
  /// **'العطلات'**
  String get leavesTabHolidays;

  /// No description provided for @leavesSelected.
  ///
  /// In ar, this message translates to:
  /// **'{n} متحددين'**
  String leavesSelected(Object n);

  /// No description provided for @leavesSelectedHint.
  ///
  /// In ar, this message translates to:
  /// **'· وافق عليهم المدير المباشر'**
  String get leavesSelectedHint;

  /// No description provided for @leavesApproveSelected.
  ///
  /// In ar, this message translates to:
  /// **'اعتماد المحدد'**
  String get leavesApproveSelected;

  /// No description provided for @leavesRejectSelected.
  ///
  /// In ar, this message translates to:
  /// **'رفض المحدد'**
  String get leavesRejectSelected;

  /// No description provided for @leavesColEmployee.
  ///
  /// In ar, this message translates to:
  /// **'الموظف'**
  String get leavesColEmployee;

  /// No description provided for @leavesColTypeDuration.
  ///
  /// In ar, this message translates to:
  /// **'النوع والمدة'**
  String get leavesColTypeDuration;

  /// No description provided for @leavesColDates.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get leavesColDates;

  /// No description provided for @leavesColBalance.
  ///
  /// In ar, this message translates to:
  /// **'الرصيد'**
  String get leavesColBalance;

  /// No description provided for @leavesColPath.
  ///
  /// In ar, this message translates to:
  /// **'المسار'**
  String get leavesColPath;

  /// No description provided for @leavesColNotes.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات'**
  String get leavesColNotes;

  /// No description provided for @leavesTypeDays.
  ///
  /// In ar, this message translates to:
  /// **'{type} · {n} يوم'**
  String leavesTypeDays(Object type, Object n);

  /// No description provided for @leavesCalendar.
  ///
  /// In ar, this message translates to:
  /// **'تقويم {month}'**
  String leavesCalendar(Object month);

  /// No description provided for @leavesCalendarLegend.
  ///
  /// In ar, this message translates to:
  /// **'عدد اللي في إجازة'**
  String get leavesCalendarLegend;

  /// No description provided for @leavesOnLeaveCount.
  ///
  /// In ar, this message translates to:
  /// **'{n} في إجازة'**
  String leavesOnLeaveCount(Object n);

  /// No description provided for @leavesUpcomingHolidays.
  ///
  /// In ar, this message translates to:
  /// **'العطلات الرسمية الجاية'**
  String get leavesUpcomingHolidays;

  /// No description provided for @leavesHolidaysNote.
  ///
  /// In ar, this message translates to:
  /// **'بتتعدّل من الإعدادات حسب قرارات مجلس الوزراء.'**
  String get leavesHolidaysNote;

  /// No description provided for @leavesConflictWith.
  ///
  /// In ar, this message translates to:
  /// **'تعارض مع {name} {date}'**
  String leavesConflictWith(Object name, Object date);

  /// No description provided for @leavesBulkDone.
  ///
  /// In ar, this message translates to:
  /// **'اتخذ قرار في {done} طلب، واتساب {skipped}'**
  String leavesBulkDone(Object done, Object skipped);

  /// No description provided for @leavesNoRequests.
  ///
  /// In ar, this message translates to:
  /// **'مفيش طلبات مستنية'**
  String get leavesNoRequests;

  /// No description provided for @leavesBalanceEntitled.
  ///
  /// In ar, this message translates to:
  /// **'المستحق'**
  String get leavesBalanceEntitled;

  /// No description provided for @leavesBalanceCarried.
  ///
  /// In ar, this message translates to:
  /// **'مرحّل'**
  String get leavesBalanceCarried;

  /// No description provided for @leavesBalanceAdjusted.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get leavesBalanceAdjusted;

  /// No description provided for @leavesBalanceUsed.
  ///
  /// In ar, this message translates to:
  /// **'المستخدم'**
  String get leavesBalanceUsed;

  /// No description provided for @leavesBalancePending.
  ///
  /// In ar, this message translates to:
  /// **'معلّق'**
  String get leavesBalancePending;

  /// No description provided for @leavesBalanceAvailable.
  ///
  /// In ar, this message translates to:
  /// **'المتاح'**
  String get leavesBalanceAvailable;

  /// No description provided for @leavesAdjust.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الرصيد'**
  String get leavesAdjust;

  /// No description provided for @leavesAdjustHint.
  ///
  /// In ar, this message translates to:
  /// **'التعديل بيتسجل في سجل التدقيق'**
  String get leavesAdjustHint;

  /// No description provided for @leavesHolidayAdd.
  ///
  /// In ar, this message translates to:
  /// **'إضافة عطلة'**
  String get leavesHolidayAdd;

  /// No description provided for @leavesHolidayDate.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get leavesHolidayDate;

  /// No description provided for @leavesHolidayName.
  ///
  /// In ar, this message translates to:
  /// **'اسم العطلة'**
  String get leavesHolidayName;

  /// No description provided for @leavesYear.
  ///
  /// In ar, this message translates to:
  /// **'السنة'**
  String get leavesYear;

  /// No description provided for @settingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settingsTitle;

  /// No description provided for @settingsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'{tenant} · كل التغييرات بتتسجل في سجل التدقيق'**
  String settingsSubtitle(Object tenant);

  /// No description provided for @settingsTabSites.
  ///
  /// In ar, this message translates to:
  /// **'المواقع والدوائر'**
  String get settingsTabSites;

  /// No description provided for @settingsTabShifts.
  ///
  /// In ar, this message translates to:
  /// **'الورديات'**
  String get settingsTabShifts;

  /// No description provided for @settingsTabLeavePolicies.
  ///
  /// In ar, this message translates to:
  /// **'سياسات الإجازات'**
  String get settingsTabLeavePolicies;

  /// No description provided for @settingsTabCriteria.
  ///
  /// In ar, this message translates to:
  /// **'معايير التقييم'**
  String get settingsTabCriteria;

  /// No description provided for @settingsTabRoles.
  ///
  /// In ar, this message translates to:
  /// **'الأدوار والصلاحيات'**
  String get settingsTabRoles;

  /// No description provided for @settingsTabAntiCheat.
  ///
  /// In ar, this message translates to:
  /// **'منع التلاعب'**
  String get settingsTabAntiCheat;

  /// No description provided for @settingsTabAudit.
  ///
  /// In ar, this message translates to:
  /// **'سجل التدقيق'**
  String get settingsTabAudit;

  /// No description provided for @settingsTabCompany.
  ///
  /// In ar, this message translates to:
  /// **'بيانات الشركة'**
  String get settingsTabCompany;

  /// No description provided for @settingsSites.
  ///
  /// In ar, this message translates to:
  /// **'المواقع · {n}'**
  String settingsSites(Object n);

  /// No description provided for @settingsAddSite.
  ///
  /// In ar, this message translates to:
  /// **'+ موقع'**
  String get settingsAddSite;

  /// No description provided for @settingsSiteBranch.
  ///
  /// In ar, this message translates to:
  /// **'فرع'**
  String get settingsSiteBranch;

  /// No description provided for @settingsSiteClient.
  ///
  /// In ar, this message translates to:
  /// **'عميل'**
  String get settingsSiteClient;

  /// No description provided for @settingsSiteOther.
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get settingsSiteOther;

  /// No description provided for @settingsSiteMeta.
  ///
  /// In ar, this message translates to:
  /// **'{kind} · {r} م'**
  String settingsSiteMeta(Object kind, Object r);

  /// No description provided for @settingsSiteMapA11y.
  ///
  /// In ar, this message translates to:
  /// **'الدائرة حوالين {site} بنصف قطر {r} متر'**
  String settingsSiteMapA11y(Object site, Object r);

  /// No description provided for @settingsRadius.
  ///
  /// In ar, this message translates to:
  /// **'نصف قطر الدائرة · {r} متر'**
  String settingsRadius(Object r);

  /// No description provided for @settingsCoordinates.
  ///
  /// In ar, this message translates to:
  /// **'الإحداثيات'**
  String get settingsCoordinates;

  /// No description provided for @settingsLatitude.
  ///
  /// In ar, this message translates to:
  /// **'خط العرض'**
  String get settingsLatitude;

  /// No description provided for @settingsLongitude.
  ///
  /// In ar, this message translates to:
  /// **'خط الطول'**
  String get settingsLongitude;

  /// No description provided for @settingsMethods.
  ///
  /// In ar, this message translates to:
  /// **'طرق التسجيل المسموحة'**
  String get settingsMethods;

  /// No description provided for @settingsMethodGps.
  ///
  /// In ar, this message translates to:
  /// **'GPS داخل الدائرة'**
  String get settingsMethodGps;

  /// No description provided for @settingsMethodQr.
  ///
  /// In ar, this message translates to:
  /// **'QR كود على الباب'**
  String get settingsMethodQr;

  /// No description provided for @settingsMethodWifi.
  ///
  /// In ar, this message translates to:
  /// **'Wi-Fi الشركة'**
  String get settingsMethodWifi;

  /// No description provided for @settingsOutOfZone.
  ///
  /// In ar, this message translates to:
  /// **'لو الموظف برّه الدائرة'**
  String get settingsOutOfZone;

  /// No description provided for @settingsOutOfZoneReject.
  ///
  /// In ar, this message translates to:
  /// **'رفض التسجيل'**
  String get settingsOutOfZoneReject;

  /// No description provided for @settingsOutOfZoneException.
  ///
  /// In ar, this message translates to:
  /// **'قبوله كاستثناء بموافقة المدير'**
  String get settingsOutOfZoneException;

  /// No description provided for @settingsAccuracyNote.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأقصى لدقة الـ GPS: ±{m} م · المحاولة بتتسجل في الحالتين'**
  String settingsAccuracyNote(Object m);

  /// No description provided for @settingsSiteName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الموقع'**
  String get settingsSiteName;

  /// No description provided for @settingsSiteKind.
  ///
  /// In ar, this message translates to:
  /// **'النوع'**
  String get settingsSiteKind;

  /// No description provided for @settingsSiteClientName.
  ///
  /// In ar, this message translates to:
  /// **'اسم العميل'**
  String get settingsSiteClientName;

  /// No description provided for @settingsSiteActive.
  ///
  /// In ar, this message translates to:
  /// **'الموقع شغال'**
  String get settingsSiteActive;

  /// No description provided for @settingsDragHint.
  ///
  /// In ar, this message translates to:
  /// **'اضغط على الخريطة عشان تحرّك مركز الدائرة'**
  String get settingsDragHint;

  /// No description provided for @settingsSaved.
  ///
  /// In ar, this message translates to:
  /// **'اتحفظ'**
  String get settingsSaved;

  /// No description provided for @settingsShiftName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الوردية'**
  String get settingsShiftName;

  /// No description provided for @settingsShiftStart.
  ///
  /// In ar, this message translates to:
  /// **'البداية'**
  String get settingsShiftStart;

  /// No description provided for @settingsShiftEnd.
  ///
  /// In ar, this message translates to:
  /// **'النهاية'**
  String get settingsShiftEnd;

  /// No description provided for @settingsShiftGrace.
  ///
  /// In ar, this message translates to:
  /// **'فترة السماح (دقيقة)'**
  String get settingsShiftGrace;

  /// No description provided for @settingsShiftBreak.
  ///
  /// In ar, this message translates to:
  /// **'الاستراحة (دقيقة)'**
  String get settingsShiftBreak;

  /// No description provided for @settingsShiftDays.
  ///
  /// In ar, this message translates to:
  /// **'أيام العمل'**
  String get settingsShiftDays;

  /// No description provided for @settingsShiftFlexible.
  ///
  /// In ar, this message translates to:
  /// **'وردية مرنة'**
  String get settingsShiftFlexible;

  /// No description provided for @settingsShiftRequired.
  ///
  /// In ar, this message translates to:
  /// **'الساعات المطلوبة في اليوم'**
  String get settingsShiftRequired;

  /// No description provided for @settingsShiftNight.
  ///
  /// In ar, this message translates to:
  /// **'بتعدّي نص الليل'**
  String get settingsShiftNight;

  /// No description provided for @settingsAddShift.
  ///
  /// In ar, this message translates to:
  /// **'+ وردية'**
  String get settingsAddShift;

  /// No description provided for @settingsLeaveTypeName.
  ///
  /// In ar, this message translates to:
  /// **'اسم النوع'**
  String get settingsLeaveTypeName;

  /// No description provided for @settingsLeaveCode.
  ///
  /// In ar, this message translates to:
  /// **'الكود'**
  String get settingsLeaveCode;

  /// No description provided for @settingsLeavePerYear.
  ///
  /// In ar, this message translates to:
  /// **'أيام في السنة'**
  String get settingsLeavePerYear;

  /// No description provided for @settingsLeaveMonthly.
  ///
  /// In ar, this message translates to:
  /// **'استحقاق شهري'**
  String get settingsLeaveMonthly;

  /// No description provided for @settingsLeaveServiceTiers.
  ///
  /// In ar, this message translates to:
  /// **'حسب سنوات الخدمة'**
  String get settingsLeaveServiceTiers;

  /// No description provided for @settingsLeaveTierRow.
  ///
  /// In ar, this message translates to:
  /// **'بعد {years} سنين: {days} يوم'**
  String settingsLeaveTierRow(Object years, Object days);

  /// No description provided for @settingsLeaveCarryMax.
  ///
  /// In ar, this message translates to:
  /// **'أقصى ترحيل'**
  String get settingsLeaveCarryMax;

  /// No description provided for @settingsLeaveExpiry.
  ///
  /// In ar, this message translates to:
  /// **'المرحّل بينتهي بعد (شهور)'**
  String get settingsLeaveExpiry;

  /// No description provided for @settingsLeaveMaxPerRequest.
  ///
  /// In ar, this message translates to:
  /// **'أقصى أيام في الطلب'**
  String get settingsLeaveMaxPerRequest;

  /// No description provided for @settingsLeavePaid.
  ///
  /// In ar, this message translates to:
  /// **'مدفوعة'**
  String get settingsLeavePaid;

  /// No description provided for @settingsLeaveTracksBalance.
  ///
  /// In ar, this message translates to:
  /// **'ليها رصيد'**
  String get settingsLeaveTracksBalance;

  /// No description provided for @settingsLeaveAttachment.
  ///
  /// In ar, this message translates to:
  /// **'محتاجة مرفق'**
  String get settingsLeaveAttachment;

  /// No description provided for @settingsLeaveHrApproval.
  ///
  /// In ar, this message translates to:
  /// **'محتاجة موافقة HR بعد المدير'**
  String get settingsLeaveHrApproval;

  /// No description provided for @settingsLeaveWeekends.
  ///
  /// In ar, this message translates to:
  /// **'بتحسب العطلات الأسبوعية'**
  String get settingsLeaveWeekends;

  /// No description provided for @settingsLeaveHalfDay.
  ///
  /// In ar, this message translates to:
  /// **'مسموح نص يوم'**
  String get settingsLeaveHalfDay;

  /// No description provided for @settingsLeaveLawNote.
  ///
  /// In ar, this message translates to:
  /// **'القيم دي سياسة الشركة — راجعها مع HR/القانوني حسب قانون العمل.'**
  String get settingsLeaveLawNote;

  /// No description provided for @settingsAddLeaveType.
  ///
  /// In ar, this message translates to:
  /// **'+ نوع إجازة'**
  String get settingsAddLeaveType;

  /// No description provided for @settingsRolesHint.
  ///
  /// In ar, this message translates to:
  /// **'الأدوار بتتطبق في الدخول الجاي للموظف.'**
  String get settingsRolesHint;

  /// No description provided for @settingsAntiCheatAccuracy.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأقصى لدقة الـ GPS (متر)'**
  String get settingsAntiCheatAccuracy;

  /// No description provided for @settingsAntiCheatDefaultRadius.
  ///
  /// In ar, this message translates to:
  /// **'نصف القطر الافتراضي للمواقع الجديدة'**
  String get settingsAntiCheatDefaultRadius;

  /// No description provided for @settingsAntiCheatPolicy.
  ///
  /// In ar, this message translates to:
  /// **'السياسة الافتراضية خارج الدائرة'**
  String get settingsAntiCheatPolicy;

  /// No description provided for @settingsAntiCheatOffline.
  ///
  /// In ar, this message translates to:
  /// **'مهلة التسجيل Offline (ساعة)'**
  String get settingsAntiCheatOffline;

  /// No description provided for @settingsAntiCheatGrace.
  ///
  /// In ar, this message translates to:
  /// **'فترة السماح الافتراضية (دقيقة)'**
  String get settingsAntiCheatGrace;

  /// No description provided for @settingsAntiCheatRetention.
  ///
  /// In ar, this message translates to:
  /// **'الاحتفاظ بالإحداثيات (يوم)'**
  String get settingsAntiCheatRetention;

  /// No description provided for @settingsAntiCheatMock.
  ///
  /// In ar, this message translates to:
  /// **'أي تسجيل بموقع مزيف (Mock) بيترفض ويتسجل كتنبيه.'**
  String get settingsAntiCheatMock;

  /// No description provided for @settingsAntiCheatDevice.
  ///
  /// In ar, this message translates to:
  /// **'كل موظف مربوط بجهاز واحد؛ تغييره محتاج موافقة HR.'**
  String get settingsAntiCheatDevice;

  /// No description provided for @settingsCompanyName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الشركة'**
  String get settingsCompanyName;

  /// No description provided for @settingsCompanyNameEn.
  ///
  /// In ar, this message translates to:
  /// **'الاسم بالإنجليزي'**
  String get settingsCompanyNameEn;

  /// No description provided for @settingsCompanyTimezone.
  ///
  /// In ar, this message translates to:
  /// **'المنطقة الزمنية'**
  String get settingsCompanyTimezone;

  /// No description provided for @settingsCompanyLocale.
  ///
  /// In ar, this message translates to:
  /// **'لغة الشركة الافتراضية'**
  String get settingsCompanyLocale;

  /// No description provided for @settingsCompanyWeekend.
  ///
  /// In ar, this message translates to:
  /// **'العطلة الأسبوعية'**
  String get settingsCompanyWeekend;

  /// No description provided for @settingsCompanyCode.
  ///
  /// In ar, this message translates to:
  /// **'كود الشركة'**
  String get settingsCompanyCode;

  /// No description provided for @settingsAuditActor.
  ///
  /// In ar, this message translates to:
  /// **'مين'**
  String get settingsAuditActor;

  /// No description provided for @settingsAuditAction.
  ///
  /// In ar, this message translates to:
  /// **'عمل إيه'**
  String get settingsAuditAction;

  /// No description provided for @settingsAuditEntity.
  ///
  /// In ar, this message translates to:
  /// **'على إيه'**
  String get settingsAuditEntity;

  /// No description provided for @settingsAuditAt.
  ///
  /// In ar, this message translates to:
  /// **'إمتى'**
  String get settingsAuditAt;

  /// No description provided for @settingsAdminOnly.
  ///
  /// In ar, this message translates to:
  /// **'التعديل هنا لمسؤول الشركة بس.'**
  String get settingsAdminOnly;

  /// No description provided for @dowSun.
  ///
  /// In ar, this message translates to:
  /// **'الأحد'**
  String get dowSun;

  /// No description provided for @dowMon.
  ///
  /// In ar, this message translates to:
  /// **'الإثنين'**
  String get dowMon;

  /// No description provided for @dowTue.
  ///
  /// In ar, this message translates to:
  /// **'الثلاثاء'**
  String get dowTue;

  /// No description provided for @dowWed.
  ///
  /// In ar, this message translates to:
  /// **'الأربعاء'**
  String get dowWed;

  /// No description provided for @dowThu.
  ///
  /// In ar, this message translates to:
  /// **'الخميس'**
  String get dowThu;

  /// No description provided for @dowFri.
  ///
  /// In ar, this message translates to:
  /// **'الجمعة'**
  String get dowFri;

  /// No description provided for @dowSat.
  ///
  /// In ar, this message translates to:
  /// **'السبت'**
  String get dowSat;

  /// No description provided for @dowShortSun.
  ///
  /// In ar, this message translates to:
  /// **'ح'**
  String get dowShortSun;

  /// No description provided for @dowShortMon.
  ///
  /// In ar, this message translates to:
  /// **'ن'**
  String get dowShortMon;

  /// No description provided for @dowShortTue.
  ///
  /// In ar, this message translates to:
  /// **'ث'**
  String get dowShortTue;

  /// No description provided for @dowShortWed.
  ///
  /// In ar, this message translates to:
  /// **'ر'**
  String get dowShortWed;

  /// No description provided for @dowShortThu.
  ///
  /// In ar, this message translates to:
  /// **'خ'**
  String get dowShortThu;

  /// No description provided for @dowShortFri.
  ///
  /// In ar, this message translates to:
  /// **'ج'**
  String get dowShortFri;

  /// No description provided for @dowShortSat.
  ///
  /// In ar, this message translates to:
  /// **'س'**
  String get dowShortSat;

  /// No description provided for @reportsTitle.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get reportsTitle;

  /// No description provided for @reportsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اختار تقرير، ظبّط الفلاتر، وصدّره Excel أو PDF'**
  String get reportsSubtitle;

  /// No description provided for @reportsMonthlyAttendance.
  ///
  /// In ar, this message translates to:
  /// **'الحضور الشهري'**
  String get reportsMonthlyAttendance;

  /// No description provided for @reportsMonthlyAttendanceDesc.
  ///
  /// In ar, this message translates to:
  /// **'أيام وساعات كل موظف'**
  String get reportsMonthlyAttendanceDesc;

  /// No description provided for @reportsLateAbsence.
  ///
  /// In ar, this message translates to:
  /// **'التأخير والغياب'**
  String get reportsLateAbsence;

  /// No description provided for @reportsLateAbsenceDesc.
  ///
  /// In ar, this message translates to:
  /// **'حسب القسم والفترة'**
  String get reportsLateAbsenceDesc;

  /// No description provided for @reportsOvertime.
  ///
  /// In ar, this message translates to:
  /// **'الساعات الإضافية'**
  String get reportsOvertime;

  /// No description provided for @reportsOvertimeDesc.
  ///
  /// In ar, this message translates to:
  /// **'للرواتب · Excel'**
  String get reportsOvertimeDesc;

  /// No description provided for @reportsLeaveBalances.
  ///
  /// In ar, this message translates to:
  /// **'أرصدة الإجازات'**
  String get reportsLeaveBalances;

  /// No description provided for @reportsLeaveBalancesDesc.
  ///
  /// In ar, this message translates to:
  /// **'المستخدم والمتبقي'**
  String get reportsLeaveBalancesDesc;

  /// No description provided for @reportsProjectHours.
  ///
  /// In ar, this message translates to:
  /// **'ساعات المشاريع'**
  String get reportsProjectHours;

  /// No description provided for @reportsProjectHoursDesc.
  ///
  /// In ar, this message translates to:
  /// **'الاستغلال لكل مشروع'**
  String get reportsProjectHoursDesc;

  /// No description provided for @reportsEvaluations.
  ///
  /// In ar, this message translates to:
  /// **'توزيع التقييمات'**
  String get reportsEvaluations;

  /// No description provided for @reportsEvaluationsDesc.
  ///
  /// In ar, this message translates to:
  /// **'شهري وسنوي'**
  String get reportsEvaluationsDesc;

  /// No description provided for @reportsTurnover.
  ///
  /// In ar, this message translates to:
  /// **'معدل الدوران'**
  String get reportsTurnover;

  /// No description provided for @reportsTurnoverDesc.
  ///
  /// In ar, this message translates to:
  /// **'اللي دخلوا واللي مشيوا'**
  String get reportsTurnoverDesc;

  /// No description provided for @reportsLateMinutesPerEmployee.
  ///
  /// In ar, this message translates to:
  /// **'دقائق تأخير لكل موظف'**
  String get reportsLateMinutesPerEmployee;

  /// No description provided for @reportsAbsenceDays.
  ///
  /// In ar, this message translates to:
  /// **'أيام غياب'**
  String get reportsAbsenceDays;

  /// No description provided for @reportsKeyInsight.
  ///
  /// In ar, this message translates to:
  /// **'الملاحظة الأهم:'**
  String get reportsKeyInsight;

  /// No description provided for @reportsPhase2.
  ///
  /// In ar, this message translates to:
  /// **'في المرحلة الجاية'**
  String get reportsPhase2;

  /// No description provided for @reportsColEmployee.
  ///
  /// In ar, this message translates to:
  /// **'الموظف'**
  String get reportsColEmployee;

  /// No description provided for @reportsColDepartment.
  ///
  /// In ar, this message translates to:
  /// **'القسم'**
  String get reportsColDepartment;

  /// No description provided for @reportsColPresentDays.
  ///
  /// In ar, this message translates to:
  /// **'أيام حضور'**
  String get reportsColPresentDays;

  /// No description provided for @reportsColLateDays.
  ///
  /// In ar, this message translates to:
  /// **'أيام تأخير'**
  String get reportsColLateDays;

  /// No description provided for @reportsColLateMinutes.
  ///
  /// In ar, this message translates to:
  /// **'دقائق تأخير'**
  String get reportsColLateMinutes;

  /// No description provided for @reportsColAbsentDays.
  ///
  /// In ar, this message translates to:
  /// **'أيام غياب'**
  String get reportsColAbsentDays;

  /// No description provided for @reportsColLeaveDays.
  ///
  /// In ar, this message translates to:
  /// **'أيام إجازة'**
  String get reportsColLeaveDays;

  /// No description provided for @reportsColWorkedHours.
  ///
  /// In ar, this message translates to:
  /// **'ساعات العمل'**
  String get reportsColWorkedHours;

  /// No description provided for @reportsColOvertimeHours.
  ///
  /// In ar, this message translates to:
  /// **'ساعات إضافية'**
  String get reportsColOvertimeHours;

  /// No description provided for @reportsColLeaveType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الإجازة'**
  String get reportsColLeaveType;

  /// No description provided for @reportsExported.
  ///
  /// In ar, this message translates to:
  /// **'اتنزّل الملف'**
  String get reportsExported;

  /// No description provided for @saTenantsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الشركات'**
  String get saTenantsTitle;

  /// No description provided for @saTenantsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'كل شركة Tenant معزول ببياناته'**
  String get saTenantsSubtitle;

  /// No description provided for @saAddTenant.
  ///
  /// In ar, this message translates to:
  /// **'إضافة شركة'**
  String get saAddTenant;

  /// No description provided for @saSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'اسم الشركة أو الكود'**
  String get saSearchHint;

  /// No description provided for @saStatusActive.
  ///
  /// In ar, this message translates to:
  /// **'نشط'**
  String get saStatusActive;

  /// No description provided for @saStatusTrial.
  ///
  /// In ar, this message translates to:
  /// **'تجربة'**
  String get saStatusTrial;

  /// No description provided for @saStatusPastDue.
  ///
  /// In ar, this message translates to:
  /// **'متأخر في الدفع'**
  String get saStatusPastDue;

  /// No description provided for @saStatusSuspended.
  ///
  /// In ar, this message translates to:
  /// **'موقوف'**
  String get saStatusSuspended;

  /// No description provided for @saStatusCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغي'**
  String get saStatusCancelled;

  /// No description provided for @saColCompany.
  ///
  /// In ar, this message translates to:
  /// **'الشركة'**
  String get saColCompany;

  /// No description provided for @saColPlan.
  ///
  /// In ar, this message translates to:
  /// **'الباقة'**
  String get saColPlan;

  /// No description provided for @saColEmployees.
  ///
  /// In ar, this message translates to:
  /// **'الموظفين'**
  String get saColEmployees;

  /// No description provided for @saColStatus.
  ///
  /// In ar, this message translates to:
  /// **'الحالة'**
  String get saColStatus;

  /// No description provided for @saColRenewal.
  ///
  /// In ar, this message translates to:
  /// **'التجديد'**
  String get saColRenewal;

  /// No description provided for @saManage.
  ///
  /// In ar, this message translates to:
  /// **'إدارة'**
  String get saManage;

  /// No description provided for @saSeatsOf.
  ///
  /// In ar, this message translates to:
  /// **'{used} من {seats}'**
  String saSeatsOf(Object used, Object seats);

  /// No description provided for @saKpiActive.
  ///
  /// In ar, this message translates to:
  /// **'شركات نشطة'**
  String get saKpiActive;

  /// No description provided for @saKpiActiveNew.
  ///
  /// In ar, this message translates to:
  /// **'+{n} الشهر ده'**
  String saKpiActiveNew(Object n);

  /// No description provided for @saKpiTrial.
  ///
  /// In ar, this message translates to:
  /// **'في الفترة التجريبية'**
  String get saKpiTrial;

  /// No description provided for @saKpiTrialEnding.
  ///
  /// In ar, this message translates to:
  /// **'{n} بتخلص الأسبوع ده'**
  String saKpiTrialEnding(Object n);

  /// No description provided for @saKpiEmployees.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي الموظفين'**
  String get saKpiEmployees;

  /// No description provided for @saKpiEmployeesHint.
  ///
  /// In ar, this message translates to:
  /// **'على كل الشركات'**
  String get saKpiEmployeesHint;

  /// No description provided for @saKpiPastDue.
  ///
  /// In ar, this message translates to:
  /// **'متأخرين في الدفع'**
  String get saKpiPastDue;

  /// No description provided for @saTrialEnds.
  ///
  /// In ar, this message translates to:
  /// **'التجربة بتخلص {date}'**
  String saTrialEnds(Object date);

  /// No description provided for @saDetailUsage.
  ///
  /// In ar, this message translates to:
  /// **'الاستخدام · آخر ٩٠ يوم'**
  String get saDetailUsage;

  /// No description provided for @saDetailGrants.
  ///
  /// In ar, this message translates to:
  /// **'صلاحيات الدعم'**
  String get saDetailGrants;

  /// No description provided for @saDetailNoGrants.
  ///
  /// In ar, this message translates to:
  /// **'مفيش صلاحية دعم من الشركة — بيانات الموظفين مش ظاهرة.'**
  String get saDetailNoGrants;

  /// No description provided for @saDetailSuspend.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الشركة'**
  String get saDetailSuspend;

  /// No description provided for @saDetailActivate.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل الشركة'**
  String get saDetailActivate;

  /// No description provided for @saDetailChangePlan.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الباقة'**
  String get saDetailChangePlan;

  /// No description provided for @saDetailSeats.
  ///
  /// In ar, this message translates to:
  /// **'المقاعد'**
  String get saDetailSeats;

  /// No description provided for @saCreateTitle.
  ///
  /// In ar, this message translates to:
  /// **'شركة جديدة'**
  String get saCreateTitle;

  /// No description provided for @saCreateName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الشركة'**
  String get saCreateName;

  /// No description provided for @saCreateCode.
  ///
  /// In ar, this message translates to:
  /// **'كود الشركة'**
  String get saCreateCode;

  /// No description provided for @saCreateCountry.
  ///
  /// In ar, this message translates to:
  /// **'الدولة'**
  String get saCreateCountry;

  /// No description provided for @saCreateAdminName.
  ///
  /// In ar, this message translates to:
  /// **'اسم مسؤول الشركة'**
  String get saCreateAdminName;

  /// No description provided for @saCreateAdminEmail.
  ///
  /// In ar, this message translates to:
  /// **'إيميل مسؤول الشركة'**
  String get saCreateAdminEmail;

  /// No description provided for @saCreateTrialDays.
  ///
  /// In ar, this message translates to:
  /// **'أيام التجربة'**
  String get saCreateTrialDays;

  /// No description provided for @saCreated.
  ///
  /// In ar, this message translates to:
  /// **'اتعملت الشركة {code}'**
  String saCreated(Object code);

  /// No description provided for @saCountsEmployees.
  ///
  /// In ar, this message translates to:
  /// **'{n} موظف'**
  String saCountsEmployees(Object n);

  /// No description provided for @saCountsSites.
  ///
  /// In ar, this message translates to:
  /// **'{n} موقع'**
  String saCountsSites(Object n);

  /// No description provided for @saCountsCheckins.
  ///
  /// In ar, this message translates to:
  /// **'{n} تسجيل في ٧ أيام'**
  String saCountsCheckins(Object n);

  /// No description provided for @evalGroupProjects.
  ///
  /// In ar, this message translates to:
  /// **'أداء المشاريع'**
  String get evalGroupProjects;

  /// No description provided for @evalGroupKpis.
  ///
  /// In ar, this message translates to:
  /// **'مؤشرات KPIs'**
  String get evalGroupKpis;

  /// No description provided for @evalGroupDiscipline.
  ///
  /// In ar, this message translates to:
  /// **'الانضباط'**
  String get evalGroupDiscipline;

  /// No description provided for @evalGroupBehavior.
  ///
  /// In ar, this message translates to:
  /// **'السلوك والتعاون'**
  String get evalGroupBehavior;

  /// No description provided for @settingsLeaveTierYears.
  ///
  /// In ar, this message translates to:
  /// **'بعد كام سنة خدمة'**
  String get settingsLeaveTierYears;

  /// No description provided for @reportsInsightLateness.
  ///
  /// In ar, this message translates to:
  /// **'{dept} فيه أعلى تأخير: {minutes} دقيقة لكل موظف في الشهر.'**
  String reportsInsightLateness(Object dept, Object minutes);

  /// No description provided for @reportsNoDepartment.
  ///
  /// In ar, this message translates to:
  /// **'بدون قسم'**
  String get reportsNoDepartment;

  /// No description provided for @reportsUsedOfAvailable.
  ///
  /// In ar, this message translates to:
  /// **'{used} مستخدم · {available} متاح'**
  String reportsUsedOfAvailable(Object used, Object available);

  /// No description provided for @saCountryEG.
  ///
  /// In ar, this message translates to:
  /// **'مصر'**
  String get saCountryEG;

  /// No description provided for @saCountrySA.
  ///
  /// In ar, this message translates to:
  /// **'السعودية'**
  String get saCountrySA;

  /// No description provided for @saCountryAE.
  ///
  /// In ar, this message translates to:
  /// **'الإمارات'**
  String get saCountryAE;

  /// No description provided for @saCountryKW.
  ///
  /// In ar, this message translates to:
  /// **'الكويت'**
  String get saCountryKW;

  /// No description provided for @saCountryQA.
  ///
  /// In ar, this message translates to:
  /// **'قطر'**
  String get saCountryQA;

  /// No description provided for @saCountryBH.
  ///
  /// In ar, this message translates to:
  /// **'البحرين'**
  String get saCountryBH;

  /// No description provided for @saCountryOM.
  ///
  /// In ar, this message translates to:
  /// **'عُمان'**
  String get saCountryOM;

  /// No description provided for @saCountryJO.
  ///
  /// In ar, this message translates to:
  /// **'الأردن'**
  String get saCountryJO;

  /// No description provided for @saRenewsOn.
  ///
  /// In ar, this message translates to:
  /// **'يتجدد {date}'**
  String saRenewsOn(Object date);

  /// No description provided for @saSuspended.
  ///
  /// In ar, this message translates to:
  /// **'اتوقف'**
  String get saSuspended;

  /// No description provided for @saInviteAdmin.
  ///
  /// In ar, this message translates to:
  /// **'ابعت دعوة لمسؤول الشركة'**
  String get saInviteAdmin;

  /// No description provided for @saKpiOpenTickets.
  ///
  /// In ar, this message translates to:
  /// **'تذاكر دعم مفتوحة'**
  String get saKpiOpenTickets;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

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
