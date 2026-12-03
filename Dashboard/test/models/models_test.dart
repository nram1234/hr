import 'dart:convert';
import 'dart:io';

import 'package:dashboard/core/models/models.dart';
import 'package:flutter_test/flutter_test.dart';

/// Fixtures are real responses captured from the seeded hosted project (see PROGRESS D-05).
dynamic fixture(String name) => jsonDecode(File('test/fixtures/$name.json').readAsStringSync());

List<Map<String, dynamic>> rows(String name) => (fixture(name) as List).cast<Map<String, dynamic>>();

void main() {
  test('tenant_today parses (counts, branches, alerts, pending)', () {
    final t = TenantToday.fromJson(fixture('tenant_today') as Map<String, dynamic>);
    expect(t.total, greaterThan(0));
    expect(t.counts.present + t.counts.late + t.counts.notYet, greaterThan(0));
    expect(t.byBranch, isNotEmpty);
    expect(t.alerts.map((a) => a.type), contains(AlertType.deviceChange));
    expect(t.pending.leavesWaitingHr, isNotNull);
  });

  test('tenant_trend parses', () {
    final points = (fixture('tenant_trend') as List).map((e) => TrendPoint.fromJson(e as Map<String, dynamic>)).toList();
    expect(points.length, 14);
  });

  test('leave preview parses', () {
    final p = LeavePreview.fromJson(fixture('leave_preview') as Map<String, dynamic>);
    expect(p.workingDays, greaterThan(0));
    expect(p.approvalPath.first.step, 'employee');
    expect(p.team?.size, greaterThan(0));
  });

  test('sa_list_tenants + detail parse', () {
    final l = SaTenantList.fromJson(fixture('sa_list_tenants') as Map<String, dynamic>);
    expect(l.rows.map((r) => r.code), contains('NILE-TECH'));
    expect(l.rows.map((r) => r.status), contains(TenantStatus.pastDue));
    final d = SaTenantDetail.fromJson(fixture('sa_tenant_detail') as Map<String, dynamic>);
    expect(d.tenant['code'], isNotNull);
  });

  test('table rows parse', () {
    expect(rows('sites').map(Site.fromJson).first.lat, isNonZero);
    expect(rows('employees').map(Employee.fromJson), isNotEmpty);
    expect(rows('attendance_events').map(AttendanceEvent.fromJson).first.serverTime.isUtc, isTrue);
    expect(rows('attendance_locations').map(AttendanceLocation.fromJson), isNotEmpty);
    expect(rows('leave_requests').map(LeaveRequest.fromJson), isNotEmpty);
    expect(rows('leave_balances').map(LeaveBalance.fromJson).first.year, 2026);
  });

  test('round trip keeps snake_case keys', () {
    final e = Employee.fromJson(rows('employees').first);
    final json = e.toJson();
    expect(json.containsKey('full_name_ar'), isTrue);
    expect(Employee.fromJson(json), e);
    expect(AppRoleX.parse('company_admin'), AppRole.companyAdmin);
  });
}
