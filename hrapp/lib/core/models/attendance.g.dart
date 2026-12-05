// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttendanceEvent _$AttendanceEventFromJson(Map<String, dynamic> json) =>
    _AttendanceEvent(
      id: json['id'] as String,
      tenantId: json['tenant_id'] as String,
      employeeId: json['employee_id'] as String,
      kind: json['kind'] as String,
      workDate: DateTime.parse(json['work_date'] as String),
      serverTime: DateTime.parse(json['server_time'] as String),
      clientTime: json['client_time'] == null
          ? null
          : DateTime.parse(json['client_time'] as String),
      capturedOfflineAt: json['captured_offline_at'] == null
          ? null
          : DateTime.parse(json['captured_offline_at'] as String),
      uploadedLate: json['uploaded_late'] as bool? ?? false,
      accuracyM: (json['accuracy_m'] as num?)?.toDouble(),
      distanceM: (json['distance_m'] as num?)?.toDouble(),
      siteId: json['site_id'] as String?,
      method:
          $enumDecodeNullable(
            _$CheckMethodEnumMap,
            json['method'],
            unknownValue: CheckMethod.gps,
          ) ??
          CheckMethod.gps,
      isMock: json['is_mock'] as bool? ?? false,
      result: $enumDecode(
        _$EventResultEnumMap,
        json['result'],
        unknownValue: EventResult.rejected,
      ),
      rejectReason: json['reject_reason'] as String?,
      exceptionReason: json['exception_reason'] as String?,
      decidedBy: json['decided_by'] as String?,
      decidedAt: json['decided_at'] == null
          ? null
          : DateTime.parse(json['decided_at'] as String),
      decisionNote: json['decision_note'] as String?,
    );

Map<String, dynamic> _$AttendanceEventToJson(_AttendanceEvent instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tenant_id': instance.tenantId,
      'employee_id': instance.employeeId,
      'kind': instance.kind,
      'work_date': instance.workDate.toIso8601String(),
      'server_time': instance.serverTime.toIso8601String(),
      'client_time': ?instance.clientTime?.toIso8601String(),
      'captured_offline_at': ?instance.capturedOfflineAt?.toIso8601String(),
      'uploaded_late': instance.uploadedLate,
      'accuracy_m': ?instance.accuracyM,
      'distance_m': ?instance.distanceM,
      'site_id': ?instance.siteId,
      'method': _$CheckMethodEnumMap[instance.method]!,
      'is_mock': instance.isMock,
      'result': _$EventResultEnumMap[instance.result]!,
      'reject_reason': ?instance.rejectReason,
      'exception_reason': ?instance.exceptionReason,
      'decided_by': ?instance.decidedBy,
      'decided_at': ?instance.decidedAt?.toIso8601String(),
      'decision_note': ?instance.decisionNote,
    };

const _$CheckMethodEnumMap = {
  CheckMethod.gps: 'gps',
  CheckMethod.qr: 'qr',
  CheckMethod.wifi: 'wifi',
  CheckMethod.manual: 'manual',
};

const _$EventResultEnumMap = {
  EventResult.accepted: 'accepted',
  EventResult.rejected: 'rejected',
  EventResult.pendingException: 'pending_exception',
};

_AttendanceLocation _$AttendanceLocationFromJson(Map<String, dynamic> json) =>
    _AttendanceLocation(
      id: json['id'] as String,
      employeeId: json['employee_id'] as String,
      kind: json['kind'] as String,
      workDate: DateTime.parse(json['work_date'] as String),
      serverTime: DateTime.parse(json['server_time'] as String),
      siteId: json['site_id'] as String?,
      result: $enumDecode(
        _$EventResultEnumMap,
        json['result'],
        unknownValue: EventResult.rejected,
      ),
      distanceM: (json['distance_m'] as num?)?.toDouble(),
      accuracyM: (json['accuracy_m'] as num?)?.toDouble(),
      lat: (json['lat'] as num).toDouble(),
      lng: (json['lng'] as num).toDouble(),
    );

Map<String, dynamic> _$AttendanceLocationToJson(_AttendanceLocation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employee_id': instance.employeeId,
      'kind': instance.kind,
      'work_date': instance.workDate.toIso8601String(),
      'server_time': instance.serverTime.toIso8601String(),
      'site_id': ?instance.siteId,
      'result': _$EventResultEnumMap[instance.result]!,
      'distance_m': ?instance.distanceM,
      'accuracy_m': ?instance.accuracyM,
      'lat': instance.lat,
      'lng': instance.lng,
    };

_AttendanceDay _$AttendanceDayFromJson(Map<String, dynamic> json) =>
    _AttendanceDay(
      id: json['id'] as String,
      employeeId: json['employee_id'] as String,
      workDate: DateTime.parse(json['work_date'] as String),
      shiftId: json['shift_id'] as String?,
      status: $enumDecode(
        _$DayStatusEnumMap,
        json['status'],
        unknownValue: DayStatus.pending,
      ),
      firstIn: json['first_in'] == null
          ? null
          : DateTime.parse(json['first_in'] as String),
      lastOut: json['last_out'] == null
          ? null
          : DateTime.parse(json['last_out'] as String),
      workedMinutes: (json['worked_minutes'] as num?)?.toInt() ?? 0,
      lateMinutes: (json['late_minutes'] as num?)?.toInt() ?? 0,
      earlyLeaveMinutes: (json['early_leave_minutes'] as num?)?.toInt() ?? 0,
      overtimeMinutes: (json['overtime_minutes'] as num?)?.toInt() ?? 0,
      breakMinutes: (json['break_minutes'] as num?)?.toInt() ?? 0,
      autoClosed: json['auto_closed'] as bool? ?? false,
      needsRegularization: json['needs_regularization'] as bool? ?? false,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$AttendanceDayToJson(_AttendanceDay instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employee_id': instance.employeeId,
      'work_date': instance.workDate.toIso8601String(),
      'shift_id': ?instance.shiftId,
      'status': _$DayStatusEnumMap[instance.status]!,
      'first_in': ?instance.firstIn?.toIso8601String(),
      'last_out': ?instance.lastOut?.toIso8601String(),
      'worked_minutes': instance.workedMinutes,
      'late_minutes': instance.lateMinutes,
      'early_leave_minutes': instance.earlyLeaveMinutes,
      'overtime_minutes': instance.overtimeMinutes,
      'break_minutes': instance.breakMinutes,
      'auto_closed': instance.autoClosed,
      'needs_regularization': instance.needsRegularization,
      'note': ?instance.note,
    };

const _$DayStatusEnumMap = {
  DayStatus.present: 'present',
  DayStatus.late: 'late',
  DayStatus.absent: 'absent',
  DayStatus.leave: 'leave',
  DayStatus.remote: 'remote',
  DayStatus.field: 'field',
  DayStatus.holiday: 'holiday',
  DayStatus.halfDay: 'half_day',
  DayStatus.weekend: 'weekend',
  DayStatus.pending: 'pending',
  DayStatus.notYet: 'not_yet',
};

_Regularization _$RegularizationFromJson(Map<String, dynamic> json) =>
    _Regularization(
      id: json['id'] as String,
      employeeId: json['employee_id'] as String,
      workDate: DateTime.parse(json['work_date'] as String),
      requestedIn: json['requested_in'] == null
          ? null
          : DateTime.parse(json['requested_in'] as String),
      requestedOut: json['requested_out'] == null
          ? null
          : DateTime.parse(json['requested_out'] as String),
      reason: json['reason'] as String,
      status: $enumDecode(
        _$RequestStatusEnumMap,
        json['status'],
        unknownValue: RequestStatus.pendingManager,
      ),
      approverId: json['approver_id'] as String?,
      decidedAt: json['decided_at'] == null
          ? null
          : DateTime.parse(json['decided_at'] as String),
      note: json['note'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$RegularizationToJson(_Regularization instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employee_id': instance.employeeId,
      'work_date': instance.workDate.toIso8601String(),
      'requested_in': ?instance.requestedIn?.toIso8601String(),
      'requested_out': ?instance.requestedOut?.toIso8601String(),
      'reason': instance.reason,
      'status': _$RequestStatusEnumMap[instance.status]!,
      'approver_id': ?instance.approverId,
      'decided_at': ?instance.decidedAt?.toIso8601String(),
      'note': ?instance.note,
      'created_at': ?instance.createdAt?.toIso8601String(),
    };

const _$RequestStatusEnumMap = {
  RequestStatus.pendingManager: 'pending_manager',
  RequestStatus.pendingHr: 'pending_hr',
  RequestStatus.approved: 'approved',
  RequestStatus.rejected: 'rejected',
  RequestStatus.cancelled: 'cancelled',
};

_ReceiptSite _$ReceiptSiteFromJson(Map<String, dynamic> json) => _ReceiptSite(
  id: json['id'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
  radiusM: (json['radius_m'] as num?)?.toInt(),
);

Map<String, dynamic> _$ReceiptSiteToJson(_ReceiptSite instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_ar': instance.nameAr,
      'name_en': ?instance.nameEn,
      'radius_m': ?instance.radiusM,
    };

_ReceiptDay _$ReceiptDayFromJson(Map<String, dynamic> json) => _ReceiptDay(
  status: $enumDecode(
    _$DayStatusEnumMap,
    json['status'],
    unknownValue: DayStatus.pending,
  ),
  firstIn: json['first_in'] == null
      ? null
      : DateTime.parse(json['first_in'] as String),
  lastOut: json['last_out'] == null
      ? null
      : DateTime.parse(json['last_out'] as String),
  lateMinutes: (json['late_minutes'] as num?)?.toInt() ?? 0,
  workedMinutes: (json['worked_minutes'] as num?)?.toInt() ?? 0,
  earlyLeaveMinutes: (json['early_leave_minutes'] as num?)?.toInt() ?? 0,
  overtimeMinutes: (json['overtime_minutes'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ReceiptDayToJson(_ReceiptDay instance) =>
    <String, dynamic>{
      'status': _$DayStatusEnumMap[instance.status]!,
      'first_in': ?instance.firstIn?.toIso8601String(),
      'last_out': ?instance.lastOut?.toIso8601String(),
      'late_minutes': instance.lateMinutes,
      'worked_minutes': instance.workedMinutes,
      'early_leave_minutes': instance.earlyLeaveMinutes,
      'overtime_minutes': instance.overtimeMinutes,
    };

_CheckReceipt _$CheckReceiptFromJson(Map<String, dynamic> json) =>
    _CheckReceipt(
      eventId: json['event_id'] as String,
      kind: json['kind'] as String,
      result: $enumDecode(
        _$EventResultEnumMap,
        json['result'],
        unknownValue: EventResult.rejected,
      ),
      rejectReason: json['reject_reason'] as String?,
      serverTime: DateTime.parse(json['server_time'] as String),
      effectiveTime: DateTime.parse(json['effective_time'] as String),
      workDate: DateTime.parse(json['work_date'] as String),
      uploadedLate: json['uploaded_late'] as bool? ?? false,
      method:
          $enumDecodeNullable(
            _$CheckMethodEnumMap,
            json['method'],
            unknownValue: CheckMethod.gps,
          ) ??
          CheckMethod.gps,
      distanceM: (json['distance_m'] as num?)?.toDouble(),
      accuracyM: (json['accuracy_m'] as num?)?.toDouble(),
      site: json['site'] == null
          ? null
          : ReceiptSite.fromJson(json['site'] as Map<String, dynamic>),
      day: json['day'] == null
          ? null
          : ReceiptDay.fromJson(json['day'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CheckReceiptToJson(_CheckReceipt instance) =>
    <String, dynamic>{
      'event_id': instance.eventId,
      'kind': instance.kind,
      'result': _$EventResultEnumMap[instance.result]!,
      'reject_reason': ?instance.rejectReason,
      'server_time': instance.serverTime.toIso8601String(),
      'effective_time': instance.effectiveTime.toIso8601String(),
      'work_date': instance.workDate.toIso8601String(),
      'uploaded_late': instance.uploadedLate,
      'method': _$CheckMethodEnumMap[instance.method]!,
      'distance_m': ?instance.distanceM,
      'accuracy_m': ?instance.accuracyM,
      'site': ?instance.site?.toJson(),
      'day': ?instance.day?.toJson(),
    };
