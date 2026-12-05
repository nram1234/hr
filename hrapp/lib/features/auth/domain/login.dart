import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/preferences.dart';
import '../../../core/device/device_identity.dart';
import '../../../core/failures/failure.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/log/log.dart';
import '../../../core/models/models.dart';
import '../data/auth_api.dart';

/// What the Login screen should show after a sign-in attempt.
sealed class LoginOutcome {
  const LoginOutcome();
}

/// Signed in on the bound device.
final class LoginSuccess extends LoginOutcome {
  const LoginSuccess(this.tenant);
  final TenantPublic tenant;
}

/// Signed in, but this phone isn't the bound device → HR must approve it (check-in blocked until then).
final class LoginDeviceNeedsApproval extends LoginOutcome {
  const LoginDeviceNeedsApproval(this.tenant);
  final TenantPublic tenant;
}

/// No active company with that code.
final class LoginUnknownCompany extends LoginOutcome {
  const LoginUnknownCompany();
}

/// Wrong email/phone or password.
final class LoginInvalidCredentials extends LoginOutcome {
  const LoginInvalidCredentials();
}

/// The account belongs to another company (JWT tenant ≠ code's tenant) → signed out again.
final class LoginWrongCompany extends LoginOutcome {
  const LoginWrongCompany();
}

/// Valid account but not an active employee of an active tenant → signed out again.
final class LoginNoAccess extends LoginOutcome {
  const LoginNoAccess();
}

final class LoginFailed extends LoginOutcome {
  const LoginFailed(this.failure);
  final Failure failure;
}

/// Email if it contains "@", otherwise a phone number: Arabic-Indic digits → Western, spaces/dashes/brackets
/// removed, leading `00` → `+`.
({String? email, String? phone}) parseIdentifier(String raw) {
  final s = Fmt.westernDigits(raw.trim());
  if (s.contains('@')) return (email: s.toLowerCase(), phone: null);
  var p = s.replaceAll(RegExp(r'[\s\-()]'), '');
  if (p.startsWith('00')) p = '+${p.substring(2)}';
  return (email: null, phone: p);
}

/// Company code as the server compares it (`upper(trim(code))`), Western digits.
String normalizeCompanyCode(String raw) => Fmt.westernDigits(raw.trim()).toUpperCase();

class LoginService {
  LoginService({required this.api, required this.devices, this.rememberCode});

  final AuthApi api;
  final DeviceIdentityService devices;
  final Future<void> Function(String code)? rememberCode;

  Future<LoginOutcome> login({
    required String companyCode,
    required String identifier,
    required String password,
  }) async {
    final code = normalizeCompanyCode(companyCode);
    final tenant = await Result.guard(() => api.tenantByCode(code));
    if (tenant case Err(:final failure)) return LoginFailed(failure);
    final t = tenant.valueOrNull;
    if (t == null) return const LoginUnknownCompany();

    final id = parseIdentifier(identifier);
    final signedIn = await Result.guard(() => api.signIn(email: id.email, phone: id.phone, password: password));
    if (signedIn case Err(:final failure)) {
      return failure is AuthFailure && _badCredentials.contains(failure.code)
          ? const LoginInvalidCredentials()
          : LoginFailed(failure);
    }
    final claims = signedIn.valueOrNull!;

    if (!claims.hasTenant) {
      await _signOutQuietly();
      return const LoginNoAccess();
    }
    if (claims.tenantId != t.id) {
      await _signOutQuietly();
      return const LoginWrongCompany();
    }
    await rememberCode?.call(code);

    final bound = await Result.guard(() async => api.bindDevice(await devices.identity()));
    if (bound case Err(:final failure)) {
      // Signed in fine; attendance-check re-checks the device and files the request itself.
      Log.error('bind_device failed: $failure');
      return LoginSuccess(t);
    }
    return bound.valueOrNull!.needsApproval ? LoginDeviceNeedsApproval(t) : LoginSuccess(t);
  }

  static const _badCredentials = {'invalid_credentials', 'invalid_grant', 'user_not_found', 'phone_not_confirmed'};

  Future<void> _signOutQuietly() async {
    try {
      await api.signOut();
    } on Object catch (e) {
      Log.error('signOut after rejected login failed: $e');
    }
  }
}

/// Last company code used on this phone (pre-fills Login).
final lastCompanyCodeProvider = Provider<String?>(
  (ref) => ref.watch(sharedPreferencesProvider).getString('company_code'),
);

final loginServiceProvider = Provider<LoginService>(
  (ref) => LoginService(
    api: ref.watch(authApiProvider),
    devices: ref.watch(deviceIdentityProvider),
    rememberCode: (code) => ref.read(sharedPreferencesProvider).setString('company_code', code),
  ),
);
