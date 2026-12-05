import 'package:hrapp/core/device/device_identity.dart';
import 'package:hrapp/core/models/models.dart';
import 'package:hrapp/features/auth/data/auth_api.dart';

const nile = TenantPublic(id: 't-nile', code: 'NILE-TECH', name: 'نايل تك');

class FakeAuthApi implements AuthApi {
  TenantPublic? tenant = nile;
  JwtClaims claims = const JwtClaims(tenantId: 't-nile', employeeId: 'e1', roles: ['employee']);
  Object? signInError;
  String bindStatus = 'active';
  Object? bindError;
  final calls = <String>[];
  ({String? email, String? phone})? lastSignIn;
  DeviceIdentity? boundDevice;

  @override
  Future<TenantPublic?> tenantByCode(String code) async {
    calls.add('tenant:$code');
    return code == nile.code ? tenant : null;
  }

  @override
  Future<JwtClaims> signIn({String? email, String? phone, required String password}) async {
    calls.add('signIn');
    lastSignIn = (email: email, phone: phone);
    if (signInError != null) throw signInError!;
    return claims;
  }

  @override
  Future<DeviceBinding> bindDevice(DeviceIdentity device) async {
    calls.add('bind');
    boundDevice = device;
    if (bindError != null) throw bindError!;
    return DeviceBinding(status: bindStatus, deviceId: 'd1');
  }

  @override
  Future<void> signOut() async => calls.add('signOut');

  @override
  Future<void> resetPassword(String email) async => calls.add('reset:$email');
}
