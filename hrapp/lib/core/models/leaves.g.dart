// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leaves.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LeaveType _$LeaveTypeFromJson(Map<String, dynamic> json) => _LeaveType(
  id: json['id'] as String,
  tenantId: json['tenant_id'] as String,
  code: json['code'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
  paid: json['paid'] as bool? ?? true,
  tracksBalance: json['tracks_balance'] as bool? ?? true,
  requiresAttachment: json['requires_attachment'] as bool? ?? false,
  requiresHrApproval: json['requires_hr_approval'] as bool? ?? false,
  countsWeekends: json['counts_weekends'] as bool? ?? false,
  allowsHalfDay: json['allows_half_day'] as bool? ?? true,
  accrual:
      json['accrual'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  carryOverMax: (json['carry_over_max'] as num?)?.toDouble(),
  expiresAfterMonths: (json['expires_after_months'] as num?)?.toInt(),
  maxDaysPerRequest: (json['max_days_per_request'] as num?)?.toDouble(),
  colorRole: json['color_role'] as String? ?? 'leave',
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
  active: json['active'] as bool? ?? true,
);

Map<String, dynamic> _$LeaveTypeToJson(_LeaveType instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tenant_id': instance.tenantId,
      'code': instance.code,
      'name_ar': instance.nameAr,
      'name_en': ?instance.nameEn,
      'paid': instance.paid,
      'tracks_balance': instance.tracksBalance,
      'requires_attachment': instance.requiresAttachment,
      'requires_hr_approval': instance.requiresHrApproval,
      'counts_weekends': instance.countsWeekends,
      'allows_half_day': instance.allowsHalfDay,
      'accrual': instance.accrual,
      'carry_over_max': ?instance.carryOverMax,
      'expires_after_months': ?instance.expiresAfterMonths,
      'max_days_per_request': ?instance.maxDaysPerRequest,
      'color_role': instance.colorRole,
      'sort_order': instance.sortOrder,
      'active': instance.active,
    };

_LeaveBalance _$LeaveBalanceFromJson(Map<String, dynamic> json) =>
    _LeaveBalance(
      id: json['id'] as String,
      employeeId: json['employee_id'] as String,
      leaveTypeId: json['leave_type_id'] as String,
      year: (json['year'] as num).toInt(),
      entitled: (json['entitled'] as num?)?.toDouble() ?? 0,
      carried: (json['carried'] as num?)?.toDouble() ?? 0,
      adjusted: (json['adjusted'] as num?)?.toDouble() ?? 0,
      used: (json['used'] as num?)?.toDouble() ?? 0,
      pending: (json['pending'] as num?)?.toDouble() ?? 0,
      available: (json['available'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$LeaveBalanceToJson(_LeaveBalance instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employee_id': instance.employeeId,
      'leave_type_id': instance.leaveTypeId,
      'year': instance.year,
      'entitled': instance.entitled,
      'carried': instance.carried,
      'adjusted': instance.adjusted,
      'used': instance.used,
      'pending': instance.pending,
      'available': instance.available,
    };

_LeaveRequest _$LeaveRequestFromJson(Map<String, dynamic> json) =>
    _LeaveRequest(
      id: json['id'] as String,
      tenantId: json['tenant_id'] as String,
      employeeId: json['employee_id'] as String,
      leaveTypeId: json['leave_type_id'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      halfDay: json['half_day'] as bool? ?? false,
      halfDayPart: json['half_day_part'] as String?,
      workingDays: (json['working_days'] as num).toDouble(),
      reason: json['reason'] as String?,
      attachmentPath: json['attachment_path'] as String?,
      status: $enumDecode(
        _$RequestStatusEnumMap,
        json['status'],
        unknownValue: RequestStatus.pendingManager,
      ),
      managerId: json['manager_id'] as String?,
      managerDecidedAt: json['manager_decided_at'] == null
          ? null
          : DateTime.parse(json['manager_decided_at'] as String),
      hrId: json['hr_id'] as String?,
      hrDecidedAt: json['hr_decided_at'] == null
          ? null
          : DateTime.parse(json['hr_decided_at'] as String),
      decisionNote: json['decision_note'] as String?,
      cancelledAt: json['cancelled_at'] == null
          ? null
          : DateTime.parse(json['cancelled_at'] as String),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$LeaveRequestToJson(_LeaveRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tenant_id': instance.tenantId,
      'employee_id': instance.employeeId,
      'leave_type_id': instance.leaveTypeId,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
      'half_day': instance.halfDay,
      'half_day_part': ?instance.halfDayPart,
      'working_days': instance.workingDays,
      'reason': ?instance.reason,
      'attachment_path': ?instance.attachmentPath,
      'status': _$RequestStatusEnumMap[instance.status]!,
      'manager_id': ?instance.managerId,
      'manager_decided_at': ?instance.managerDecidedAt?.toIso8601String(),
      'hr_id': ?instance.hrId,
      'hr_decided_at': ?instance.hrDecidedAt?.toIso8601String(),
      'decision_note': ?instance.decisionNote,
      'cancelled_at': ?instance.cancelledAt?.toIso8601String(),
      'created_at': ?instance.createdAt?.toIso8601String(),
    };

const _$RequestStatusEnumMap = {
  RequestStatus.pendingManager: 'pending_manager',
  RequestStatus.pendingHr: 'pending_hr',
  RequestStatus.approved: 'approved',
  RequestStatus.rejected: 'rejected',
  RequestStatus.cancelled: 'cancelled',
};

_Holiday _$HolidayFromJson(Map<String, dynamic> json) => _Holiday(
  id: json['id'] as String,
  date: DateTime.parse(json['date'] as String),
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
);

Map<String, dynamic> _$HolidayToJson(_Holiday instance) => <String, dynamic>{
  'id': instance.id,
  'date': instance.date.toIso8601String(),
  'name_ar': instance.nameAr,
  'name_en': ?instance.nameEn,
};

_LeaveCalendarEntry _$LeaveCalendarEntryFromJson(Map<String, dynamic> json) =>
    _LeaveCalendarEntry(
      id: json['id'] as String,
      employeeId: json['employee_id'] as String,
      leaveTypeId: json['leave_type_id'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      halfDay: json['half_day'] as bool? ?? false,
      status: $enumDecode(
        _$RequestStatusEnumMap,
        json['status'],
        unknownValue: RequestStatus.pendingManager,
      ),
      departmentId: json['department_id'] as String?,
      managerId: json['manager_id'] as String?,
    );

Map<String, dynamic> _$LeaveCalendarEntryToJson(_LeaveCalendarEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'employee_id': instance.employeeId,
      'leave_type_id': instance.leaveTypeId,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
      'half_day': instance.halfDay,
      'status': _$RequestStatusEnumMap[instance.status]!,
      'department_id': ?instance.departmentId,
      'manager_id': ?instance.managerId,
    };

_LeaveConflict _$LeaveConflictFromJson(Map<String, dynamic> json) =>
    _LeaveConflict(
      employeeId: json['employee_id'] as String,
      fullNameAr: json['full_name_ar'] as String,
      fullNameEn: json['full_name_en'] as String?,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      status: $enumDecode(
        _$RequestStatusEnumMap,
        json['status'],
        unknownValue: RequestStatus.pendingManager,
      ),
    );

Map<String, dynamic> _$LeaveConflictToJson(_LeaveConflict instance) =>
    <String, dynamic>{
      'employee_id': instance.employeeId,
      'full_name_ar': instance.fullNameAr,
      'full_name_en': ?instance.fullNameEn,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
      'status': _$RequestStatusEnumMap[instance.status]!,
    };

_LeaveTeam _$LeaveTeamFromJson(Map<String, dynamic> json) => _LeaveTeam(
  departmentId: json['department_id'] as String,
  size: (json['size'] as num).toInt(),
  minPresent: (json['min_present'] as num?)?.toInt(),
  minPresence: (json['min_presence'] as num?)?.toInt(),
  ok: json['ok'] as bool? ?? true,
);

Map<String, dynamic> _$LeaveTeamToJson(_LeaveTeam instance) =>
    <String, dynamic>{
      'department_id': instance.departmentId,
      'size': instance.size,
      'min_present': ?instance.minPresent,
      'min_presence': ?instance.minPresence,
      'ok': instance.ok,
    };

_ApprovalStep _$ApprovalStepFromJson(Map<String, dynamic> json) =>
    _ApprovalStep(
      step: json['step'] as String,
      employeeId: json['employee_id'] as String?,
      fullNameAr: json['full_name_ar'] as String?,
      fullNameEn: json['full_name_en'] as String?,
    );

Map<String, dynamic> _$ApprovalStepToJson(_ApprovalStep instance) =>
    <String, dynamic>{
      'step': instance.step,
      'employee_id': ?instance.employeeId,
      'full_name_ar': ?instance.fullNameAr,
      'full_name_en': ?instance.fullNameEn,
    };

_LeavePreview _$LeavePreviewFromJson(Map<String, dynamic> json) =>
    _LeavePreview(
      leaveTypeId: json['leave_type_id'] as String,
      startDate: DateTime.parse(json['start_date'] as String),
      endDate: DateTime.parse(json['end_date'] as String),
      halfDay: json['half_day'] as bool? ?? false,
      workingDays: (json['working_days'] as num).toDouble(),
      tracksBalance: json['tracks_balance'] as bool? ?? true,
      balanceBefore: (json['balance_before'] as num?)?.toDouble(),
      balanceAfter: (json['balance_after'] as num?)?.toDouble(),
      requiresAttachment: json['requires_attachment'] as bool? ?? false,
      conflicts:
          (json['conflicts'] as List<dynamic>?)
              ?.map((e) => LeaveConflict.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <LeaveConflict>[],
      team: json['team'] == null
          ? null
          : LeaveTeam.fromJson(json['team'] as Map<String, dynamic>),
      approvalPath:
          (json['approval_path'] as List<dynamic>?)
              ?.map((e) => ApprovalStep.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ApprovalStep>[],
      errors:
          (json['errors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      canSubmit: json['can_submit'] as bool? ?? false,
    );

Map<String, dynamic> _$LeavePreviewToJson(_LeavePreview instance) =>
    <String, dynamic>{
      'leave_type_id': instance.leaveTypeId,
      'start_date': instance.startDate.toIso8601String(),
      'end_date': instance.endDate.toIso8601String(),
      'half_day': instance.halfDay,
      'working_days': instance.workingDays,
      'tracks_balance': instance.tracksBalance,
      'balance_before': ?instance.balanceBefore,
      'balance_after': ?instance.balanceAfter,
      'requires_attachment': instance.requiresAttachment,
      'conflicts': instance.conflicts.map((e) => e.toJson()).toList(),
      'team': ?instance.team?.toJson(),
      'approval_path': instance.approvalPath.map((e) => e.toJson()).toList(),
      'errors': instance.errors,
      'can_submit': instance.canSubmit,
    };

_BulkDecision _$BulkDecisionFromJson(
  Map<String, dynamic> json,
) => _BulkDecision(
  decided:
      (json['decided'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  skipped:
      (json['skipped'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$BulkDecisionToJson(_BulkDecision instance) =>
    <String, dynamic>{'decided': instance.decided, 'skipped': instance.skipped};
