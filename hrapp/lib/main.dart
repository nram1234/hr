import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app/app.dart';
import 'app/preferences.dart';
import 'core/env/env.dart';
import 'core/log/log.dart';

Future<void> main() async {
  await runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();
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

    await Supabase.initialize(url: Env.supabaseUrl, publishableKey: Env.supabaseAnonKey);
    await (initializeDateFormatting('ar'), initializeDateFormatting('en')).wait;
    final prefs = await SharedPreferences.getInstance();
    Log.info('Started (${Env.appEnv}).');

    runApp(ProviderScope(overrides: [sharedPreferencesProvider.overrideWithValue(prefs)], child: const HrApp()));
  }, Log.error);
}
