import 'package:dashboard/core/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

Widget _app(Locale locale, Widget child) => MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: child,
    );

void main() {
  setUpAll(() async {
    await initializeDateFormatting('ar');
    await initializeDateFormatting('en');
  });

  testWidgets('Arabic is RTL, English is LTR, same keys', (tester) async {
    late TextDirection dir;
    late String title;
    final probe = Builder(builder: (c) {
      dir = Directionality.of(c);
      title = c.l10n.navOverview;
      return const SizedBox();
    });
    await tester.pumpWidget(_app(const Locale('ar'), probe));
    expect(dir, TextDirection.rtl);
    expect(title, 'نظرة عامة');
    await tester.pumpWidget(_app(const Locale('en'), probe));
    await tester.pump();
    expect(dir, TextDirection.ltr);
    expect(title, 'Overview');
  });

  test('Arabic UI uses Arabic-Indic digits', () {
    expect(Fmt.digits('08:42', 'ar'), '٠٨:٤٢');
    expect(Fmt.number(6120, 'ar'), '٦٬١٢٠');
    expect(Fmt.number(6120, 'en'), '6,120');
    expect(Fmt.hm(400, 'en'), '6:40');
    expect(Fmt.shortDate(DateTime(2026, 12, 3), 'ar'), '٣ ديسمبر');
  });
}
