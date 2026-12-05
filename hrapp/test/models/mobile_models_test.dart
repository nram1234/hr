import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hrapp/core/models/models.dart';

/// Real responses captured from the seeded hosted project (2026-12-05, a weekend).
Map<String, dynamic> fixture(String name) =>
    jsonDecode(File('test/fixtures/$name.json').readAsStringSync()) as Map<String, dynamic>;

/// The receipt example from BACKEND_API.md §5 `attendance_check`.
const receiptJson = '''
{ "event_id": "e1", "kind": "in", "result": "accepted", "reject_reason": null,
  "server_time": "2026-12-03T06:42:10Z", "effective_time": "2026-12-03T06:42:10Z", "work_date": "2026-12-03",
  "uploaded_late": false, "method": "gps", "distance_m": 42.0, "accuracy_m": 8,
  "site": { "id": "s1", "name_ar": "المقر · القاهرة الجديدة", "name_en": "HQ · New Cairo", "radius_m": 100 },
  "day": { "status": "present", "first_in": "2026-12-03T06:42:10Z", "last_out": null, "late_minutes": 0,
           "worked_minutes": 0 } }
''';

void main() {
  test('tenant_by_code', () {
    final t = TenantPublic.fromJson(fixture('tenant_by_code'));
    expect(t.code, 'NILE-TECH');
    expect(t.name, 'نايل تك');
    expect(t.nameEn, 'Nile Tech');
    expect(t.defaultLocale, 'ar');
    expect(TenantPublic.fromJson(t.toJson()), t);
  });

  test('JWT claims of a seeded manager', () {
    final c = JwtClaims.fromJson(fixture('jwt_claims_manager'));
    expect(c.hasTenant, isTrue);
    expect(c.appRoles, {AppRole.employee, AppRole.teamLead, AppRole.projectManager});
    expect(c.isManager, isTrue);
    expect(const JwtClaims(roles: ['employee']).isManager, isFalse);
    expect(const JwtClaims(roles: ['employee', 'unknown_role']).appRoles, {AppRole.employee});
  });

  test('claims from an access token; garbage → empty', () {
    String b64(Object o) => base64Url.encode(utf8.encode(jsonEncode(o))).replaceAll('=', '');
    final token = '${b64({'alg': 'HS256'})}.${b64(fixture('jwt_claims_manager'))}.sig';
    expect(JwtClaims.fromAccessToken(token).employeeId, fixture('jwt_claims_manager')['employee_id']);
    expect(JwtClaims.fromAccessToken('nope'), const JwtClaims());
    expect(JwtClaims.fromAccessToken('a.!!!.c').hasTenant, isFalse);
  });

  test('team_today (weekend: counts keyed by status)', () {
    final t = TeamToday.fromJson(fixture('team_today'));
    expect(t.people, hasLength(5));
    expect(t.count(DayStatus.weekend), 5);
    expect(t.count(DayStatus.notYet), 0);
    expect(t.people.every((p) => p.status == DayStatus.weekend), isTrue);
    expect(t.people.first.fullNameAr, isNotEmpty);
    expect(TeamToday.fromJson(jsonDecode(jsonEncode(t.toJson())) as Map<String, dynamic>), t);
    // a weekday shape
    final wd = TeamToday.fromJson({
      'date': '2026-12-03',
      'counts': {'present': 2, 'late': 1, 'not_yet': 1},
      'people': [
        {'employee_id': 'x', 'full_name_ar': 'كريم', 'status': 'late', 'late_minutes': 21, 'status_extra': 1},
        {'employee_id': 'y', 'full_name_ar': 'سارة', 'status': 'something_new'},
      ],
    });
    expect(wd.count(DayStatus.notYet), 1);
    expect(wd.people.first.lateMinutes, 21);
    expect(wd.people.last.status, DayStatus.notYet); // unknown status falls back
  });

  test('attendance_check receipt (BACKEND_API sample) round-trips with snake_case keys', () {
    final r = CheckReceipt.fromJson(jsonDecode(receiptJson) as Map<String, dynamic>);
    expect(r.result, EventResult.accepted);
    expect(r.distanceM, 42);
    expect(r.site!.radiusM, 100);
    expect(r.day!.status, DayStatus.present);
    final json = jsonDecode(jsonEncode(r.toJson())) as Map<String, dynamic>;
    expect(json.keys, containsAll(['event_id', 'server_time', 'work_date', 'distance_m']));
    expect(CheckReceipt.fromJson(json), r);
    expect(CheckReceipt.fromJson({...json, 'result': 'pending_exception'}).result, EventResult.pendingException);
  });

  test('bind_device', () {
    final b = DeviceBinding.fromJson({'status': 'pending_approval', 'device_id': 'd1'});
    expect(b.needsApproval, isTrue);
    expect(DeviceBinding.fromJson({'status': 'active', 'device_id': 'd1'}).needsApproval, isFalse);
  });

  test('notification row', () {
    final n = AppNotification.fromJson({
      'id': 'n1',
      'type': 'leave_decided',
      'title_ar': 'تمت الموافقة على إجازتك',
      'data': {'route': '/leaves'},
      'created_at': '2026-12-03T08:00:00Z',
    });
    expect(n.readAt, isNull);
    expect(n.data['route'], '/leaves');
  });
}
