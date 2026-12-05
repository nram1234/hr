import 'package:flutter_riverpod/misc.dart';
import 'package:hrapp/core/models/models.dart';
import 'package:hrapp/features/auth/domain/session.dart';
import 'package:hrapp/features/auth/presentation/session_provider.dart';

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
