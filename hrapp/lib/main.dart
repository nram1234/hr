import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/app.dart';
import 'app/preferences.dart';
import 'core/env/env.dart';
import 'core/log/log.dart';
import 'core/storage/secure_session_storage.dart';
import 'core/storage/secure_store.dart';

Future<void> main() async {
  await runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();
    // Fonts are bundled in assets/google_fonts (works offline, no fallback-font flash).
    GoogleFonts.config.allowRuntimeFetching = false;
    LicenseRegistry.addLicense(() async* {
      for (final f in ['ReadexPro', 'IBMPlexSansArabic']) {
        yield LicenseEntryWithLineBreaks([f], await rootBundle.loadString('assets/google_fonts/OFL-$f.txt'));
      }
    });
    FlutterError.onError = (details) {
      FlutterError.presentError(details);
      Log.error(details.exception, details.stack);
    };

    final problems = Env.problems;
    if (problems.isNotEmpty) {
      Log.error('Invalid env: ${problems.join(' ')}');
      runApp(MissingEnvApp(problems: problems));
      return;
    }

    await Supabase.initialize(
      url: Env.supabaseUrl,
      publishableKey: Env.supabaseAnonKey,
      // Tokens live in the Keychain / Android Keystore, not SharedPreferences.
      authOptions: FlutterAuthClientOptions(localStorage: SecureSessionStorage(const PlatformSecureStore())),
    );
    await (initializeDateFormatting('ar'), initializeDateFormatting('en')).wait;
    final prefs = await SharedPreferences.getInstance();
    Log.info('Started (${Env.appEnv}).');

    runApp(ProviderScope(overrides: [sharedPreferencesProvider.overrideWithValue(prefs)], child: const HrApp()));
  }, Log.error);
}
