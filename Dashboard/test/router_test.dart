import 'package:dashboard/app/router.dart';
import 'package:dashboard/core/models/enums.dart';
import 'package:dashboard/features/auth/domain/session.dart';
import 'package:flutter_test/flutter_test.dart';

AppSession s({Set<AppRole> roles = const {AppRole.employee}, bool sa = false, String? tenant = 't'}) =>
    AppSession(userId: 'u', email: 'e', tenantId: sa ? null : tenant, employeeId: sa ? null : 'e', roles: roles, platformAdmin: sa);

void main() {
  test('signed out → login (keeps the target)', () {
    expect(redirectFor(null, '/'), '/login');
    expect(redirectFor(null, '/employees'), '/login?from=%2Femployees');
    expect(redirectFor(null, '/login'), isNull);
  });

  test('HR and executive use the dashboard; employees and team leads get "no access"', () {
    expect(redirectFor(s(roles: {AppRole.employee, AppRole.hr}), '/employees'), isNull);
    expect(redirectFor(s(roles: {AppRole.employee, AppRole.executive}), '/'), isNull);
    expect(redirectFor(s(), '/'), '/no-access');
    expect(redirectFor(s(roles: {AppRole.employee, AppRole.teamLead}), '/leaves'), '/no-access');
    expect(redirectFor(s(), '/no-access'), isNull);
  });

  test('tenant users cannot open /sa; Super Admin only sees /sa', () {
    expect(redirectFor(s(roles: {AppRole.hr}), '/sa/tenants'), '/');
    expect(redirectFor(s(sa: true), '/'), '/sa/tenants');
    expect(redirectFor(s(sa: true), '/sa/tenants/x'), isNull);
    expect(redirectFor(s(sa: true), '/login'), '/sa/tenants');
  });

  test('signed-in user leaves the login page; invite/recovery forces set-password', () {
    expect(redirectFor(s(roles: {AppRole.hr}), '/login'), '/');
    expect(redirectFor(s(roles: {AppRole.hr}), '/', passwordSetup: true), '/set-password');
  });

  test('JWT claims parse into a session', () {
    // header.payload.signature with payload {"tenant_id":"t1","employee_id":"e1","roles":["employee","hr"],"platform_admin":false}
    const token = 'eyJhbGciOiJIUzI1NiJ9.eyJ0ZW5hbnRfaWQiOiJ0MSIsImVtcGxveWVlX2lkIjoiZTEiLCJyb2xlcyI6WyJlbXBsb3llZSIsImhyIl0sInBsYXRmb3JtX2FkbWluIjpmYWxzZX0.x';
    final session = AppSession.fromAccessToken(userId: 'u', accessToken: token);
    expect(session.tenantId, 't1');
    expect(session.roles, {AppRole.employee, AppRole.hr});
    expect(session.canUseDashboard, isTrue);
    expect(session.readOnly, isFalse);
  });
}
