/// Build-time configuration from `--dart-define-from-file=env/<flavor>.json`.
///
/// Only the publishable (anon) key may ship in the app — a service-role /
/// secret key is refused at startup.
abstract final class Env {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseAnonKey = String.fromEnvironment('SUPABASE_ANON_KEY');
  static const appEnv = String.fromEnvironment('APP_ENV', defaultValue: 'dev');

  static bool get isProd => appEnv == 'prod';

  /// Problems with the compiled-in configuration; empty when the app can start.
  static List<String> get problems => validate(url: supabaseUrl, key: supabaseAnonKey);

  static List<String> validate({required String url, required String key}) {
    final out = <String>[];
    final uri = Uri.tryParse(url);
    if (url.isEmpty) {
      out.add('SUPABASE_URL is missing.');
    } else if (uri == null || !uri.hasScheme || uri.host.isEmpty) {
      out.add('SUPABASE_URL is not a valid URL.');
    }
    if (key.isEmpty) {
      out.add('SUPABASE_ANON_KEY is missing.');
    } else if (key.startsWith('sb_secret_') || _isServiceRoleJwt(key)) {
      out.add('SUPABASE_ANON_KEY is a secret / service-role key — use the publishable key.');
    }
    return out;
  }

  static bool _isServiceRoleJwt(String key) {
    final parts = key.split('.');
    if (parts.length != 3) return false;
    try {
      final payload = String.fromCharCodes(_b64(parts[1]));
      return payload.contains('"service_role"');
    } on FormatException {
      return false;
    }
  }

  static List<int> _b64(String s) {
    final pad = (4 - s.length % 4) % 4;
    return Uri.parse('data:;base64,${s.replaceAll('-', '+').replaceAll('_', '/')}${'=' * pad}').data!.contentAsBytes();
  }

  static const runHint = 'Run with: flutter run --dart-define-from-file=env/dev.json';
}
