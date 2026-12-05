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
}
