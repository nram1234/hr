import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/app.dart';
import 'app/preferences.dart';
import 'core/env/env.dart';
import 'core/supabase/supabase.dart';

Future<void> main() async {
  await runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();
    usePathUrlStrategy();
    // Readex Pro is bundled in assets/google_fonts — never fetch at runtime (no fallback-font flash on web).
    GoogleFonts.config.allowRuntimeFetching = false;

    FlutterError.onError = (details) {
      FlutterError.presentError(details);
      debugPrint('FlutterError: ${details.exceptionAsString()}');
    };

    if (!Env.isConfigured) {
      runApp(const _MissingEnvApp());
      return;
    }

    await Supabase.initialize(url: Env.supabaseUrl, publishableKey: Env.supabaseAnonKey);
    final prefs = await SharedPreferences.getInstance();

    runApp(
      ProviderScope(
        retry: providerRetry,
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const DashboardApp(),
      ),
    );
  }, (error, stack) {
    if (kDebugMode) debugPrint('Uncaught: $error\n$stack');
  });
}

class _MissingEnvApp extends StatelessWidget {
  const _MissingEnvApp();

  @override
  Widget build(BuildContext context) => const MaterialApp(
        home: Scaffold(body: Center(child: SelectableText(Env.missingMessage))),
      );
}
