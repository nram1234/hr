import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// The Supabase client. Widgets never use it directly — only repositories do.
final supabaseProvider = Provider<SupabaseClient>((ref) => Supabase.instance.client);

/// Maps PostgREST/Auth errors to a short code the UI can translate.
String errorCode(Object e) => switch (e) {
      PostgrestException(:final code, :final message) => code == '42501' ? 'not_allowed' : (code == '22023' ? message : (code ?? 'error')),
      AuthException(:final code) => code ?? 'auth_error',
      _ => 'error',
    };

/// Riverpod 3 retries failing providers by default. Retry only transient failures (network) up to 3 times;
/// errors the server answered with (permission, validation) are shown immediately.
Duration? providerRetry(int retryCount, Object error) {
  if (error is PostgrestException || error is AuthException || error is FormatException || error is TypeError) return null;
  if (retryCount >= 3) return null;
  return Duration(milliseconds: 400 * (1 << retryCount));
}
