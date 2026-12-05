import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Overridden in `main()` with the loaded instance.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider must be overridden in main()'),
);

/// App language: Arabic by default, persisted on the device.
final localeProvider = NotifierProvider<LocaleController, Locale>(LocaleController.new);

class LocaleController extends Notifier<Locale> {
  static const key = 'locale';
  static const supported = [Locale('ar'), Locale('en')];

  @override
  Locale build() =>
      ref.read(sharedPreferencesProvider).getString(key) == 'en' ? const Locale('en') : const Locale('ar');

  Future<void> set(Locale locale) async {
    state = locale;
    await ref.read(sharedPreferencesProvider).setString(key, locale.languageCode);
  }

  Future<void> toggle() => set(state.languageCode == 'ar' ? const Locale('en') : const Locale('ar'));
}

/// Theme: system / light / dark, persisted on the device.
final themeModeProvider = NotifierProvider<ThemeModeController, ThemeMode>(ThemeModeController.new);

class ThemeModeController extends Notifier<ThemeMode> {
  static const key = 'theme_mode';

  @override
  ThemeMode build() => switch (ref.read(sharedPreferencesProvider).getString(key)) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  Future<void> set(ThemeMode mode) async {
    state = mode;
    await ref.read(sharedPreferencesProvider).setString(key, mode.name);
  }
}
