import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../l10n/gen/app_localizations.dart';

export '../../l10n/gen/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  bool get isArabic => Localizations.localeOf(this).languageCode == 'ar';
  String get lang => Localizations.localeOf(this).languageCode;
}

/// Number/date formatting matching the designs: Arabic UI uses Arabic-Indic digits (٠١٢٣…).
abstract final class Fmt {
  static const _arDigits = '٠١٢٣٤٥٦٧٨٩';

  static String digits(String s, String lang) =>
      lang == 'ar' ? s.replaceAllMapped(RegExp('[0-9]'), (m) => _arDigits[int.parse(m[0]!)]) : s;

  static String number(num n, String lang, {int decimals = 0}) {
    final f = NumberFormat.decimalPatternDigits(locale: 'en', decimalDigits: decimals);
    final s = f.format(n);
    return lang == 'ar' ? digits(s.replaceAll(',', '٬'), lang) : s;
  }

  /// 08:42
  static String time(DateTime? t, String lang) =>
      t == null ? '—' : digits(DateFormat('HH:mm').format(t.toLocal()), lang);

  /// الخميس ٣ ديسمبر ٢٠٢٦ / Thursday 3 December 2026
  static String longDate(DateTime d, String lang) => digits(DateFormat('EEEE d MMMM y', lang).format(d), lang);

  /// ٣ ديسمبر / 3 Dec
  static String shortDate(DateTime d, String lang) =>
      digits(DateFormat(lang == 'ar' ? 'd MMMM' : 'd MMM', lang).format(d), lang);

  /// الخميس ٣ ديسمبر
  static String dayDate(DateTime d, String lang) => digits(DateFormat('EEEE d MMMM', lang).format(d), lang);

  /// ديسمبر ٢٠٢٦
  static String monthYear(DateTime d, String lang) => digits(DateFormat('MMMM y', lang).format(d), lang);

  static String month(DateTime d, String lang) => DateFormat('MMMM', lang).format(d);

  /// 7:40 (hours:minutes) from minutes
  static String hm(int minutes, String lang) =>
      digits('${minutes ~/ 60}:${(minutes % 60).toString().padLeft(2, '0')}', lang);

  static String dateIso(DateTime d) => DateFormat('yyyy-MM-dd').format(d);
}
