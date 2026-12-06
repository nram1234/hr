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
  String get commonSave => 'حفظ';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonConfirm => 'تأكيد';

  @override
  String get commonRetry => 'حاول تاني';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonNext => 'التالي';

  @override
  String get commonSend => 'إرسال';

  @override
  String get commonLoading => 'جاري التحميل…';

  @override
  String get commonEmpty => 'مفيش بيانات لسه';

  @override
  String get commonErrorTitle => 'حصلت مشكلة';

  @override
  String get commonErrorBody => 'مقدرناش نجيب البيانات. اتأكد من الاتصال وحاول تاني.';

  @override
  String get commonOffline => 'مفيش إنترنت · بنحفظ على الموبايل';

  @override
  String get commonRequired => 'مطلوب';

  @override
  String get commonOptional => 'اختياري';

  @override
  String get commonReason => 'السبب';

  @override
  String get commonNote => 'ملاحظة';

  @override
  String commonMinutesShort(num n) {
    return '$n د';
  }

  @override
  String commonHoursShort(num n) {
    return '$n س';
  }

  @override
  String commonDays(num n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n يوم',
      few: '$n أيام',
      two: 'يومين',
      one: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabAttendance => 'الحضور';

  @override
  String get tabLeaves => 'الإجازات';

  @override
  String get tabProjects => 'المشاريع';

  @override
  String get tabProfile => 'حسابي';

  @override
  String get tabApprovals => 'الموافقات';

  @override
  String get tabTeam => 'فريقي';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get themeSystem => 'حسب الجهاز';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get toastRetry => 'إعادة المحاولة';

  @override
  String get commonErrorRetryHint => 'اتأكد من النت وجرّب تاني.';

  @override
  String get commonComingSoon => 'الشاشة دي جاية قريب';

  @override
  String get noAccessTitle => 'مالكش وصول للتطبيق';

  @override
  String get noAccessBody => 'حسابك مش مفعّل في شركة دلوقتي. كلّم الـ HR في شركتك.';

  @override
  String get authSignOut => 'تسجيل الخروج';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get tabNav => 'التنقل الرئيسي';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get approvalsTitle => 'الموافقات';

  @override
  String get teamTodayTitle => 'فريقي النهارده';

  @override
  String get consentTitle => 'الموقع وقت الحضور بس';

  @override
  String get loginWelcome => 'أهلًا بيك';

  @override
  String get loginSubtitle => 'سجّل دخولك بالحساب اللي بعتته لك إدارة الموارد البشرية في شركتك.';

  @override
  String get loginCompanyCode => 'كود الشركة';

  @override
  String get loginIdentifier => 'البريد أو رقم الموبايل';

  @override
  String get loginPassword => 'كلمة المرور';

  @override
  String get loginShowPassword => 'إظهار كلمة المرور';

  @override
  String get loginHidePassword => 'إخفاء كلمة المرور';

  @override
  String get loginForgot => 'نسيت كلمة المرور؟';

  @override
  String get loginSubmit => 'دخول';

  @override
  String get loginDeviceNote => 'أول دخول بيربط حسابك بالموبايل ده. لو غيّرت جهازك هتحتاج موافقة الـ HR.';

  @override
  String get loginSwitchLanguage => 'English';

  @override
  String get loginSwitchLanguageLabel => 'Switch to English';

  @override
  String get loginErrUnknownCompany => 'كود الشركة ده مش موجود. اتأكد منه مع الـ HR.';

  @override
  String get loginErrInvalid => 'البريد أو الموبايل أو كلمة المرور مش صح.';

  @override
  String get loginErrWrongCompany => 'الحساب ده مش تبع الشركة دي. اتأكد من كود الشركة.';

  @override
  String get loginErrNetwork => 'مفيش إنترنت. اتأكد من الاتصال وجرّب تاني.';

  @override
  String get loginErrTooMany => 'محاولات كتير ورا بعض. استنى دقيقة وجرّب تاني.';

  @override
  String get loginForgotTitle => 'نسيت كلمة المرور';

  @override
  String get loginForgotBody => 'اكتب بريدك وهنبعتلك لينك تغيّر بيه كلمة المرور.';

  @override
  String get loginForgotEmail => 'البريد الإلكتروني';

  @override
  String get loginForgotSend => 'ابعت اللينك';

  @override
  String get loginForgotSent => 'لو البريد ده مسجّل، هيوصلك لينك في دقايق.';

  @override
  String get commonInvalidEmail => 'اكتب بريد صحيح';

  @override
  String get deviceApprovalTitle => 'جهازك محتاج موافقة الـ HR';

  @override
  String get deviceApprovalBody => 'سجّلنا طلب ربط الموبايل ده. لحد ما الـ HR يوافق مش هتقدر تسجّل حضور منه.';

  @override
  String get consentMapBadge => 'دائرة 100 متر حوالين المقر';

  @override
  String get consentHeading => 'بنستخدم موقعك لحظة التسجيل بس';

  @override
  String get consentLead => 'عشان نتأكد إنك في مكان الشغل وقت الحضور والانصراف. مفيش أي تتبع مستمر طول اليوم.';

  @override
  String get consentWhenTitle => 'إمتى؟';

  @override
  String get consentWhenBody => 'لما تضغط «حضور» أو «انصراف» بس، والتطبيق مقفول مش بيقرأ موقعك.';

  @override
  String get consentWhatTitle => 'بنسجّل إيه؟';

  @override
  String get consentWhatBody => 'الإحداثيات ودقة الـ GPS والمسافة من الموقع.';

  @override
  String get consentWhoTitle => 'مين يشوفه؟';

  @override
  String get consentWhoBody => 'مديرك المباشر والـ HR بس. الإحداثيات بتتمسح بعد 90 يوم، وتقدر تشوف بياناتك من «حسابي».';

  @override
  String get consentAccept => 'موافق، اسمح بالموقع';

  @override
  String get consentLater => 'مش دلوقتي';

  @override
  String get consentPolicy => 'اقرأ سياسة الخصوصية الكاملة';

  @override
  String get consentPolicyTitle => 'الخصوصية وبيانات الموقع';

  @override
  String get consentPolicyBody =>
      '• بنقرأ الموقع مرة واحدة لما تضغط «حضور» أو «انصراف» — مفيش تتبع في الخلفية ولا طول اليوم.\n• بنسجّل الإحداثيات ودقة الـ GPS والمسافة من موقع الشغل، ونتيجة التسجيل.\n• يشوفها مديرك المباشر والـ HR في شركتك بس. الإدارة التنفيذية بتشوف الأرقام من غير إحداثيات.\n• الإحداثيات بتتمسح تلقائيًا بعد 90 يوم، ويفضل المسافة والنتيجة بس.\n• تقدر تشوف آخر 90 يوم من بياناتك من «حسابي» ← «بيانات موقعي».\n• تقدر تسحب إذن الموقع من إعدادات الموبايل في أي وقت، بس ساعتها مش هتقدر تسجّل حضور بالـ GPS.';

  @override
  String get consentDeniedForever => 'إذن الموقع مقفول للتطبيق. افتحه من الإعدادات علشان تقدر تسجّل حضور.';

  @override
  String get consentOpenSettings => 'افتح الإعدادات';

  @override
  String get checkErrAlreadyCheckedIn => 'إنت مسجّل حضور خلاص.';

  @override
  String get checkErrDeviceNotBound => 'الموبايل ده مش متسجّل باسمك. اتبعت طلب ربط للـ HR.';

  @override
  String get checkErrGpsTooWeak => 'الموقع مش دقيق كفاية. اطلع مكان مفتوح أو جنب شباك وجرّب تاني.';

  @override
  String get checkErrInvalidOfflineTime => 'وقت التسجيل اللي من غير نت مش مظبوط.';

  @override
  String get checkErrLocationRequired => 'لازم نعرف موقعك عشان نسجّل.';

  @override
  String get checkErrMockLocation => 'الموقع شكله متغيّر ببرنامج. اقفل أي تطبيق بيغيّر الموقع وجرّب تاني.';

  @override
  String get checkErrNoCheckIn => 'مفيش حضور متسجّل النهارده عشان تسجّل انصراف.';

  @override
  String get checkErrNoSiteAssigned => 'مفيش موقع شغل متحدد ليك. كلّم الـ HR.';

  @override
  String get checkErrOfflineTooOld => 'التسجيل اللي اتعمل من غير نت قديم ومينفعش يترفع.';

  @override
  String get checkErrOutsideZone => 'إنت بره نطاق الشغل.';

  @override
  String get checkErrExceptionRejected => 'طلب الاستثناء اترفض.';

  @override
  String get checkErrNotAnEmployee => 'حسابك مالوش ملف موظف نشط. كلّم الـ HR.';

  @override
  String get checkErrTooMany => 'محاولات كتير ورا بعض. استنى كام دقيقة وجرّب تاني.';

  @override
  String get checkErrLocationServiceOff => 'الموقع مقفول في الموبايل. افتحه وجرّب تاني.';

  @override
  String get checkErrPermissionDenied => 'محتاجين إذن الموقع عشان نسجّلك.';

  @override
  String get checkErrPermissionDeniedForever => 'إذن الموقع مقفول للتطبيق. افتحه من الإعدادات عشان تسجّل.';

  @override
  String get checkErrGpsTimeout => 'معرفناش نحدد موقعك. اطلع مكان مفتوح وجرّب تاني.';

  @override
  String get checkErrNetwork => 'مفيش إنترنت. اتأكد من الاتصال وجرّب تاني.';

  @override
  String get checkErrSessionExpired => 'الجلسة خلصت. سجّل دخول تاني.';

  @override
  String get checkErrUnknown => 'التسجيل ما تمّش. جرّب تاني.';

  @override
  String homeGreetingMorning(String name) {
    return 'صباح الخير يا $name';
  }

  @override
  String homeGreetingEvening(String name) {
    return 'مساء الخير يا $name';
  }

  @override
  String get homeNotifications => 'الإشعارات';

  @override
  String get homeZoneSection => 'موقعك بالنسبة لمقر الشركة';

  @override
  String get homeYou => 'موقعك';

  @override
  String get homeLocateOnPress => 'بنحدد موقعك بس لما تضغط تسجيل الحضور';

  @override
  String homeDistanceAccuracy(int meters, int accuracy) {
    return 'على بعد $meters متر · دقة GPS ±$accuracy م';
  }

  @override
  String get homeInside => 'داخل النطاق';

  @override
  String get homeOutside => 'خارج النطاق';

  @override
  String get homeRemoteDay => 'يوم شغل من البيت';

  @override
  String get homeRemoteHint => 'سجّل من أي مكان — الموقع بيتسجّل من غير نطاق';

  @override
  String get homeFieldDay => 'يوم ميداني';

  @override
  String get homeFieldHint => 'هتختار موقع الزيارة وإنت بتسجّل';

  @override
  String get homeNoSite => 'مفيش موقع شغل متحدد';

  @override
  String get homeNoSiteHint => 'كلّم الـ HR يحددلك موقع الشغل';

  @override
  String get homeTapToCheckIn => 'اضغط لتسجيل الحضور';

  @override
  String get homeCheckInNow => 'سجّل حضورك الآن';

  @override
  String homeFlexibleShift(String hours) {
    return 'وردية مرنة · $hours ساعات مطلوبة';
  }

  @override
  String homeCheckedInAt(String time) {
    return 'سجّلت حضور الساعة $time';
  }

  @override
  String get homeDayDone => 'يومك خلص. نشوفك بكرة!';

  @override
  String get homeUnavailable => 'غير متاح الآن';

  @override
  String homeDistanceFromCentre(int meters) {
    return 'على بعد $meters متر من مركز الدائرة';
  }

  @override
  String homeOutsideAlert(int meters, int radius) {
    return 'إنت على بعد $meters متر من المقر. قرّب لحد $radius متر عشان الحضور يتفعّل، أو اطلب تسجيل استثنائي.';
  }

  @override
  String homeOutsideAlertReject(int meters, int radius) {
    return 'إنت على بعد $meters متر من المقر. قرّب لحد $radius متر عشان الحضور يتفعّل — الشركة مش بتسمح بالتسجيل من بره النطاق.';
  }

  @override
  String get homeRequestException => 'اطلب تسجيلًا استثنائيًا';

  @override
  String get homeRecheck => 'حدّث موقعي';

  @override
  String get exceptionTitle => 'طلب تسجيل استثنائي';

  @override
  String get exceptionBody =>
      'اكتب سبب التسجيل من بره النطاق. هنسجّل موقعك الحالي، والطلب هيروح لمديرك المباشر يوافق أو يرفض.';

  @override
  String get exceptionReasonLabel => 'السبب';

  @override
  String get exceptionReasonRequired => 'اكتب السبب (5 حروف على الأقل).';

  @override
  String get exceptionQuickClient => 'زيارة عميل';

  @override
  String get exceptionQuickOtherSite => 'شغل في موقع تاني';

  @override
  String get exceptionQuickGps => 'الـ GPS مش مظبوط';

  @override
  String get exceptionSend => 'ابعت الطلب';

  @override
  String get exceptionSent => 'اتبعت طلبك لمديرك. هيوصلك إشعار بالقرار.';

  @override
  String get homeWorkedToday => 'مدة العمل النهارده';

  @override
  String homeInAt(String time) {
    return 'حضور $time';
  }

  @override
  String homeOutAt(String time) {
    return 'انصراف $time';
  }

  @override
  String homeExpectedOut(String time) {
    return 'انصراف متوقع $time';
  }

  @override
  String get homeDayProgress => 'نسبة اليوم';

  @override
  String get homeCheckOut => 'تسجيل الانصراف';

  @override
  String get homeDailyReport => 'التقرير اليومي';

  @override
  String get homeStartBreak => 'بدء استراحة';

  @override
  String get homePresent => 'حاضر';

  @override
  String get homePendingException => 'مستني موافقة المدير';

  @override
  String homeWorkedSemantics(int hours, int minutes) {
    return 'مدة العمل النهارده $hours ساعة و$minutes دقيقة';
  }

  @override
  String durationHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ساعة',
      few: '$n ساعات',
      two: 'ساعتين',
      one: 'ساعة',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دقيقة',
      few: '$n دقايق',
      two: 'دقيقتين',
      one: 'دقيقة',
    );
    return '$_temp0';
  }

  @override
  String durationJoin(String hours, String minutes) {
    return '$hours و$minutes';
  }

  @override
  String homeTimeToStart(String duration) {
    return 'فاضل $duration على بداية الوردية';
  }

  @override
  String homeStartedAgo(String duration) {
    return 'الوردية بدأت من $duration';
  }
}
