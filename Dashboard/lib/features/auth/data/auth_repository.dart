import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/models/org.dart';
import '../../../core/supabase/supabase.dart';
import '../domain/session.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) => AuthRepository(ref.watch(supabaseProvider)));

/// Sign-in failures the login screen distinguishes.
enum SignInFailure { companyNotFound, invalidCredentials, wrongCompany, notDashboardUser, generic }

class SignInException implements Exception {
  const SignInException(this.failure);
  final SignInFailure failure;
}

class AuthRepository {
  AuthRepository(this._db);
  final SupabaseClient _db;

  Stream<AuthState> get changes => _db.auth.onAuthStateChange;

  AppSession? get current {
    final s = _db.auth.currentSession;
    if (s == null) return null;
    return AppSession.fromAccessToken(userId: s.user.id, email: s.user.email, accessToken: s.accessToken);
  }

  Future<TenantBranding?> tenantByCode(String code) async {
    final res = await _db.rpc<dynamic>('tenant_by_code', params: {'p_code': code});
    if (res == null) return null;
    return TenantBranding.fromJson((res as Map).cast<String, dynamic>());
  }

  /// Company-code login (HR / admin / executive). Super Admin passes [companyCode] = null.
  Future<AppSession> signIn({String? companyCode, required String email, required String password}) async {
    TenantBranding? tenant;
    if (companyCode != null) {
      tenant = await tenantByCode(companyCode);
      if (tenant == null) throw const SignInException(SignInFailure.companyNotFound);
    }
    try {
      await _db.auth.signInWithPassword(email: email.trim(), password: password);
    } on AuthException {
      throw const SignInException(SignInFailure.invalidCredentials);
    }
    final session = current!;
    if (tenant != null && session.tenantId != tenant.id) {
      await signOut();
      throw const SignInException(SignInFailure.wrongCompany);
    }
    if (tenant == null && !session.platformAdmin) {
      await signOut();
      throw const SignInException(SignInFailure.notDashboardUser);
    }
    return session;
  }

  Future<void> signOut() => _db.auth.signOut();

  Future<void> sendPasswordReset(String email, {String? redirectTo}) =>
      _db.auth.resetPasswordForEmail(email.trim(), redirectTo: redirectTo);

  /// After an invite / recovery link: the user is signed in with a temporary session and picks a password.
  Future<void> setPassword(String password) => _db.auth.updateUser(UserAttributes(password: password));
}
