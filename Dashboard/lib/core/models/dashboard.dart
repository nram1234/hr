import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'dashboard.freezed.dart';
part 'dashboard.g.dart';

@freezed
abstract class PendingApprovals with _$PendingApprovals {
  const factory PendingApprovals({
    @Default(0) int leaves,
    int? leavesWaitingHr,
    @Default(0) int regularizations,
    @Default(0) int exceptions,
    @Default(0) int timesheets,
    int? devices,
  }) = _PendingApprovals;
  factory PendingApprovals.fromJson(Map<String, dynamic> json) => _$PendingApprovalsFromJson(json);
}

@freezed
abstract class TodayCounts with _$TodayCounts {
  const factory TodayCounts({
    @Default(0) int present,
    @Default(0) int late,
    @Default(0) int remote,
    @Default(0) int field,
    @Default(0) int leave,
    @Default(0) int absent,
    @Default(0) int notYet,
    @Default(0) int holiday,
    @Default(0) int weekend,
  }) = _TodayCounts;
  factory TodayCounts.fromJson(Map<String, dynamic> json) => _$TodayCountsFromJson(json);
}

@freezed
abstract class BranchCount with _$BranchCount {
  const factory BranchCount({
    required String branchId,
    required String nameAr,
    String? nameEn,
    @Default(0) int onSite,
    @Default(0) int total,
  }) = _BranchCount;
  factory BranchCount.fromJson(Map<String, dynamic> json) => _$BranchCountFromJson(json);
}

@freezed
abstract class OverviewAlert with _$OverviewAlert {
  const factory OverviewAlert({
    @JsonKey(unknownEnumValue: AlertType.deviceChange) required AlertType type,
    required String employeeId,
    required String fullNameAr,
    String? fullNameEn,
    DateTime? at,
    int? count,
  }) = _OverviewAlert;
  factory OverviewAlert.fromJson(Map<String, dynamic> json) => _$OverviewAlertFromJson(json);
}

/// `tenant_today` result.
@freezed
abstract class TenantToday with _$TenantToday {
  const factory TenantToday({
    required DateTime date,
    @Default(0) int total,
    @Default(TodayCounts()) TodayCounts counts,
    @Default(0) int avgLateMinutes,
    @Default(0) int remoteWithPlan,
    @Default(0) int fieldVisitsOpen,
    @Default(0) int leaveSick,
    @Default(<BranchCount>[]) List<BranchCount> byBranch,
    @Default(<OverviewAlert>[]) List<OverviewAlert> alerts,
    @Default(PendingApprovals()) PendingApprovals pending,
  }) = _TenantToday;
  factory TenantToday.fromJson(Map<String, dynamic> json) => _$TenantTodayFromJson(json);
}

@freezed
abstract class TrendPoint with _$TrendPoint {
  const factory TrendPoint({required DateTime date, @Default(0) int onTime, @Default(0) int late}) = _TrendPoint;
  factory TrendPoint.fromJson(Map<String, dynamic> json) => _$TrendPointFromJson(json);
}

@freezed
abstract class ImportError with _$ImportError {
  const factory ImportError({required int row, required String field, required String code, String? value}) = _ImportError;
  factory ImportError.fromJson(Map<String, dynamic> json) => _$ImportErrorFromJson(json);
}

/// `import_employees` dry-run result.
@freezed
abstract class ImportCheck with _$ImportCheck {
  const factory ImportCheck({
    @Default(false) bool ok,
    @Default(0) int total,
    @Default(0) int valid,
    @Default(<ImportError>[]) List<ImportError> errors,
  }) = _ImportCheck;
  factory ImportCheck.fromJson(Map<String, dynamic> json) => _$ImportCheckFromJson(json);
}

@freezed
abstract class AuditEntry with _$AuditEntry {
  const factory AuditEntry({
    required int id,
    String? tenantId,
    String? actorUserId,
    required String action,
    required String entity,
    String? entityId,
    Map<String, dynamic>? before,
    Map<String, dynamic>? after,
    @Default(<String, dynamic>{}) Map<String, dynamic> context,
    required DateTime at,
  }) = _AuditEntry;
  factory AuditEntry.fromJson(Map<String, dynamic> json) => _$AuditEntryFromJson(json);
}

@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required String type,
    required String titleAr,
    String? titleEn,
    String? bodyAr,
    String? bodyEn,
    @Default(<String, dynamic>{}) Map<String, dynamic> data,
    DateTime? readAt,
    required DateTime createdAt,
  }) = _AppNotification;
  factory AppNotification.fromJson(Map<String, dynamic> json) => _$AppNotificationFromJson(json);
}
