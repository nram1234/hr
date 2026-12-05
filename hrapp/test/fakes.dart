import 'package:flutter_riverpod/misc.dart';
import 'package:hrapp/core/models/models.dart';
import 'package:hrapp/features/auth/domain/session.dart';
import 'package:hrapp/features/auth/presentation/session_provider.dart';
import 'package:hrapp/features/onboarding/data/consent_repository.dart';

const employeeSession = AppSession(
  userId: 'u-emp',
  claims: JwtClaims(tenantId: 't1', employeeId: 'e1', roles: ['employee']),
);
const managerSession = AppSession(
  userId: 'u-mgr',
  claims: JwtClaims(tenantId: 't1', employeeId: 'e2', roles: ['employee', 'team_lead']),
);
const noTenantSession = AppSession(userId: 'u-x', claims: JwtClaims());

/// Fixed session (no Supabase) — `set` lets a test sign in / out.
class FakeSession extends SessionController {
  FakeSession(this.initial);
  final AppSession? initial;

  @override
  AppSession? build() => initial;

  void set(AppSession? s) => state = s;
}

Override sessionOverride(AppSession? s) => sessionProvider.overrideWith(() => FakeSession(s));

class FakeConsentRepository implements ConsentRepository {
  bool serverAccepted = false;
  Object? acceptError;
  final accepted = <({String version, String platform})>[];

  @override
  Future<bool> hasAccepted(String version) async => serverAccepted;

  @override
  Future<void> accept({required String version, required String platform, String? appVersion}) async {
    if (acceptError != null) throw acceptError!;
    accepted.add((version: version, platform: platform));
  }
}

Override consentRepoOverride(ConsentRepository repo) => consentRepositoryProvider.overrideWithValue(repo);
