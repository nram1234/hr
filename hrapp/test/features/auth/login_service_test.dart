import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/core/device/device_identity.dart';
import 'package:hrapp/core/models/models.dart';
import 'package:hrapp/core/storage/secure_store.dart';
import 'package:hrapp/features/auth/domain/login.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../fake_auth_api.dart';

Future<({String platform, String? model, String? osVersion})> _info() async =>
    (platform: 'android', model: 'samsung SM-A225F', osVersion: '13');

void main() {
  late FakeAuthApi api;
  late LoginService service;
  String? remembered;

  setUp(() {
    api = FakeAuthApi();
    remembered = null;
    service = LoginService(
      api: api,
      devices: DeviceIdentityService(MemorySecureStore(), info: _info),
      rememberCode: (c) async => remembered = c,
    );
  });

  Future<LoginOutcome> login({String code = ' nile-tech ', String id = 'ahmed.samir@niletech.test'}) =>
      service.login(companyCode: code, identifier: id, password: 'pw');

  test('success: code normalised, signed in, device bound, code remembered', () async {
    final r = await login();
    expect(r, isA<LoginSuccess>());
    expect((r as LoginSuccess).tenant.name, 'نايل تك');
    expect(api.calls, ['tenant:NILE-TECH', 'signIn', 'bind']);
    expect(api.lastSignIn, (email: 'ahmed.samir@niletech.test', phone: null));
    expect(api.boundDevice!.hash, hasLength(64));
    expect(api.boundDevice!.platform, 'android');
    expect(remembered, 'NILE-TECH');
  });

  test('wrong company code → unknown company, no sign-in attempted', () async {
    expect(await login(code: 'NOPE'), isA<LoginUnknownCompany>());
    expect(api.calls, ['tenant:NOPE']);
  });

  test('device needs HR approval', () async {
    api.bindStatus = 'pending_approval';
    expect(await login(), isA<LoginDeviceNeedsApproval>());
  });

  test('bad password → invalid credentials', () async {
    api.signInError = const AuthException('Invalid login credentials', code: 'invalid_credentials');
    expect(await login(), isA<LoginInvalidCredentials>());
    expect(api.calls, isNot(contains('bind')));
  });

  test('account from another company → signed out again', () async {
    api.claims = const JwtClaims(tenantId: 't-riyada', employeeId: 'e9', roles: ['employee']);
    expect(await login(), isA<LoginWrongCompany>());
    expect(api.calls.last, 'signOut');
    expect(remembered, isNull);
  });

  test('suspended (no tenant claims) → no access, signed out', () async {
    api.claims = const JwtClaims();
    expect(await login(), isA<LoginNoAccess>());
    expect(api.calls.last, 'signOut');
  });

  test('network failure on lookup → failed(network)', () async {
    final failing = _ThrowingApi();
    final s = LoginService(
      api: failing,
      devices: DeviceIdentityService(MemorySecureStore(), info: _info),
    );
    final r = await s.login(companyCode: 'NILE-TECH', identifier: 'a@b.c', password: 'pw');
    expect((r as LoginFailed).failure.code, 'network');
  });

  test('bind_device error does not block sign-in', () async {
    api.bindError = const PostgrestException(message: 'invalid device', code: '22023');
    expect(await login(), isA<LoginSuccess>());
  });

  test('identifier parsing: email vs phone (Arabic digits, 00 prefix, spacing)', () {
    expect(parseIdentifier(' Ahmed@NileTech.test '), (email: 'ahmed@niletech.test', phone: null));
    expect(parseIdentifier('٠١٠ ١٢٣٤ ٥٦٧٨'), (email: null, phone: '01012345678'));
    expect(parseIdentifier('0020 (10) 1234-5678'), (email: null, phone: '+201012345678'));
    expect(normalizeCompanyCode(' nile-tech٢ '), 'NILE-TECH2');
  });
}

class _ThrowingApi extends FakeAuthApi {
  @override
  Future<TenantPublic?> tenantByCode(String code) async => throw http.ClientException('Failed host lookup');
}
