// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'HR SaaS';

  @override
  String get commonSearch => 'بحث';

  @override
  String get commonAll => 'الكل';

  @override
  String get commonSave => 'حفظ التغييرات';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonConfirm => 'تأكيد';

  @override
  String get commonApprove => 'موافقة';

  @override
  String get commonReject => 'رفض';

  @override
  String get commonRetry => 'حاول تاني';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonEdit => 'تعديل';

  @override
  String get commonAdd => 'إضافة';

  @override
  String get commonDelete => 'حذف';

  @override
  String get commonView => 'عرض';

  @override
  String get commonNext => 'التالي';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonExportExcel => 'تصدير Excel';

  @override
  String get commonExportPdf => 'تصدير PDF';

  @override
  String get commonAllBranches => 'كل الفروع';

  @override
  String get commonAllDepartments => 'كل الأقسام';

  @override
  String get commonAllTypes => 'كل الأنواع';

  @override
  String get commonLoading => 'جاري التحميل…';

  @override
  String get commonEmpty => 'مفيش بيانات لسه';

  @override
  String get commonErrorTitle => 'حصلت مشكلة';

  @override
  String get commonErrorBody =>
      'مقدرناش نجيب البيانات. اتأكد من الاتصال وحاول تاني.';

  @override
  String get commonNoAccessTitle => 'مالكش صلاحية هنا';

  @override
  String get commonNoAccessBody =>
      'الصفحة دي للـ HR والإدارة بس. لو محتاج وصول كلّم مسؤول شركتك.';

  @override
  String get commonOffline => 'مفيش اتصال بالإنترنت';

  @override
  String get commonNote => 'ملاحظة';

  @override
  String get commonReason => 'السبب';

  @override
  String get commonOptional => 'اختياري';

  @override
  String get commonRequired => 'مطلوب';

  @override
  String get commonYes => 'أيوه';

  @override
  String get commonNo => 'لأ';

  @override
  String commonMinutesShort(Object n) {
    return '$n د';
  }

  @override
  String commonMetersShort(Object n) {
    return '$n م';
  }

  @override
  String commonHoursShort(Object n) {
    return '$n س';
  }

  @override
  String commonDaysCount(Object n) {
    return '$n يوم';
  }

  @override
  String commonShowingRange(Object from, Object to, Object total) {
    return 'عرض $from – $to من $total';
  }

  @override
  String get commonRowsPerPage => 'صفوف في الصفحة';

  @override
  String commonLastUpdated(Object time) {
    return 'آخر تحديث $time';
  }

  @override
  String get commonLanguage => 'اللغة';

  @override
  String get commonLanguageToggle => 'English';

  @override
  String get commonTheme => 'المظهر';

  @override
  String get commonThemeSystem => 'حسب الجهاز';

  @override
  String get commonThemeLight => 'فاتح';

  @override
  String get commonThemeDark => 'داكن';

  @override
  String get commonSignOut => 'تسجيل الخروج';

  @override
  String get navMainMenu => 'القائمة الرئيسية';

  @override
  String get navOverview => 'نظرة عامة';

  @override
  String get navEmployees => 'الموظفين';

  @override
  String get navAttendance => 'الحضور';

  @override
  String get navLeaves => 'الإجازات';

  @override
  String get navProjects => 'المشاريع والتايم شيت';

  @override
  String get navEvaluations => 'التقييمات';

  @override
  String get navReports => 'التقارير';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get navTenants => 'الشركات';

  @override
  String get navPlans => 'الباقات والاشتراكات';

  @override
  String get navUsage => 'الاستخدام';

  @override
  String get navSupport => 'الدعم';

  @override
  String get navSaPanel => 'لوحة مالك المنتج';

  @override
  String get navProductTeam => 'فريق المنتج';

  @override
  String get navComingSoon => 'قريبًا';

  @override
  String get roleEmployee => 'موظف';

  @override
  String get roleTeamLead => 'مدير مباشر';

  @override
  String get roleProjectManager => 'مدير مشروع';

  @override
  String get roleHr => 'موارد بشرية';

  @override
  String get roleCompanyAdmin => 'مسؤول الشركة';

  @override
  String get roleExecutive => 'إدارة عليا';

  @override
  String get roleSuperAdmin => 'مالك المنتج';

  @override
  String get statusPresent => 'حاضر';

  @override
  String get statusLate => 'متأخر';

  @override
  String get statusAbsent => 'غائب';

  @override
  String get statusLeave => 'إجازة';

  @override
  String get statusRemote => 'عن بعد';

  @override
  String get statusField => 'ميداني';

  @override
  String get statusHoliday => 'عطلة رسمية';

  @override
  String get statusHalfDay => 'نصف يوم';

  @override
  String get statusWeekend => 'عطلة أسبوعية';

  @override
  String get statusNotYet => 'لسه مسجّلش';

  @override
  String get statusMissingOut => 'ناقص';

  @override
  String get statusOnTime => 'في الموعد';

  @override
  String get statusOutOfZone => 'خارج الدائرة';

  @override
  String get statusRejected => 'مرفوض';

  @override
  String get statusLateUpload => 'رفع متأخر';

  @override
  String get statusPendingManager => 'عند المدير';

  @override
  String get statusPendingHr => 'بعد المدير · مستني HR';

  @override
  String get statusApproved => 'اتوافق عليها';

  @override
  String get statusRequestRejected => 'مرفوضة';

  @override
  String get statusCancelled => 'اتلغت';

  @override
  String get workTypeOffice => 'مكتبي';

  @override
  String get workTypeRemote => 'عن بعد';

  @override
  String get workTypeField => 'ميداني';

  @override
  String get workTypeHybrid => 'هجين';

  @override
  String get authTitle => 'تسجيل الدخول';

  @override
  String get authSubtitle => 'لوحة تحكم الموارد البشرية';

  @override
  String get authCompanyCode => 'كود الشركة';

  @override
  String get authCompanyCodeHint => 'مثال: NILE-TECH';

  @override
  String get authEmail => 'الإيميل';

  @override
  String get authPassword => 'كلمة السر';

  @override
  String get authShowPassword => 'إظهار كلمة السر';

  @override
  String get authHidePassword => 'إخفاء كلمة السر';

  @override
  String get authSignIn => 'دخول';

  @override
  String get authForgotPassword => 'نسيت كلمة السر؟';

  @override
  String get authResetSent => 'بعتنالك لينك تغيير كلمة السر على الإيميل.';

  @override
  String get authErrorCompanyNotFound =>
      'كود الشركة ده مش موجود أو الشركة موقوفة.';

  @override
  String get authErrorInvalidCredentials => 'الإيميل أو كلمة السر غلط.';

  @override
  String get authErrorWrongCompany => 'الحساب ده مش تبع الشركة دي.';

  @override
  String get authErrorGeneric => 'مقدرناش ندخلك دلوقتي. حاول تاني.';

  @override
  String get authSuperAdminLink => 'دخول مالك المنتج';

  @override
  String get authSetPasswordTitle => 'اختار كلمة سر';

  @override
  String get authSetPasswordAction => 'حفظ ودخول';

  @override
  String get authPasswordTooShort => 'كلمة السر لازم تكون ٨ حروف على الأقل.';

  @override
  String get authSessionExpired => 'الجلسة خلصت، سجّل دخول تاني.';

  @override
  String get overviewTitle => 'لوحة اليوم';

  @override
  String get overviewSearchEmployee => 'ابحث عن موظف';

  @override
  String overviewOfEmployees(Object n) {
    return 'من $n موظف';
  }

  @override
  String overviewAvgLate(Object n) {
    return 'متوسط $n دقيقة';
  }

  @override
  String overviewRemoteWithPlan(Object n) {
    return '$n بعتوا خطة اليوم';
  }

  @override
  String overviewFieldVisits(Object n) {
    return '$n زيارات جارية';
  }

  @override
  String overviewSickLeave(Object n) {
    return '$n مرضية';
  }

  @override
  String get overviewAbsentNoPermission => 'بدون إذن';

  @override
  String get overviewNotYetHint => 'لسه في وقت الوردية';

  @override
  String get overviewBranchMap => 'مواقع آخر تسجيل';

  @override
  String get overviewOpenFullMap => 'فتح الخريطة الكاملة';

  @override
  String get overviewBranchMapA11y => 'خريطة الفروع وعدد الحاضرين في كل فرع';

  @override
  String get overviewAlerts => 'تنبيهات';

  @override
  String overviewAlertsNew(Object n) {
    return '$n جديدة';
  }

  @override
  String get overviewAlertMock => 'تلاعب محتمل في الموقع';

  @override
  String overviewAlertMockBody(Object name, Object time) {
    return 'جهاز $name بلّغ عن Mock Location الساعة $time — التسجيل اترفض.';
  }

  @override
  String get overviewAlertAbsence => 'غياب متكرر';

  @override
  String overviewAlertAbsenceBody(Object name, Object n) {
    return '$name غاب $n أيام في آخر ١٠ أيام عمل.';
  }

  @override
  String get overviewAlertDevice => 'طلب تغيير جهاز';

  @override
  String overviewAlertDeviceBody(Object name) {
    return '$name عايز يربط جهاز جديد بدل القديم.';
  }

  @override
  String get overviewNoAlerts => 'مفيش تنبيهات النهارده';

  @override
  String get overviewPending => 'مستني موافقتك';

  @override
  String get overviewPendingLeaves => 'طلبات إجازة';

  @override
  String get overviewPendingRegularizations => 'تصحيحات حضور';

  @override
  String get overviewPendingExceptions => 'استثناءات موقع';

  @override
  String get overviewPendingTimesheets => 'تايم شيت للمراجعة';

  @override
  String get overviewPendingDevices => 'أجهزة مستنية موافقة';

  @override
  String get overviewTrend => 'نسبة الحضور · آخر ١٤ يوم عمل';

  @override
  String overviewTrendSummary(Object days, Object onTime, Object late) {
    return 'في آخر $days يوم عمل: متوسط $onTime في الموعد و$late متأخر يوميًا.';
  }

  @override
  String get overviewFieldVisitsLabel => 'زيارات ميدانية';

  @override
  String get employeesTitle => 'الموظفين';

  @override
  String employeesSubtitle(Object n, Object branches, Object departments) {
    return '$n موظف · $branches فروع · $departments أقسام';
  }

  @override
  String get employeesImport => 'استيراد من Excel';

  @override
  String get employeesInvite => 'دعوة بالإيميل';

  @override
  String get employeesAdd => 'إضافة موظف';

  @override
  String get employeesSearchHint => 'الاسم، الإيميل أو الرقم الوظيفي';

  @override
  String get employeesType => 'نوع الموظف';

  @override
  String get employeesColEmployee => 'الموظف';

  @override
  String get employeesColDepartment => 'القسم';

  @override
  String get employeesColManager => 'المدير';

  @override
  String get employeesColType => 'النوع';

  @override
  String get employeesColShift => 'الوردية';

  @override
  String get employeesColToday => 'النهارده';

  @override
  String get employeesColDevice => 'الجهاز';

  @override
  String get employeesColBranch => 'الفرع';

  @override
  String get employeesDevicePending => 'طلب تغيير معلّق';

  @override
  String get employeesDeviceNone => 'مفيش جهاز';

  @override
  String get employeesDeviceMock => 'محاولة Mock';

  @override
  String get employeesInvited => 'مدعو';

  @override
  String get employeesEmpty => 'مفيش موظفين بالفلاتر دي';

  @override
  String get employeesFormTitleNew => 'موظف جديد';

  @override
  String get employeesFormTitleEdit => 'تعديل بيانات الموظف';

  @override
  String get employeesFieldNameAr => 'الاسم بالعربي';

  @override
  String get employeesFieldNameEn => 'الاسم بالإنجليزي';

  @override
  String get employeesFieldEmail => 'الإيميل';

  @override
  String get employeesFieldPhone => 'الموبايل';

  @override
  String get employeesFieldEmployeeNo => 'الرقم الوظيفي';

  @override
  String get employeesFieldJobTitle => 'المسمى الوظيفي';

  @override
  String get employeesFieldHiredAt => 'تاريخ التعيين';

  @override
  String get employeesFieldWorkType => 'نوع العمل';

  @override
  String get employeesFieldHybridSchedule => 'جدول الهجين';

  @override
  String get employeesFieldSites => 'المواقع المسموحة';

  @override
  String get employeesFieldStatus => 'الحالة';

  @override
  String get employeesEmailOrPhone => 'لازم إيميل أو موبايل';

  @override
  String get employeesInvalidEmail => 'الإيميل مش صحيح';

  @override
  String get employeesSaved => 'اتحفظ';

  @override
  String employeesInviteSent(Object n) {
    return 'اتبعتت $n دعوة';
  }

  @override
  String get employeesInviteUnavailable =>
      'إرسال الدعوات مش متاح لسه على السيرفر. الموظفين اتحفظوا ومستنيين الدعوة.';

  @override
  String get employeesStatusActive => 'نشط';

  @override
  String get employeesStatusInvited => 'مدعو';

  @override
  String get employeesStatusSuspended => 'موقوف';

  @override
  String get employeesStatusTerminated => 'انتهى التعاقد';

  @override
  String get employeesHybridOffice => 'مكتب';

  @override
  String get employeesHybridRemote => 'بيت';

  @override
  String get importTitle => 'استيراد الموظفين من Excel';

  @override
  String get importStep1 => 'نزّل القالب';

  @override
  String get importStep2 => 'ارفع الملف';

  @override
  String get importStep3 => 'راجع واستورد';

  @override
  String get importDownloadTemplate => 'تنزيل القالب';

  @override
  String get importPickFile => 'اختار ملف .xlsx';

  @override
  String importRows(Object n) {
    return '$n صف';
  }

  @override
  String importValid(Object n) {
    return '$n صالح';
  }

  @override
  String importErrors(Object n) {
    return '$n خطأ';
  }

  @override
  String importCommit(Object n) {
    return 'استيراد $n موظف';
  }

  @override
  String importDone(Object n) {
    return 'اتضاف $n موظف';
  }

  @override
  String get importFixErrors => 'صلّح الأخطاء في الملف وارفعه تاني.';

  @override
  String importRow(Object n) {
    return 'صف $n';
  }

  @override
  String get importErrRequired => 'مطلوب';

  @override
  String get importErrEmailOrPhone => 'لازم إيميل أو موبايل';

  @override
  String get importErrInvalid => 'قيمة مش صحيحة';

  @override
  String get importErrDuplicate => 'مكرر';

  @override
  String get importErrNotFound => 'مش موجود';

  @override
  String get importSendInvites => 'ابعت الدعوات دلوقتي';

  @override
  String profileManager(Object name) {
    return 'المدير: $name';
  }

  @override
  String profileHiredSince(Object date) {
    return 'معيّن من $date';
  }

  @override
  String get profileResetDevice => 'إعادة ربط الجهاز';

  @override
  String get profileResetDeviceConfirm =>
      'الجهاز الحالي هيتلغى، وأول جهاز يدخل بعد كده هيتربط. متأكد؟';

  @override
  String get profileResetDeviceDone => 'اتلغى ربط الجهاز';

  @override
  String get profileEdit => 'تعديل البيانات';

  @override
  String get profileTabOverview => 'نظرة عامة';

  @override
  String get profileTabAttendance => 'الحضور';

  @override
  String get profileTabLeaves => 'الإجازات';

  @override
  String get profileTabProjects => 'المشاريع';

  @override
  String get profileTabEvaluations => 'التقييمات';

  @override
  String get profileTabAudit => 'سجل التدقيق';

  @override
  String get profileRecentCheckins => 'آخر تسجيلات الحضور';

  @override
  String get profilePrivacyNote =>
      'الإحداثيات بتتمسح بعد ٩٠ يوم · ظاهرة للمدير والـ HR بس';

  @override
  String get profileColDay => 'اليوم';

  @override
  String get profileColIn => 'حضور';

  @override
  String get profileColOut => 'انصراف';

  @override
  String get profileColPlace => 'المكان · المسافة';

  @override
  String get profileColMethod => 'الطريقة';

  @override
  String get profileColStatus => 'الحالة';

  @override
  String get profileNoOut => 'مفيش';

  @override
  String get profileHome => 'البيت · بدون دائرة';

  @override
  String profileStatDays(Object month) {
    return 'أيام حضور ($month)';
  }

  @override
  String get profileStatLate => 'تأخير';

  @override
  String get profileStatOvertime => 'ساعات إضافية';

  @override
  String get profileStatProjectHours => 'ساعات المشاريع';

  @override
  String get profileLeavesAndEval => 'الإجازات والتقييم';

  @override
  String get profileLastEvaluation => 'آخر تقييم';

  @override
  String get profileProjectOngoing => 'جاري';

  @override
  String profileProjectScore(Object n) {
    return 'تقييم $n';
  }

  @override
  String get profileDevice => 'الجهاز المربوط';

  @override
  String get profileApproveDevice => 'الموافقة على الجهاز الجديد';

  @override
  String get attendanceTitle => 'الحضور';

  @override
  String attendanceLiveSubtitle(Object date) {
    return '$date · تحديث لحظي';
  }

  @override
  String get attendanceTabLive => 'لحظي';

  @override
  String get attendanceTabMonthly => 'السجل الشهري';

  @override
  String get attendanceTabRegularizations => 'التصحيحات';

  @override
  String get attendanceTabExceptions => 'الاستثناءات';

  @override
  String get attendanceMapA11y => 'خريطة الموقع ودائرته ومواقع تسجيل الحضور';

  @override
  String attendanceCircleLabel(Object site, Object r) {
    return '$site · دائرة $r م';
  }

  @override
  String get attendanceLegendOutRejected => 'خارج الدائرة / مرفوض';

  @override
  String get attendanceMapPrivacy =>
      'النقط هي مكان التسجيل لحظة الحضور بس — مفيش تتبع مستمر.';

  @override
  String get attendanceFeed => 'آخر التسجيلات';

  @override
  String get attendanceFeedLive => 'مباشر';

  @override
  String get attendanceFeedEmpty => 'مفيش تسجيلات النهارده لسه';

  @override
  String get attendanceFeedPendingManager => 'مستني موافقة المدير';

  @override
  String attendanceFeedOffline(Object captured, Object uploaded) {
    return 'سُجّل $captured وهو Offline، اترفع $uploaded';
  }

  @override
  String get attendanceFeedMock => 'Mock Location اتكشف · التسجيل اترفض';

  @override
  String get attendanceFeedHome => 'البيت · موقع مسجّل';

  @override
  String attendanceFromSite(Object m, Object site) {
    return '$m م من $site';
  }

  @override
  String get attendanceDecisionNote => 'ملاحظة للموظف (اختياري)';

  @override
  String get attendanceApproved => 'اتقبل';

  @override
  String get attendanceRejectedDone => 'اترفض';

  @override
  String get attendanceRegRequested => 'المطلوب';

  @override
  String get attendanceMonth => 'الشهر';

  @override
  String get attendanceColWorked => 'ساعات العمل';

  @override
  String get attendanceColLate => 'تأخير';

  @override
  String get attendanceColOvertime => 'إضافي';

  @override
  String get attendanceNoExceptions => 'مفيش استثناءات مستنية';

  @override
  String get attendanceNoRegularizations => 'مفيش تصحيحات مستنية';

  @override
  String get leavesTitle => 'الإجازات';

  @override
  String leavesSubtitle(Object pending, Object today) {
    return '$pending طلب مستني · $today في إجازة النهارده';
  }

  @override
  String get leavesTabRequests => 'الطلبات';

  @override
  String get leavesTabBalances => 'الأرصدة';

  @override
  String get leavesTabPolicies => 'السياسات';

  @override
  String get leavesTabHolidays => 'العطلات';

  @override
  String leavesSelected(Object n) {
    return '$n متحددين';
  }

  @override
  String get leavesSelectedHint => '· وافق عليهم المدير المباشر';

  @override
  String get leavesApproveSelected => 'اعتماد المحدد';

  @override
  String get leavesRejectSelected => 'رفض المحدد';

  @override
  String get leavesColEmployee => 'الموظف';

  @override
  String get leavesColTypeDuration => 'النوع والمدة';

  @override
  String get leavesColDates => 'التاريخ';

  @override
  String get leavesColBalance => 'الرصيد';

  @override
  String get leavesColPath => 'المسار';

  @override
  String get leavesColNotes => 'ملاحظات';

  @override
  String leavesTypeDays(Object type, Object n) {
    return '$type · $n يوم';
  }

  @override
  String leavesCalendar(Object month) {
    return 'تقويم $month';
  }

  @override
  String get leavesCalendarLegend => 'عدد اللي في إجازة';

  @override
  String leavesOnLeaveCount(Object n) {
    return '$n في إجازة';
  }

  @override
  String get leavesUpcomingHolidays => 'العطلات الرسمية الجاية';

  @override
  String get leavesHolidaysNote =>
      'بتتعدّل من الإعدادات حسب قرارات مجلس الوزراء.';

  @override
  String leavesConflictWith(Object name, Object date) {
    return 'تعارض مع $name $date';
  }

  @override
  String leavesBulkDone(Object done, Object skipped) {
    return 'اتخذ قرار في $done طلب، واتساب $skipped';
  }

  @override
  String get leavesNoRequests => 'مفيش طلبات مستنية';

  @override
  String get leavesBalanceEntitled => 'المستحق';

  @override
  String get leavesBalanceCarried => 'مرحّل';

  @override
  String get leavesBalanceAdjusted => 'تعديل';

  @override
  String get leavesBalanceUsed => 'المستخدم';

  @override
  String get leavesBalancePending => 'معلّق';

  @override
  String get leavesBalanceAvailable => 'المتاح';

  @override
  String get leavesAdjust => 'تعديل الرصيد';

  @override
  String get leavesAdjustHint => 'التعديل بيتسجل في سجل التدقيق';

  @override
  String get leavesHolidayAdd => 'إضافة عطلة';

  @override
  String get leavesHolidayDate => 'التاريخ';

  @override
  String get leavesHolidayName => 'اسم العطلة';

  @override
  String get leavesYear => 'السنة';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String settingsSubtitle(Object tenant) {
    return '$tenant · كل التغييرات بتتسجل في سجل التدقيق';
  }

  @override
  String get settingsTabSites => 'المواقع والدوائر';

  @override
  String get settingsTabShifts => 'الورديات';

  @override
  String get settingsTabLeavePolicies => 'سياسات الإجازات';

  @override
  String get settingsTabCriteria => 'معايير التقييم';

  @override
  String get settingsTabRoles => 'الأدوار والصلاحيات';

  @override
  String get settingsTabAntiCheat => 'منع التلاعب';

  @override
  String get settingsTabAudit => 'سجل التدقيق';

  @override
  String get settingsTabCompany => 'بيانات الشركة';

  @override
  String settingsSites(Object n) {
    return 'المواقع · $n';
  }

  @override
  String get settingsAddSite => '+ موقع';

  @override
  String get settingsSiteBranch => 'فرع';

  @override
  String get settingsSiteClient => 'عميل';

  @override
  String get settingsSiteOther => 'أخرى';

  @override
  String settingsSiteMeta(Object kind, Object r) {
    return '$kind · $r م';
  }

  @override
  String settingsSiteMapA11y(Object site, Object r) {
    return 'الدائرة حوالين $site بنصف قطر $r متر';
  }

  @override
  String settingsRadius(Object r) {
    return 'نصف قطر الدائرة · $r متر';
  }

  @override
  String get settingsCoordinates => 'الإحداثيات';

  @override
  String get settingsLatitude => 'خط العرض';

  @override
  String get settingsLongitude => 'خط الطول';

  @override
  String get settingsMethods => 'طرق التسجيل المسموحة';

  @override
  String get settingsMethodGps => 'GPS داخل الدائرة';

  @override
  String get settingsMethodQr => 'QR كود على الباب';

  @override
  String get settingsMethodWifi => 'Wi-Fi الشركة';

  @override
  String get settingsOutOfZone => 'لو الموظف برّه الدائرة';

  @override
  String get settingsOutOfZoneReject => 'رفض التسجيل';

  @override
  String get settingsOutOfZoneException => 'قبوله كاستثناء بموافقة المدير';

  @override
  String settingsAccuracyNote(Object m) {
    return 'الحد الأقصى لدقة الـ GPS: ±$m م · المحاولة بتتسجل في الحالتين';
  }

  @override
  String get settingsSiteName => 'اسم الموقع';

  @override
  String get settingsSiteKind => 'النوع';

  @override
  String get settingsSiteClientName => 'اسم العميل';

  @override
  String get settingsSiteActive => 'الموقع شغال';

  @override
  String get settingsDragHint => 'اضغط على الخريطة عشان تحرّك مركز الدائرة';

  @override
  String get settingsSaved => 'اتحفظ';

  @override
  String get settingsShiftName => 'اسم الوردية';

  @override
  String get settingsShiftStart => 'البداية';

  @override
  String get settingsShiftEnd => 'النهاية';

  @override
  String get settingsShiftGrace => 'فترة السماح (دقيقة)';

  @override
  String get settingsShiftBreak => 'الاستراحة (دقيقة)';

  @override
  String get settingsShiftDays => 'أيام العمل';

  @override
  String get settingsShiftFlexible => 'وردية مرنة';

  @override
  String get settingsShiftRequired => 'الساعات المطلوبة في اليوم';

  @override
  String get settingsShiftNight => 'بتعدّي نص الليل';

  @override
  String get settingsAddShift => '+ وردية';

  @override
  String get settingsLeaveTypeName => 'اسم النوع';

  @override
  String get settingsLeaveCode => 'الكود';

  @override
  String get settingsLeavePerYear => 'أيام في السنة';

  @override
  String get settingsLeaveMonthly => 'استحقاق شهري';

  @override
  String get settingsLeaveServiceTiers => 'حسب سنوات الخدمة';

  @override
  String settingsLeaveTierRow(Object years, Object days) {
    return 'بعد $years سنين: $days يوم';
  }

  @override
  String get settingsLeaveCarryMax => 'أقصى ترحيل';

  @override
  String get settingsLeaveExpiry => 'المرحّل بينتهي بعد (شهور)';

  @override
  String get settingsLeaveMaxPerRequest => 'أقصى أيام في الطلب';

  @override
  String get settingsLeavePaid => 'مدفوعة';

  @override
  String get settingsLeaveTracksBalance => 'ليها رصيد';

  @override
  String get settingsLeaveAttachment => 'محتاجة مرفق';

  @override
  String get settingsLeaveHrApproval => 'محتاجة موافقة HR بعد المدير';

  @override
  String get settingsLeaveWeekends => 'بتحسب العطلات الأسبوعية';

  @override
  String get settingsLeaveHalfDay => 'مسموح نص يوم';

  @override
  String get settingsLeaveLawNote =>
      'القيم دي سياسة الشركة — راجعها مع HR/القانوني حسب قانون العمل.';

  @override
  String get settingsAddLeaveType => '+ نوع إجازة';

  @override
  String get settingsRolesHint => 'الأدوار بتتطبق في الدخول الجاي للموظف.';

  @override
  String get settingsAntiCheatAccuracy => 'الحد الأقصى لدقة الـ GPS (متر)';

  @override
  String get settingsAntiCheatDefaultRadius =>
      'نصف القطر الافتراضي للمواقع الجديدة';

  @override
  String get settingsAntiCheatPolicy => 'السياسة الافتراضية خارج الدائرة';

  @override
  String get settingsAntiCheatOffline => 'مهلة التسجيل Offline (ساعة)';

  @override
  String get settingsAntiCheatGrace => 'فترة السماح الافتراضية (دقيقة)';

  @override
  String get settingsAntiCheatRetention => 'الاحتفاظ بالإحداثيات (يوم)';

  @override
  String get settingsAntiCheatMock =>
      'أي تسجيل بموقع مزيف (Mock) بيترفض ويتسجل كتنبيه.';

  @override
  String get settingsAntiCheatDevice =>
      'كل موظف مربوط بجهاز واحد؛ تغييره محتاج موافقة HR.';

  @override
  String get settingsCompanyName => 'اسم الشركة';

  @override
  String get settingsCompanyNameEn => 'الاسم بالإنجليزي';

  @override
  String get settingsCompanyTimezone => 'المنطقة الزمنية';

  @override
  String get settingsCompanyLocale => 'لغة الشركة الافتراضية';

  @override
  String get settingsCompanyWeekend => 'العطلة الأسبوعية';

  @override
  String get settingsCompanyCode => 'كود الشركة';

  @override
  String get settingsAuditActor => 'مين';

  @override
  String get settingsAuditAction => 'عمل إيه';

  @override
  String get settingsAuditEntity => 'على إيه';

  @override
  String get settingsAuditAt => 'إمتى';

  @override
  String get settingsAdminOnly => 'التعديل هنا لمسؤول الشركة بس.';

  @override
  String get dowSun => 'الأحد';

  @override
  String get dowMon => 'الإثنين';

  @override
  String get dowTue => 'الثلاثاء';

  @override
  String get dowWed => 'الأربعاء';

  @override
  String get dowThu => 'الخميس';

  @override
  String get dowFri => 'الجمعة';

  @override
  String get dowSat => 'السبت';

  @override
  String get dowShortSun => 'ح';

  @override
  String get dowShortMon => 'ن';

  @override
  String get dowShortTue => 'ث';

  @override
  String get dowShortWed => 'ر';

  @override
  String get dowShortThu => 'خ';

  @override
  String get dowShortFri => 'ج';

  @override
  String get dowShortSat => 'س';

  @override
  String get reportsTitle => 'التقارير';

  @override
  String get reportsSubtitle =>
      'اختار تقرير، ظبّط الفلاتر، وصدّره Excel أو PDF';

  @override
  String get reportsMonthlyAttendance => 'الحضور الشهري';

  @override
  String get reportsMonthlyAttendanceDesc => 'أيام وساعات كل موظف';

  @override
  String get reportsLateAbsence => 'التأخير والغياب';

  @override
  String get reportsLateAbsenceDesc => 'حسب القسم والفترة';

  @override
  String get reportsOvertime => 'الساعات الإضافية';

  @override
  String get reportsOvertimeDesc => 'للرواتب · Excel';

  @override
  String get reportsLeaveBalances => 'أرصدة الإجازات';

  @override
  String get reportsLeaveBalancesDesc => 'المستخدم والمتبقي';

  @override
  String get reportsProjectHours => 'ساعات المشاريع';

  @override
  String get reportsProjectHoursDesc => 'الاستغلال لكل مشروع';

  @override
  String get reportsEvaluations => 'توزيع التقييمات';

  @override
  String get reportsEvaluationsDesc => 'شهري وسنوي';

  @override
  String get reportsTurnover => 'معدل الدوران';

  @override
  String get reportsTurnoverDesc => 'اللي دخلوا واللي مشيوا';

  @override
  String get reportsLateMinutesPerEmployee => 'دقائق تأخير لكل موظف';

  @override
  String get reportsAbsenceDays => 'أيام غياب';

  @override
  String get reportsKeyInsight => 'الملاحظة الأهم:';

  @override
  String get reportsPhase2 => 'في المرحلة الجاية';

  @override
  String get reportsColEmployee => 'الموظف';

  @override
  String get reportsColDepartment => 'القسم';

  @override
  String get reportsColPresentDays => 'أيام حضور';

  @override
  String get reportsColLateDays => 'أيام تأخير';

  @override
  String get reportsColLateMinutes => 'دقائق تأخير';

  @override
  String get reportsColAbsentDays => 'أيام غياب';

  @override
  String get reportsColLeaveDays => 'أيام إجازة';

  @override
  String get reportsColWorkedHours => 'ساعات العمل';

  @override
  String get reportsColOvertimeHours => 'ساعات إضافية';

  @override
  String get reportsColLeaveType => 'نوع الإجازة';

  @override
  String get reportsExported => 'اتنزّل الملف';

  @override
  String get saTenantsTitle => 'الشركات';

  @override
  String get saTenantsSubtitle => 'كل شركة Tenant معزول ببياناته';

  @override
  String get saAddTenant => 'إضافة شركة';

  @override
  String get saSearchHint => 'اسم الشركة أو الكود';

  @override
  String get saStatusActive => 'نشط';

  @override
  String get saStatusTrial => 'تجربة';

  @override
  String get saStatusPastDue => 'متأخر في الدفع';

  @override
  String get saStatusSuspended => 'موقوف';

  @override
  String get saStatusCancelled => 'ملغي';

  @override
  String get saColCompany => 'الشركة';

  @override
  String get saColPlan => 'الباقة';

  @override
  String get saColEmployees => 'الموظفين';

  @override
  String get saColStatus => 'الحالة';

  @override
  String get saColRenewal => 'التجديد';

  @override
  String get saManage => 'إدارة';

  @override
  String saSeatsOf(Object used, Object seats) {
    return '$used من $seats';
  }

  @override
  String get saKpiActive => 'شركات نشطة';

  @override
  String saKpiActiveNew(Object n) {
    return '+$n الشهر ده';
  }

  @override
  String get saKpiTrial => 'في الفترة التجريبية';

  @override
  String saKpiTrialEnding(Object n) {
    return '$n بتخلص الأسبوع ده';
  }

  @override
  String get saKpiEmployees => 'إجمالي الموظفين';

  @override
  String get saKpiEmployeesHint => 'على كل الشركات';

  @override
  String get saKpiPastDue => 'متأخرين في الدفع';

  @override
  String saTrialEnds(Object date) {
    return 'التجربة بتخلص $date';
  }

  @override
  String get saDetailUsage => 'الاستخدام · آخر ٩٠ يوم';

  @override
  String get saDetailGrants => 'صلاحيات الدعم';

  @override
  String get saDetailNoGrants =>
      'مفيش صلاحية دعم من الشركة — بيانات الموظفين مش ظاهرة.';

  @override
  String get saDetailSuspend => 'إيقاف الشركة';

  @override
  String get saDetailActivate => 'تفعيل الشركة';

  @override
  String get saDetailChangePlan => 'تغيير الباقة';

  @override
  String get saDetailSeats => 'المقاعد';

  @override
  String get saCreateTitle => 'شركة جديدة';

  @override
  String get saCreateName => 'اسم الشركة';

  @override
  String get saCreateCode => 'كود الشركة';

  @override
  String get saCreateCountry => 'الدولة';

  @override
  String get saCreateAdminName => 'اسم مسؤول الشركة';

  @override
  String get saCreateAdminEmail => 'إيميل مسؤول الشركة';

  @override
  String get saCreateTrialDays => 'أيام التجربة';

  @override
  String saCreated(Object code) {
    return 'اتعملت الشركة $code';
  }

  @override
  String saCountsEmployees(Object n) {
    return '$n موظف';
  }

  @override
  String saCountsSites(Object n) {
    return '$n موقع';
  }

  @override
  String saCountsCheckins(Object n) {
    return '$n تسجيل في ٧ أيام';
  }

  @override
  String get evalGroupProjects => 'أداء المشاريع';

  @override
  String get evalGroupKpis => 'مؤشرات KPIs';

  @override
  String get evalGroupDiscipline => 'الانضباط';

  @override
  String get evalGroupBehavior => 'السلوك والتعاون';

  @override
  String get settingsLeaveTierYears => 'بعد كام سنة خدمة';

  @override
  String reportsInsightLateness(Object dept, Object minutes) {
    return '$dept فيه أعلى تأخير: $minutes دقيقة لكل موظف في الشهر.';
  }

  @override
  String get reportsNoDepartment => 'بدون قسم';

  @override
  String reportsUsedOfAvailable(Object used, Object available) {
    return '$used مستخدم · $available متاح';
  }

  @override
  String get saCountryEG => 'مصر';

  @override
  String get saCountrySA => 'السعودية';

  @override
  String get saCountryAE => 'الإمارات';

  @override
  String get saCountryKW => 'الكويت';

  @override
  String get saCountryQA => 'قطر';

  @override
  String get saCountryBH => 'البحرين';

  @override
  String get saCountryOM => 'عُمان';

  @override
  String get saCountryJO => 'الأردن';

  @override
  String saRenewsOn(Object date) {
    return 'يتجدد $date';
  }

  @override
  String get saSuspended => 'اتوقف';

  @override
  String get saInviteAdmin => 'ابعت دعوة لمسؤول الشركة';

  @override
  String get saKpiOpenTickets => 'تذاكر دعم مفتوحة';
}
