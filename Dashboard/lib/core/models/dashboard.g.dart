// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PendingApprovals _$PendingApprovalsFromJson(Map<String, dynamic> json) =>
    _PendingApprovals(
      leaves: (json['leaves'] as num?)?.toInt() ?? 0,
      leavesWaitingHr: (json['leaves_waiting_hr'] as num?)?.toInt(),
      regularizations: (json['regularizations'] as num?)?.toInt() ?? 0,
      exceptions: (json['exceptions'] as num?)?.toInt() ?? 0,
      timesheets: (json['timesheets'] as num?)?.toInt() ?? 0,
      devices: (json['devices'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PendingApprovalsToJson(_PendingApprovals instance) =>
    <String, dynamic>{
      'leaves': instance.leaves,
      'leaves_waiting_hr': ?instance.leavesWaitingHr,
      'regularizations': instance.regularizations,
      'exceptions': instance.exceptions,
      'timesheets': instance.timesheets,
      'devices': ?instance.devices,
    };

_TodayCounts _$TodayCountsFromJson(Map<String, dynamic> json) => _TodayCounts(
  present: (json['present'] as num?)?.toInt() ?? 0,
  late: (json['late'] as num?)?.toInt() ?? 0,
  remote: (json['remote'] as num?)?.toInt() ?? 0,
  field: (json['field'] as num?)?.toInt() ?? 0,
  leave: (json['leave'] as num?)?.toInt() ?? 0,
  absent: (json['absent'] as num?)?.toInt() ?? 0,
  notYet: (json['not_yet'] as num?)?.toInt() ?? 0,
  holiday: (json['holiday'] as num?)?.toInt() ?? 0,
  weekend: (json['weekend'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$TodayCountsToJson(_TodayCounts instance) =>
    <String, dynamic>{
      'present': instance.present,
      'late': instance.late,
      'remote': instance.remote,
      'field': instance.field,
      'leave': instance.leave,
      'absent': instance.absent,
      'not_yet': instance.notYet,
      'holiday': instance.holiday,
      'weekend': instance.weekend,
    };

_BranchCount _$BranchCountFromJson(Map<String, dynamic> json) => _BranchCount(
  branchId: json['branch_id'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
  onSite: (json['on_site'] as num?)?.toInt() ?? 0,
  total: (json['total'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$BranchCountToJson(_BranchCount instance) =>
    <String, dynamic>{
      'branch_id': instance.branchId,
      'name_ar': instance.nameAr,
      'name_en': ?instance.nameEn,
      'on_site': instance.onSite,
      'total': instance.total,
    };

_OverviewAlert _$OverviewAlertFromJson(Map<String, dynamic> json) =>
    _OverviewAlert(
      type: $enumDecode(
        _$AlertTypeEnumMap,
        json['type'],
        unknownValue: AlertType.deviceChange,
      ),
      employeeId: json['employee_id'] as String,
      fullNameAr: json['full_name_ar'] as String,
      fullNameEn: json['full_name_en'] as String?,
      at: json['at'] == null ? null : DateTime.parse(json['at'] as String),
      count: (json['count'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OverviewAlertToJson(_OverviewAlert instance) =>
    <String, dynamic>{
      'type': _$AlertTypeEnumMap[instance.type]!,
      'employee_id': instance.employeeId,
      'full_name_ar': instance.fullNameAr,
      'full_name_en': ?instance.fullNameEn,
      'at': ?instance.at?.toIso8601String(),
      'count': ?instance.count,
    };

const _$AlertTypeEnumMap = {
  AlertType.mockLocation: 'mock_location',
  AlertType.repeatedAbsence: 'repeated_absence',
  AlertType.deviceChange: 'device_change',
};

_TenantToday _$TenantTodayFromJson(Map<String, dynamic> json) => _TenantToday(
  date: DateTime.parse(json['date'] as String),
  total: (json['total'] as num?)?.toInt() ?? 0,
  counts: json['counts'] == null
      ? const TodayCounts()
      : TodayCounts.fromJson(json['counts'] as Map<String, dynamic>),
  avgLateMinutes: (json['avg_late_minutes'] as num?)?.toInt() ?? 0,
  remoteWithPlan: (json['remote_with_plan'] as num?)?.toInt() ?? 0,
  fieldVisitsOpen: (json['field_visits_open'] as num?)?.toInt() ?? 0,
  leaveSick: (json['leave_sick'] as num?)?.toInt() ?? 0,
  byBranch:
      (json['by_branch'] as List<dynamic>?)
          ?.map((e) => BranchCount.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <BranchCount>[],
  alerts:
      (json['alerts'] as List<dynamic>?)
          ?.map((e) => OverviewAlert.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OverviewAlert>[],
  pending: json['pending'] == null
      ? const PendingApprovals()
      : PendingApprovals.fromJson(json['pending'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TenantTodayToJson(_TenantToday instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'total': instance.total,
      'counts': instance.counts.toJson(),
      'avg_late_minutes': instance.avgLateMinutes,
      'remote_with_plan': instance.remoteWithPlan,
      'field_visits_open': instance.fieldVisitsOpen,
      'leave_sick': instance.leaveSick,
      'by_branch': instance.byBranch.map((e) => e.toJson()).toList(),
      'alerts': instance.alerts.map((e) => e.toJson()).toList(),
      'pending': instance.pending.toJson(),
    };

_TrendPoint _$TrendPointFromJson(Map<String, dynamic> json) => _TrendPoint(
  date: DateTime.parse(json['date'] as String),
  onTime: (json['on_time'] as num?)?.toInt() ?? 0,
  late: (json['late'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$TrendPointToJson(_TrendPoint instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'on_time': instance.onTime,
      'late': instance.late,
    };

_ImportError _$ImportErrorFromJson(Map<String, dynamic> json) => _ImportError(
  row: (json['row'] as num).toInt(),
  field: json['field'] as String,
  code: json['code'] as String,
  value: json['value'] as String?,
);

Map<String, dynamic> _$ImportErrorToJson(_ImportError instance) =>
    <String, dynamic>{
      'row': instance.row,
      'field': instance.field,
      'code': instance.code,
      'value': ?instance.value,
    };

_ImportCheck _$ImportCheckFromJson(Map<String, dynamic> json) => _ImportCheck(
  ok: json['ok'] as bool? ?? false,
  total: (json['total'] as num?)?.toInt() ?? 0,
  valid: (json['valid'] as num?)?.toInt() ?? 0,
  errors:
      (json['errors'] as List<dynamic>?)
          ?.map((e) => ImportError.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ImportError>[],
);

Map<String, dynamic> _$ImportCheckToJson(_ImportCheck instance) =>
    <String, dynamic>{
      'ok': instance.ok,
      'total': instance.total,
      'valid': instance.valid,
      'errors': instance.errors.map((e) => e.toJson()).toList(),
    };

_AuditEntry _$AuditEntryFromJson(Map<String, dynamic> json) => _AuditEntry(
  id: (json['id'] as num).toInt(),
  tenantId: json['tenant_id'] as String?,
  actorUserId: json['actor_user_id'] as String?,
  action: json['action'] as String,
  entity: json['entity'] as String,
  entityId: json['entity_id'] as String?,
  before: json['before'] as Map<String, dynamic>?,
  after: json['after'] as Map<String, dynamic>?,
  context:
      json['context'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  at: DateTime.parse(json['at'] as String),
);

Map<String, dynamic> _$AuditEntryToJson(_AuditEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tenant_id': ?instance.tenantId,
      'actor_user_id': ?instance.actorUserId,
      'action': instance.action,
      'entity': instance.entity,
      'entity_id': ?instance.entityId,
      'before': ?instance.before,
      'after': ?instance.after,
      'context': instance.context,
      'at': instance.at.toIso8601String(),
    };

_AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) =>
    _AppNotification(
      id: json['id'] as String,
      type: json['type'] as String,
      titleAr: json['title_ar'] as String,
      titleEn: json['title_en'] as String?,
      bodyAr: json['body_ar'] as String?,
      bodyEn: json['body_en'] as String?,
      data: json['data'] as Map<String, dynamic>? ?? const <String, dynamic>{},
      readAt: json['read_at'] == null
          ? null
          : DateTime.parse(json['read_at'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$AppNotificationToJson(_AppNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title_ar': instance.titleAr,
      'title_en': ?instance.titleEn,
      'body_ar': ?instance.bodyAr,
      'body_en': ?instance.bodyEn,
      'data': instance.data,
      'read_at': ?instance.readAt?.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
    };
