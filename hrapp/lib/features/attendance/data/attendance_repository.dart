import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/device/device_identity.dart';
import '../../../core/failures/failure.dart';
import '../../../core/location/location_service.dart';
import '../../../core/models/models.dart';
import '../../auth/presentation/session_provider.dart';
import '../domain/check_error.dart';
import '../domain/today.dart';

/// Random UUID v4 — one per button press, reused for every retry of that press
/// (the server returns the same receipt for a repeated key and doesn't count it against the rate limit).
String newIdempotencyKey([Random? random]) {
  final r = random ?? Random.secure();
  final b = List<int>.generate(16, (_) => r.nextInt(256));
  b[6] = (b[6] & 0x0f) | 0x40;
  b[8] = (b[8] & 0x3f) | 0x80;
  final h = b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
  return '${h.substring(0, 8)}-${h.substring(8, 12)}-${h.substring(12, 16)}-${h.substring(16, 20)}-${h.substring(20)}';
}

/// One press of Check in / Check out.
class CheckRequest {
  CheckRequest({
    required this.kind,
    required this.fix,
    String? idempotencyKey,
    this.exceptionReason,
    this.siteId,
    this.capturedOfflineAt,
  }) : idempotencyKey = idempotencyKey ?? newIdempotencyKey();

  /// `in` | `out`.
  final String kind;
  final LocationFix fix;
  final String idempotencyKey;

  /// Out-of-zone request (policy `exception`) — becomes `pending_exception`.
  final String? exceptionReason;

  /// Field employee picked a site.
  final String? siteId;

  /// Set by the offline queue (M-21) when the press happened without a connection.
  final DateTime? capturedOfflineAt;

  CheckRequest copyWith({String? exceptionReason, String? siteId}) => CheckRequest(
    kind: kind,
    fix: fix,
    idempotencyKey: idempotencyKey,
    exceptionReason: exceptionReason ?? this.exceptionReason,
    siteId: siteId ?? this.siteId,
    capturedOfflineAt: capturedOfflineAt,
  );

  /// `attendance_check` parameters (BACKEND_API §5), channel `mobile`.
  Map<String, dynamic> toParams(DeviceIdentity device) => {
    'p_kind': kind,
    'p_lat': fix.lat,
    'p_lng': fix.lng,
    'p_accuracy': fix.accuracyM,
    'p_is_mock': fix.isMocked,
    'p_device_hash': device.hash,
    'p_idempotency_key': idempotencyKey,
    'p_method': 'gps',
    'p_channel': 'mobile',
    'p_client_time': fix.capturedAt.toUtc().toIso8601String(),
    'p_platform': device.platform,
    'p_device_model': ?device.model,
    'p_os_version': ?device.osVersion,
    'p_exception_reason': ?exceptionReason,
    'p_site_id': ?siteId,
    'p_captured_offline_at': ?capturedOfflineAt?.toUtc().toIso8601String(),
  };
}

extension CheckReceiptX on CheckReceipt {
  /// The reject reason as a [CheckError]; `null` when accepted or pending an exception decision.
  CheckError? get error => result == EventResult.rejected ? CheckError.fromCode(rejectReason) : null;
}

abstract interface class AttendanceRepository {
  /// Calls `attendance_check`. A rejected press is still `Ok` (the receipt carries distance/site for the UI);
  /// read [CheckReceiptX.error]. `Err` = the call itself failed (network, rate limit, not an employee).
  Future<Result<CheckReceipt>> check(CheckRequest request);

  /// Shift, today's mode + sites, today's events.
  Future<Result<TodayContext>> today();

  /// Server clock minus phone clock (round-trip midpoint).
  Future<Result<Duration>> serverOffset();
}

class SupabaseAttendanceRepository implements AttendanceRepository {
  SupabaseAttendanceRepository(this._client, this._claims, this._devices);

  final SupabaseClient _client;
  final JwtClaims _claims;
  final DeviceIdentityService _devices;

  static const _siteCols = 'id, name_ar, name_en, lat, lng, radius_m, accuracy_limit_m, out_of_zone_policy, active';

  @override
  Future<Result<CheckReceipt>> check(CheckRequest request) => Result.guard(() async {
    final device = await _devices.identity();
    final json = await _client.rpc<Map<String, dynamic>>('attendance_check', params: request.toParams(device));
    return CheckReceipt.fromJson(json);
  });

  @override
  Future<Result<Duration>> serverOffset() => Result.guard(() async {
    final sent = DateTime.now();
    final raw = await _client.rpc<String>('server_time');
    final got = DateTime.now();
    final mid = sent.add(got.difference(sent) ~/ 2);
    return DateTime.parse(raw).difference(mid);
  });

  @override
  Future<Result<TodayContext>> today() => Result.guard(() async {
    final empId = _claims.employeeId!;
    final Future<Map<String, dynamic>> tenantF = _client
        .from('tenants')
        .select('timezone, settings')
        .eq('id', _claims.tenantId!)
        .single();
    final Future<Map<String, dynamic>> empF = _client
        .from('employees')
        .select(
          'full_name_ar, full_name_en, work_type, hybrid_schedule, branch_id, '
          'shift:shifts(name_ar, name_en, start_time, end_time, required_minutes, flexible)',
        )
        .eq('id', empId)
        .single();
    // Future.wait (not a record .wait) so the first error surfaces unchanged → network vs server failure.
    final first = await Future.wait<Object?>([tenantF, empF, serverOffset()]);
    final tenant = first[0]! as Map<String, dynamic>;
    final emp = first[1]! as Map<String, dynamic>;
    final offsetR = first[2]! as Result<Duration>;
    final offset = offsetR.valueOrNull ?? Duration.zero;
    final tzName = tenant['timezone'] as String?;
    final date = tenantDate(DateTime.now().add(offset), tzName);
    final mode = dayMode(emp['work_type'] as String?, emp['hybrid_schedule'] as Map<String, dynamic>?, date);

    final sitesF = _sites(mode, empId, emp['branch_id'] as String?);
    final Future<Map<String, dynamic>?> dayF = _client
        .from('attendance_days')
        .select('worked_minutes')
        .eq('employee_id', empId)
        .eq('work_date', _iso(date))
        .maybeSingle();
    final Future<List<Map<String, dynamic>>> eventsF = _client
        .from('attendance_events')
        .select('kind, result, server_time')
        .eq('employee_id', empId)
        .eq('work_date', _iso(date))
        .order('server_time');
    final second = await Future.wait<Object?>([sitesF, eventsF, dayF]);
    final sites = second[0]! as List<WorkSite>;
    final events = second[1]! as List<Map<String, dynamic>>;
    final day = second[2] as Map<String, dynamic>?;
    final shift = emp['shift'] as Map<String, dynamic>?;
    return TodayContext(
      workDate: date,
      mode: mode,
      sites: sites,
      events: events.map(TodayEvent.fromRow).toList(),
      defaults: GeofenceDefaults.fromSettings(tenant['settings'] as Map<String, dynamic>?),
      shift: shift == null ? null : ShiftInfo.fromRow(shift),
      timeZone: tzName,
      nameAr: emp['full_name_ar'] as String?,
      nameEn: emp['full_name_en'] as String?,
      serverOffset: offset,
      workedMinutes: (day?['worked_minutes'] as num?)?.toInt() ?? 0,
    );
  });

  Future<List<WorkSite>> _sites(DayMode mode, String empId, String? branchId) async {
    List<Map<String, dynamic>> rows;
    switch (mode) {
      case DayMode.remote:
        return const [];
      case DayMode.field:
        final ids = (await _client.from('employee_sites').select('site_id').eq('employee_id', empId))
            .map((r) => r['site_id'] as String)
            .toList();
        if (ids.isEmpty) return const [];
        rows = await _client.from('site_list').select(_siteCols).inFilter('id', ids);
      case DayMode.office:
        if (branchId == null) return const [];
        rows = await _client.from('site_list').select(_siteCols).eq('branch_id', branchId);
    }
    return rows.where((r) => r['active'] != false).map(WorkSite.fromRow).toList();
  }

  static String _iso(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

/// `null` until signed in with an employee record.
final attendanceRepositoryProvider = Provider<AttendanceRepository?>((ref) {
  final claims = ref.watch(sessionProvider)?.claims;
  if (claims == null || !claims.hasTenant) return null;
  return SupabaseAttendanceRepository(Supabase.instance.client, claims, ref.watch(deviceIdentityProvider));
});
