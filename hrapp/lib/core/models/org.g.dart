// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'org.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TenantBranding _$TenantBrandingFromJson(Map<String, dynamic> json) =>
    _TenantBranding(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      nameEn: json['name_en'] as String?,
      logoPath: json['logo_path'] as String?,
      brandColor: json['brand_color'] as String?,
      defaultLocale: json['default_locale'] as String? ?? 'ar',
    );

Map<String, dynamic> _$TenantBrandingToJson(_TenantBranding instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'name_en': ?instance.nameEn,
      'logo_path': ?instance.logoPath,
      'brand_color': ?instance.brandColor,
      'default_locale': instance.defaultLocale,
    };

_Tenant _$TenantFromJson(Map<String, dynamic> json) => _Tenant(
  id: json['id'] as String,
  name: json['name'] as String,
  nameEn: json['name_en'] as String?,
  code: json['code'] as String,
  country: json['country'] as String? ?? 'EG',
  timezone: json['timezone'] as String? ?? 'Africa/Cairo',
  defaultLocale: json['default_locale'] as String? ?? 'ar',
  weekendDays:
      (json['weekend_days'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[5, 6],
  logoPath: json['logo_path'] as String?,
  brandColor: json['brand_color'] as String?,
  status:
      $enumDecodeNullable(
        _$TenantStatusEnumMap,
        json['status'],
        unknownValue: TenantStatus.active,
      ) ??
      TenantStatus.active,
  planId: json['plan_id'] as String?,
  trialEndsAt: json['trial_ends_at'] == null
      ? null
      : DateTime.parse(json['trial_ends_at'] as String),
  settings:
      json['settings'] as Map<String, dynamic>? ?? const <String, dynamic>{},
);

Map<String, dynamic> _$TenantToJson(_Tenant instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'name_en': ?instance.nameEn,
  'code': instance.code,
  'country': instance.country,
  'timezone': instance.timezone,
  'default_locale': instance.defaultLocale,
  'weekend_days': instance.weekendDays,
  'logo_path': ?instance.logoPath,
  'brand_color': ?instance.brandColor,
  'status': _$TenantStatusEnumMap[instance.status]!,
  'plan_id': ?instance.planId,
  'trial_ends_at': ?instance.trialEndsAt?.toIso8601String(),
  'settings': instance.settings,
};

const _$TenantStatusEnumMap = {
  TenantStatus.trial: 'trial',
  TenantStatus.active: 'active',
  TenantStatus.pastDue: 'past_due',
  TenantStatus.suspended: 'suspended',
  TenantStatus.cancelled: 'cancelled',
};

_Branch _$BranchFromJson(Map<String, dynamic> json) => _Branch(
  id: json['id'] as String,
  tenantId: json['tenant_id'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
  address: json['address'] as String?,
  active: json['active'] as bool? ?? true,
);

Map<String, dynamic> _$BranchToJson(_Branch instance) => <String, dynamic>{
  'id': instance.id,
  'tenant_id': instance.tenantId,
  'name_ar': instance.nameAr,
  'name_en': ?instance.nameEn,
  'address': ?instance.address,
  'active': instance.active,
};

_Department _$DepartmentFromJson(Map<String, dynamic> json) => _Department(
  id: json['id'] as String,
  tenantId: json['tenant_id'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
  minPresence: (json['min_presence'] as num?)?.toInt(),
  active: json['active'] as bool? ?? true,
);

Map<String, dynamic> _$DepartmentToJson(_Department instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tenant_id': instance.tenantId,
      'name_ar': instance.nameAr,
      'name_en': ?instance.nameEn,
      'min_presence': ?instance.minPresence,
      'active': instance.active,
    };

_Shift _$ShiftFromJson(Map<String, dynamic> json) => _Shift(
  id: json['id'] as String,
  tenantId: json['tenant_id'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
  flexible: json['flexible'] as bool? ?? false,
  startTime: json['start_time'] as String?,
  endTime: json['end_time'] as String?,
  crossesMidnight: json['crosses_midnight'] as bool?,
  requiredMinutes: (json['required_minutes'] as num?)?.toInt(),
  graceMinutes: (json['grace_minutes'] as num?)?.toInt(),
  breakMinutes: (json['break_minutes'] as num?)?.toInt() ?? 0,
  workDays:
      (json['work_days'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[0, 1, 2, 3, 4],
  active: json['active'] as bool? ?? true,
);

Map<String, dynamic> _$ShiftToJson(_Shift instance) => <String, dynamic>{
  'id': instance.id,
  'tenant_id': instance.tenantId,
  'name_ar': instance.nameAr,
  'name_en': ?instance.nameEn,
  'flexible': instance.flexible,
  'start_time': ?instance.startTime,
  'end_time': ?instance.endTime,
  'crosses_midnight': ?instance.crossesMidnight,
  'required_minutes': ?instance.requiredMinutes,
  'grace_minutes': ?instance.graceMinutes,
  'break_minutes': instance.breakMinutes,
  'work_days': instance.workDays,
  'active': instance.active,
};

_Site _$SiteFromJson(Map<String, dynamic> json) => _Site(
  id: json['id'] as String,
  tenantId: json['tenant_id'] as String,
  branchId: json['branch_id'] as String?,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String?,
  kind:
      $enumDecodeNullable(
        _$SiteKindEnumMap,
        json['kind'],
        unknownValue: SiteKind.other,
      ) ??
      SiteKind.branch,
  lat: (json['lat'] as num).toDouble(),
  lng: (json['lng'] as num).toDouble(),
  radiusM: (json['radius_m'] as num?)?.toInt() ?? 100,
  address: json['address'] as String?,
  clientName: json['client_name'] as String?,
  projectId: json['project_id'] as String?,
  allowedMethods:
      (json['allowed_methods'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$CheckMethodEnumMap, e))
          .toList() ??
      const <CheckMethod>[CheckMethod.gps],
  outOfZonePolicy: $enumDecodeNullable(
    _$OutOfZonePolicyEnumMap,
    json['out_of_zone_policy'],
  ),
  accuracyLimitM: (json['accuracy_limit_m'] as num?)?.toInt(),
  wifiBssids:
      (json['wifi_bssids'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  active: json['active'] as bool? ?? true,
);

Map<String, dynamic> _$SiteToJson(_Site instance) => <String, dynamic>{
  'id': instance.id,
  'tenant_id': instance.tenantId,
  'branch_id': ?instance.branchId,
  'name_ar': instance.nameAr,
  'name_en': ?instance.nameEn,
  'kind': _$SiteKindEnumMap[instance.kind]!,
  'lat': instance.lat,
  'lng': instance.lng,
  'radius_m': instance.radiusM,
  'address': ?instance.address,
  'client_name': ?instance.clientName,
  'project_id': ?instance.projectId,
  'allowed_methods': instance.allowedMethods
      .map((e) => _$CheckMethodEnumMap[e]!)
      .toList(),
  'out_of_zone_policy': ?_$OutOfZonePolicyEnumMap[instance.outOfZonePolicy],
  'accuracy_limit_m': ?instance.accuracyLimitM,
  'wifi_bssids': instance.wifiBssids,
  'active': instance.active,
};

const _$SiteKindEnumMap = {
  SiteKind.branch: 'branch',
  SiteKind.client: 'client',
  SiteKind.other: 'other',
};

const _$CheckMethodEnumMap = {
  CheckMethod.gps: 'gps',
  CheckMethod.qr: 'qr',
  CheckMethod.wifi: 'wifi',
  CheckMethod.manual: 'manual',
};

const _$OutOfZonePolicyEnumMap = {
  OutOfZonePolicy.reject: 'reject',
  OutOfZonePolicy.exception: 'exception',
};

_Employee _$EmployeeFromJson(Map<String, dynamic> json) => _Employee(
  id: json['id'] as String,
  tenantId: json['tenant_id'] as String,
  userId: json['user_id'] as String?,
  employeeNo: json['employee_no'] as String?,
  fullNameAr: json['full_name_ar'] as String,
  fullNameEn: json['full_name_en'] as String?,
  email: json['email'] as String?,
  phone: json['phone'] as String?,
  jobTitle: json['job_title'] as String?,
  departmentId: json['department_id'] as String?,
  branchId: json['branch_id'] as String?,
  managerId: json['manager_id'] as String?,
  workType:
      $enumDecodeNullable(
        _$WorkTypeEnumMap,
        json['work_type'],
        unknownValue: WorkType.office,
      ) ??
      WorkType.office,
  hybridSchedule: (json['hybrid_schedule'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  shiftId: json['shift_id'] as String?,
  hiredAt: json['hired_at'] == null
      ? null
      : DateTime.parse(json['hired_at'] as String),
  status:
      $enumDecodeNullable(
        _$EmployeeStatusEnumMap,
        json['status'],
        unknownValue: EmployeeStatus.active,
      ) ??
      EmployeeStatus.active,
  avatarPath: json['avatar_path'] as String?,
);

Map<String, dynamic> _$EmployeeToJson(_Employee instance) => <String, dynamic>{
  'id': instance.id,
  'tenant_id': instance.tenantId,
  'user_id': ?instance.userId,
  'employee_no': ?instance.employeeNo,
  'full_name_ar': instance.fullNameAr,
  'full_name_en': ?instance.fullNameEn,
  'email': ?instance.email,
  'phone': ?instance.phone,
  'job_title': ?instance.jobTitle,
  'department_id': ?instance.departmentId,
  'branch_id': ?instance.branchId,
  'manager_id': ?instance.managerId,
  'work_type': _$WorkTypeEnumMap[instance.workType]!,
  'hybrid_schedule': ?instance.hybridSchedule,
  'shift_id': ?instance.shiftId,
  'hired_at': ?instance.hiredAt?.toIso8601String(),
  'status': _$EmployeeStatusEnumMap[instance.status]!,
  'avatar_path': ?instance.avatarPath,
};

const _$WorkTypeEnumMap = {
  WorkType.office: 'office',
  WorkType.remote: 'remote',
  WorkType.field: 'field',
  WorkType.hybrid: 'hybrid',
};

const _$EmployeeStatusEnumMap = {
  EmployeeStatus.invited: 'invited',
  EmployeeStatus.active: 'active',
  EmployeeStatus.suspended: 'suspended',
  EmployeeStatus.terminated: 'terminated',
};

_DirectoryEntry _$DirectoryEntryFromJson(Map<String, dynamic> json) =>
    _DirectoryEntry(
      id: json['id'] as String,
      tenantId: json['tenant_id'] as String,
      fullNameAr: json['full_name_ar'] as String,
      fullNameEn: json['full_name_en'] as String?,
      jobTitle: json['job_title'] as String?,
      departmentId: json['department_id'] as String?,
      branchId: json['branch_id'] as String?,
      managerId: json['manager_id'] as String?,
      workType:
          $enumDecodeNullable(
            _$WorkTypeEnumMap,
            json['work_type'],
            unknownValue: WorkType.office,
          ) ??
          WorkType.office,
      avatarPath: json['avatar_path'] as String?,
      status:
          $enumDecodeNullable(
            _$EmployeeStatusEnumMap,
            json['status'],
            unknownValue: EmployeeStatus.active,
          ) ??
          EmployeeStatus.active,
    );

Map<String, dynamic> _$DirectoryEntryToJson(_DirectoryEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tenant_id': instance.tenantId,
      'full_name_ar': instance.fullNameAr,
      'full_name_en': ?instance.fullNameEn,
      'job_title': ?instance.jobTitle,
      'department_id': ?instance.departmentId,
      'branch_id': ?instance.branchId,
      'manager_id': ?instance.managerId,
      'work_type': _$WorkTypeEnumMap[instance.workType]!,
      'avatar_path': ?instance.avatarPath,
      'status': _$EmployeeStatusEnumMap[instance.status]!,
    };

_Device _$DeviceFromJson(Map<String, dynamic> json) => _Device(
  id: json['id'] as String,
  employeeId: json['employee_id'] as String,
  platform: json['platform'] as String,
  model: json['model'] as String?,
  osVersion: json['os_version'] as String?,
  status: $enumDecode(
    _$DeviceStatusEnumMap,
    json['status'],
    unknownValue: DeviceStatus.revoked,
  ),
  requestedAt: json['requested_at'] == null
      ? null
      : DateTime.parse(json['requested_at'] as String),
  approvedAt: json['approved_at'] == null
      ? null
      : DateTime.parse(json['approved_at'] as String),
  revokedAt: json['revoked_at'] == null
      ? null
      : DateTime.parse(json['revoked_at'] as String),
);

Map<String, dynamic> _$DeviceToJson(_Device instance) => <String, dynamic>{
  'id': instance.id,
  'employee_id': instance.employeeId,
  'platform': instance.platform,
  'model': ?instance.model,
  'os_version': ?instance.osVersion,
  'status': _$DeviceStatusEnumMap[instance.status]!,
  'requested_at': ?instance.requestedAt?.toIso8601String(),
  'approved_at': ?instance.approvedAt?.toIso8601String(),
  'revoked_at': ?instance.revokedAt?.toIso8601String(),
};

const _$DeviceStatusEnumMap = {
  DeviceStatus.active: 'active',
  DeviceStatus.pending: 'pending',
  DeviceStatus.revoked: 'revoked',
};

_UserRole _$UserRoleFromJson(Map<String, dynamic> json) => _UserRole(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  role: json['role'] as String,
);

Map<String, dynamic> _$UserRoleToJson(_UserRole instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'role': instance.role,
};
