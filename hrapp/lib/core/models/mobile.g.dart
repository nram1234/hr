// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mobile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TenantPublic _$TenantPublicFromJson(Map<String, dynamic> json) =>
    _TenantPublic(
      id: json['id'] as String,
      code: json['code'] as String,
      name: json['name'] as String,
      nameEn: json['name_en'] as String?,
      logoPath: json['logo_path'] as String?,
      brandColor: json['brand_color'] as String?,
      defaultLocale: json['default_locale'] as String? ?? 'ar',
    );

Map<String, dynamic> _$TenantPublicToJson(_TenantPublic instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'name': instance.name,
      'name_en': ?instance.nameEn,
      'logo_path': ?instance.logoPath,
      'brand_color': ?instance.brandColor,
      'default_locale': instance.defaultLocale,
    };

_DeviceBinding _$DeviceBindingFromJson(Map<String, dynamic> json) =>
    _DeviceBinding(
      status: json['status'] as String,
      deviceId: json['device_id'] as String,
    );

Map<String, dynamic> _$DeviceBindingToJson(_DeviceBinding instance) =>
    <String, dynamic>{
      'status': instance.status,
      'device_id': instance.deviceId,
    };

_JwtClaims _$JwtClaimsFromJson(Map<String, dynamic> json) => _JwtClaims(
  tenantId: json['tenant_id'] as String?,
  employeeId: json['employee_id'] as String?,
  roles:
      (json['roles'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  platformAdmin: json['platform_admin'] as bool? ?? false,
);

Map<String, dynamic> _$JwtClaimsToJson(_JwtClaims instance) =>
    <String, dynamic>{
      'tenant_id': ?instance.tenantId,
      'employee_id': ?instance.employeeId,
      'roles': instance.roles,
      'platform_admin': instance.platformAdmin,
    };

_TeamToday _$TeamTodayFromJson(Map<String, dynamic> json) => _TeamToday(
  date: DateTime.parse(json['date'] as String),
  counts:
      (json['counts'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const <String, int>{},
  people:
      (json['people'] as List<dynamic>?)
          ?.map((e) => TeamTodayRow.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TeamTodayRow>[],
);

Map<String, dynamic> _$TeamTodayToJson(_TeamToday instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'counts': instance.counts,
      'people': instance.people.map((e) => e.toJson()).toList(),
    };

_TeamTodayRow _$TeamTodayRowFromJson(Map<String, dynamic> json) =>
    _TeamTodayRow(
      employeeId: json['employee_id'] as String,
      fullNameAr: json['full_name_ar'] as String,
      fullNameEn: json['full_name_en'] as String?,
      avatarPath: json['avatar_path'] as String?,
      status:
          $enumDecodeNullable(
            _$DayStatusEnumMap,
            json['status'],
            unknownValue: DayStatus.notYet,
          ) ??
          DayStatus.notYet,
      firstIn: json['first_in'] == null
          ? null
          : DateTime.parse(json['first_in'] as String),
      lateMinutes: (json['late_minutes'] as num?)?.toInt() ?? 0,
      siteId: json['site_id'] as String?,
      siteNameAr: json['site_name_ar'] as String?,
      siteNameEn: json['site_name_en'] as String?,
      distanceM: (json['distance_m'] as num?)?.toDouble(),
      leaveUntil: json['leave_until'] == null
          ? null
          : DateTime.parse(json['leave_until'] as String),
      shiftStart: json['shift_start'] as String?,
    );

Map<String, dynamic> _$TeamTodayRowToJson(_TeamTodayRow instance) =>
    <String, dynamic>{
      'employee_id': instance.employeeId,
      'full_name_ar': instance.fullNameAr,
      'full_name_en': ?instance.fullNameEn,
      'avatar_path': ?instance.avatarPath,
      'status': _$DayStatusEnumMap[instance.status]!,
      'first_in': ?instance.firstIn?.toIso8601String(),
      'late_minutes': instance.lateMinutes,
      'site_id': ?instance.siteId,
      'site_name_ar': ?instance.siteNameAr,
      'site_name_en': ?instance.siteNameEn,
      'distance_m': ?instance.distanceM,
      'leave_until': ?instance.leaveUntil?.toIso8601String(),
      'shift_start': ?instance.shiftStart,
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
