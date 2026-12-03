/// Build-time configuration from `--dart-define-from-file=env/<flavor>.json`.
/// Only the publishable (anon) key is ever shipped — never the service-role key.
abstract final class Env {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  static const appEnv = String.fromEnvironment('APP_ENV', defaultValue: 'dev');

  static bool get isConfigured => supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;

  /// Message shown instead of the app when the build is missing its env file.
  static const missingMessage =
      'Missing SUPABASE_URL / SUPABASE_ANON_KEY.\n'
      'Run with: flutter run -d chrome --dart-define-from-file=env/dev.json';
}
