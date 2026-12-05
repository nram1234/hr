import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hrapp/app/app.dart' show localizationsDelegates;
import 'package:hrapp/core/l10n/l10n.dart';
import 'package:hrapp/core/theme/theme.dart';

/// Wraps [child] in the app theme + localizations. Fonts come from assets/google_fonts
/// (never the network), so goldens render real Readex Pro / IBM Plex Sans Arabic.
/// [bare] renders [child] as the whole page (no Scaffold / padding wrapper).
Future<void> pumpHr(
  WidgetTester tester,
  Widget child, {
  String lang = 'ar',
  bool dark = false,
  Size? size,
  bool bare = false,

  /// Providers for the whole app (placed above MaterialApp, like `main()` does, so dialogs/sheets see them).
  ProviderContainer? container,
}) async {
  GoogleFonts.config.allowRuntimeFetching = false;
  await tester.runAsync(_loadIconFont);
  if (size != null) {
    tester.view.physicalSize = size * tester.view.devicePixelRatio;
    addTearDown(tester.view.resetPhysicalSize);
  }
  final app = MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: Locale(lang),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: localizationsDelegates,
    theme: HrTheme.light(),
    darkTheme: HrTheme.dark(),
    themeMode: dark ? ThemeMode.dark : ThemeMode.light,
    home: bare
        ? child
        : Scaffold(
            body: SafeArea(
              child: Padding(padding: const EdgeInsets.all(16), child: child),
            ),
          ),
  );
  await tester.pumpWidget(container == null ? app : UncontrolledProviderScope(container: container, child: app));
  await tester.runAsync(GoogleFonts.pendingFonts);
  await tester.pump();
}

var _iconFontLoaded = false;

/// Material Icons from the Flutter SDK cache, so goldens show real icons instead of boxes.
Future<void> _loadIconFont() async {
  if (_iconFontLoaded) return;
  _iconFontLoaded = true;
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root == null) return;
  final f = File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (!f.existsSync()) return;
  final bytes = f.readAsBytesSync();
  await (FontLoader('MaterialIcons')..addFont(Future.value(ByteData.sublistView(bytes)))).load();
}
