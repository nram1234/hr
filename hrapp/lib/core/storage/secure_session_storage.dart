import 'package:supabase_flutter/supabase_flutter.dart';

import 'secure_store.dart';

/// Keeps the Supabase session (access + refresh token) in the platform keystore
/// instead of SharedPreferences. Passed to `Supabase.initialize(authOptions:)`.
class SecureSessionStorage extends LocalStorage {
  SecureSessionStorage(this._store);

  static const key = 'sb_session';
  final SecureStore _store;

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> hasAccessToken() async => (await _store.read(key)) != null;

  @override
  Future<String?> accessToken() => _store.read(key);

  @override
  Future<void> persistSession(String persistSessionString) => _store.write(key, persistSessionString);

  @override
  Future<void> removePersistedSession() => _store.delete(key);
}
