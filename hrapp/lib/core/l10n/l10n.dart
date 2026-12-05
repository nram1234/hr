import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

import '../../l10n/gen/app_localizations.dart';

export '../../l10n/gen/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  String get lang => Localizations.localeOf(this).languageCode;
  bool get isArabic => lang == 'ar';
}

/// Number / date formatting. Per D6 the UI shows **Western digits** in both
/// languages; Arabic-Indic (٠١٢٣…) and Persian (۰۱۲۳…) digits typed by the user
/// are normalised with [Fmt.westernDigits] before they are sent anywhere.
abstract final class Fmt {
  static const _arabicIndic = '٠١٢٣٤٥٦٧٨٩';
  static const _persian = '۰۱۲۳۴۵۶۷۸۹';

  /// "٠٨:٤٢" / "۰۸:۴۲" → "08:42".
  static String westernDigits(String s) => s.replaceAllMapped(RegExp('[٠-٩۰-۹]'), (m) {
    final ch = m[0]!;
    final i = _arabicIndic.indexOf(ch);
    return '${i >= 0 ? i : _persian.indexOf(ch)}';
  });

  /// "08:42" → "٠٨:٤٢" (only where a design explicitly asks for Arabic-Indic digits).
  static String arabicIndicDigits(String s) =>
      s.replaceAllMapped(RegExp('[0-9]'), (m) => _arabicIndic[int.parse(m[0]!)]);

  static String number(num n, {int decimals = 0}) =>
      NumberFormat.decimalPatternDigits(locale: 'en', decimalDigits: decimals).format(n);

  /// 08:42
  static String time(DateTime? t) => t == null ? '—' : DateFormat('HH:mm', 'en').format(t.toLocal());

  /// الخميس 3 ديسمبر 2026 / Thursday 3 December 2026
  static String longDate(DateTime d, String lang) => westernDigits(DateFormat('EEEE d MMMM y', lang).format(d));

  /// 3 ديسمبر / 3 Dec
  static String shortDate(DateTime d, String lang) =>
      westernDigits(DateFormat(lang == 'ar' ? 'd MMMM' : 'd MMM', lang).format(d));

  /// الخميس 3 ديسمبر
  static String dayDate(DateTime d, String lang) => westernDigits(DateFormat('EEEE d MMMM', lang).format(d));

  /// ديسمبر 2026
  static String monthYear(DateTime d, String lang) => westernDigits(DateFormat('MMMM y', lang).format(d));

  /// 7:40 from minutes.
  static String hm(int minutes) => '${minutes ~/ 60}:${(minutes % 60).toString().padLeft(2, '0')}';

  static String dateIso(DateTime d) => DateFormat('yyyy-MM-dd', 'en').format(d);
}
