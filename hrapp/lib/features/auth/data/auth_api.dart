import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/device/device_identity.dart';
import '../../../core/models/models.dart';

/// Thin wrapper over Supabase Auth + the login RPCs (BACKEND_API §1, §5) so the login flow is unit-testable.
abstract interface class AuthApi {
  /// `null` when no active tenant has this code.
  Future<TenantPublic?> tenantByCode(String code);

  /// Signs in and returns the new access token's claims. Throws [AuthException] on bad credentials.
  Future<JwtClaims> signIn({String? email, String? phone, required String password});

  Future<DeviceBinding> bindDevice(DeviceIdentity device);

  Future<void> signOut();

  Future<void> resetPassword(String email);
}

class SupabaseAuthApi implements AuthApi {
  SupabaseAuthApi(this._client);

  final SupabaseClient _client;

  @override
  Future<TenantPublic?> tenantByCode(String code) async {
    final res = await _client.rpc<Object?>('tenant_by_code', params: {'p_code': code});
    return res is Map<String, dynamic> ? TenantPublic.fromJson(res) : null;
  }

  @override
  Future<JwtClaims> signIn({String? email, String? phone, required String password}) async {
    final res = await _client.auth.signInWithPassword(email: email, phone: phone, password: password);
    final token = res.session?.accessToken;
    if (token == null) throw const AuthException('no session', code: 'no_session');
    return JwtClaims.fromAccessToken(token);
  }

  @override
  Future<DeviceBinding> bindDevice(DeviceIdentity device) async {
    final res = await _client.rpc<Map<String, dynamic>>(
      'bind_device',
      params: {
        'p_device_hash': device.hash,
        'p_platform': device.platform,
        'p_model': device.model,
        'p_os_version': device.osVersion,
      },
    );
    return DeviceBinding.fromJson(res);
  }

  @override
  Future<void> signOut() => _client.auth.signOut();

  @override
  Future<void> resetPassword(String email) => _client.auth.resetPasswordForEmail(email);
}

final authApiProvider = Provider<AuthApi>((ref) => SupabaseAuthApi(Supabase.instance.client));
