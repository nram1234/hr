import 'package:dashboard/core/l10n/l10n.dart';
import 'package:dashboard/core/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';

/// The four visual variants every screen must support.
const variants = [
  (Locale('ar'), Brightness.light),
  (Locale('ar'), Brightness.dark),
  (Locale('en'), Brightness.light),
  (Locale('en'), Brightness.dark),
];

Future<void> setUpTestEnv() async {
  GoogleFonts.config.allowRuntimeFetching = false;
  await initializeDateFormatting('ar');
  await initializeDateFormatting('en');
}

/// Text scale applied by [testApp] (set per test for accessibility checks).
double testTextScale = 1;

Widget testApp(
  Widget child, {
  Locale locale = const Locale('ar'),
  Brightness brightness = Brightness.light,
  List<Override> overrides = const [],
  Size size = const Size(1400, 1000),
}) =>
    ProviderScope(
      retry: (_, _) => null,
      overrides: overrides,
      child: MediaQuery(
        data: MediaQueryData(size: size, textScaler: TextScaler.linear(testTextScale)),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: brightness == Brightness.light ? HrTheme.light() : HrTheme.dark(),
          home: Scaffold(body: child),
        ),
      ),
    );

Future<void> setViewSize(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// Arabic strings without a widget tree (for pure-function tests).
AppLocalizations lookupAppLocalizationsForTest([String lang = 'ar']) => lookupAppLocalizations(Locale(lang));
