import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/models/org.dart';
import '../../../core/supabase/supabase.dart';
import '../domain/session.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) => SupabaseAuthRepository(ref.watch(supabaseProvider)));

/// Sign-in failures the login screen distinguishes.
enum SignInFailure { companyNotFound, invalidCredentials, wrongCompany, notDashboardUser, generic }

class SignInException implements Exception {
  const SignInException(this.failure);
  final SignInFailure failure;
}

abstract interface class AuthRepository {
  Stream<AuthState> get changes;
  AppSession? get current;
  Future<TenantBranding?> tenantByCode(String code);

  /// Company-code login (HR / admin / executive). Super Admin passes [companyCode] = null.
  Future<AppSession> signIn({String? companyCode, required String email, required String password});
  Future<void> signOut();
  Future<void> sendPasswordReset(String email, {String? redirectTo});

  /// After an invite / recovery link the user is signed in temporarily and picks a password.
  Future<void> setPassword(String password);
}

class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._db);
  final SupabaseClient _db;

  @override
  Stream<AuthState> get changes => _db.auth.onAuthStateChange;

  @override
  AppSession? get current {
    final s = _db.auth.currentSession;
    if (s == null) return null;
    return AppSession.fromAccessToken(userId: s.user.id, email: s.user.email, accessToken: s.accessToken);
  }

  @override
  Future<TenantBranding?> tenantByCode(String code) async {
    final res = await _db.rpc<dynamic>('tenant_by_code', params: {'p_code': code});
    if (res == null) return null;
    return TenantBranding.fromJson((res as Map).cast<String, dynamic>());
  }

  @override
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

  @override
  Future<void> signOut() => _db.auth.signOut();

  @override
  Future<void> sendPasswordReset(String email, {String? redirectTo}) =>
      _db.auth.resetPasswordForEmail(email.trim(), redirectTo: redirectTo);

  @override
  Future<void> setPassword(String password) => _db.auth.updateUser(UserAttributes(password: password));
}
