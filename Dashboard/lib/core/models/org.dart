import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'org.freezed.dart';
part 'org.g.dart';

/// `tenant_by_code` result (login branding).
@freezed
abstract class TenantBranding with _$TenantBranding {
  const factory TenantBranding({
    required String id,
    required String code,
    required String name,
    String? nameEn,
    String? logoPath,
    String? brandColor,
    @Default('ar') String defaultLocale,
  }) = _TenantBranding;
  factory TenantBranding.fromJson(Map<String, dynamic> json) => _$TenantBrandingFromJson(json);
}

@freezed
abstract class Tenant with _$Tenant {
  const factory Tenant({
    required String id,
    required String name,
    String? nameEn,
    required String code,
    @Default('EG') String country,
    @Default('Africa/Cairo') String timezone,
    @Default('ar') String defaultLocale,
    @Default(<int>[5, 6]) List<int> weekendDays,
    String? logoPath,
    String? brandColor,
    @JsonKey(unknownEnumValue: TenantStatus.active) @Default(TenantStatus.active) TenantStatus status,
    String? planId,
    DateTime? trialEndsAt,
    @Default(<String, dynamic>{}) Map<String, dynamic> settings,
  }) = _Tenant;
  factory Tenant.fromJson(Map<String, dynamic> json) => _$TenantFromJson(json);
}

@freezed
abstract class Branch with _$Branch {
  const factory Branch({
    required String id,
    required String tenantId,
    required String nameAr,
    String? nameEn,
    String? address,
    @Default(true) bool active,
  }) = _Branch;
  factory Branch.fromJson(Map<String, dynamic> json) => _$BranchFromJson(json);
}

@freezed
abstract class Department with _$Department {
  const factory Department({
    required String id,
    required String tenantId,
    required String nameAr,
    String? nameEn,
    int? minPresence,
    @Default(true) bool active,
  }) = _Department;
  factory Department.fromJson(Map<String, dynamic> json) => _$DepartmentFromJson(json);
}

@freezed
abstract class Shift with _$Shift {
  const factory Shift({
    required String id,
    required String tenantId,
    required String nameAr,
    String? nameEn,
    @Default(false) bool flexible,
    String? startTime, // "09:00:00"
    String? endTime,
    bool? crossesMidnight,
    int? requiredMinutes,
    int? graceMinutes,
    @Default(0) int breakMinutes,
    @Default(<int>[0, 1, 2, 3, 4]) List<int> workDays,
    @Default(true) bool active,
  }) = _Shift;
  factory Shift.fromJson(Map<String, dynamic> json) => _$ShiftFromJson(json);
}

/// `sites` with computed `lat`, `lng` (select=…,lat,lng).
@freezed
abstract class Site with _$Site {
  const factory Site({
    required String id,
    required String tenantId,
    String? branchId,
    required String nameAr,
    String? nameEn,
    @JsonKey(unknownEnumValue: SiteKind.other) @Default(SiteKind.branch) SiteKind kind,
    required double lat,
    required double lng,
    @Default(100) int radiusM,
    String? address,
    String? clientName,
    String? projectId,
    @Default(<CheckMethod>[CheckMethod.gps]) List<CheckMethod> allowedMethods,
    OutOfZonePolicy? outOfZonePolicy,
    int? accuracyLimitM,
    @Default(<String>[]) List<String> wifiBssids,
    @Default(true) bool active,
  }) = _Site;
  factory Site.fromJson(Map<String, dynamic> json) => _$SiteFromJson(json);
}

@freezed
abstract class Employee with _$Employee {
  const factory Employee({
    required String id,
    required String tenantId,
    String? userId,
    String? employeeNo,
    required String fullNameAr,
    String? fullNameEn,
    String? email,
    String? phone,
    String? jobTitle,
    String? departmentId,
    String? branchId,
    String? managerId,
    @JsonKey(unknownEnumValue: WorkType.office) @Default(WorkType.office) WorkType workType,
    Map<String, String>? hybridSchedule,
    String? shiftId,
    DateTime? hiredAt,
    @JsonKey(unknownEnumValue: EmployeeStatus.active) @Default(EmployeeStatus.active) EmployeeStatus status,
    String? avatarPath,
  }) = _Employee;
  factory Employee.fromJson(Map<String, dynamic> json) => _$EmployeeFromJson(json);
}

/// `employee_directory` view (no contact data).
@freezed
abstract class DirectoryEntry with _$DirectoryEntry {
  const factory DirectoryEntry({
    required String id,
    required String tenantId,
    required String fullNameAr,
    String? fullNameEn,
    String? jobTitle,
    String? departmentId,
    String? branchId,
    String? managerId,
    @JsonKey(unknownEnumValue: WorkType.office) @Default(WorkType.office) WorkType workType,
    String? avatarPath,
    @JsonKey(unknownEnumValue: EmployeeStatus.active) @Default(EmployeeStatus.active) EmployeeStatus status,
  }) = _DirectoryEntry;
  factory DirectoryEntry.fromJson(Map<String, dynamic> json) => _$DirectoryEntryFromJson(json);
}

@freezed
abstract class Device with _$Device {
  const factory Device({
    required String id,
    required String employeeId,
    required String platform,
    String? model,
    String? osVersion,
    @JsonKey(unknownEnumValue: DeviceStatus.revoked) required DeviceStatus status,
    DateTime? requestedAt,
    DateTime? approvedAt,
    DateTime? revokedAt,
  }) = _Device;
  factory Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);
}

@freezed
abstract class UserRole with _$UserRole {
  const factory UserRole({
    required String id,
    required String userId,
    required String role,
  }) = _UserRole;
  factory UserRole.fromJson(Map<String, dynamic> json) => _$UserRoleFromJson(json);
}
