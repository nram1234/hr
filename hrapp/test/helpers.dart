import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hrapp/app/app.dart' show localizationsDelegates;
import 'package:hrapp/core/l10n/l10n.dart';
import 'package:hrapp/core/theme/theme.dart';

/// Wraps [child] in the app theme + localizations. Fonts come from assets/google_fonts
/// (never the network), so goldens render real Readex Pro / IBM Plex Sans Arabic.
Future<void> pumpHr(WidgetTester tester, Widget child, {String lang = 'ar', bool dark = false, Size? size}) async {
  GoogleFonts.config.allowRuntimeFetching = false;
  if (size != null) {
    tester.view.physicalSize = size * tester.view.devicePixelRatio;
    addTearDown(tester.view.resetPhysicalSize);
  }
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: Locale(lang),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: localizationsDelegates,
      theme: HrTheme.light(),
      darkTheme: HrTheme.dark(),
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        body: SafeArea(
          child: Padding(padding: const EdgeInsets.all(16), child: child),
        ),
      ),
    ),
  );
  await tester.runAsync(GoogleFonts.pendingFonts);
  await tester.pump();
}
