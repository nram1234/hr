// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'platform.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Plan _$PlanFromJson(Map<String, dynamic> json) => _Plan(
  id: json['id'] as String,
  code: json['code'] as String,
  nameAr: json['name_ar'] as String,
  nameEn: json['name_en'] as String,
  maxEmployees: (json['max_employees'] as num?)?.toInt(),
  pricePerEmployee: (json['price_per_employee'] as num?)?.toDouble(),
  currency: json['currency'] as String?,
  features:
      json['features'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  sortOrder: (json['sort_order'] as num?)?.toInt() ?? 0,
  active: json['active'] as bool? ?? true,
);

Map<String, dynamic> _$PlanToJson(_Plan instance) => <String, dynamic>{
  'id': instance.id,
  'code': instance.code,
  'name_ar': instance.nameAr,
  'name_en': instance.nameEn,
  'max_employees': ?instance.maxEmployees,
  'price_per_employee': ?instance.pricePerEmployee,
  'currency': ?instance.currency,
  'features': instance.features,
  'sort_order': instance.sortOrder,
  'active': instance.active,
};

_SaKpis _$SaKpisFromJson(Map<String, dynamic> json) => _SaKpis(
  active: (json['active'] as num?)?.toInt() ?? 0,
  activeNewThisMonth: (json['active_new_this_month'] as num?)?.toInt() ?? 0,
  trial: (json['trial'] as num?)?.toInt() ?? 0,
  trialEndingThisWeek: (json['trial_ending_this_week'] as num?)?.toInt() ?? 0,
  employeesTotal: (json['employees_total'] as num?)?.toInt() ?? 0,
  pastDue: (json['past_due'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$SaKpisToJson(_SaKpis instance) => <String, dynamic>{
  'active': instance.active,
  'active_new_this_month': instance.activeNewThisMonth,
  'trial': instance.trial,
  'trial_ending_this_week': instance.trialEndingThisWeek,
  'employees_total': instance.employeesTotal,
  'past_due': instance.pastDue,
};

_SaTenantRow _$SaTenantRowFromJson(Map<String, dynamic> json) => _SaTenantRow(
  id: json['id'] as String,
  name: json['name'] as String,
  nameEn: json['name_en'] as String?,
  code: json['code'] as String,
  country: json['country'] as String,
  status: $enumDecode(
    _$TenantStatusEnumMap,
    json['status'],
    unknownValue: TenantStatus.active,
  ),
  planCode: json['plan_code'] as String?,
  planNameAr: json['plan_name_ar'] as String?,
  planNameEn: json['plan_name_en'] as String?,
  seats: (json['seats'] as num?)?.toInt(),
  employeesUsed: (json['employees_used'] as num?)?.toInt() ?? 0,
  subscriptionStatus: json['subscription_status'] as String?,
  currentPeriodEnd: json['current_period_end'] == null
      ? null
      : DateTime.parse(json['current_period_end'] as String),
  trialEndsAt: json['trial_ends_at'] == null
      ? null
      : DateTime.parse(json['trial_ends_at'] as String),
  createdAt: json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String),
);

Map<String, dynamic> _$SaTenantRowToJson(_SaTenantRow instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'name_en': ?instance.nameEn,
      'code': instance.code,
      'country': instance.country,
      'status': _$TenantStatusEnumMap[instance.status]!,
      'plan_code': ?instance.planCode,
      'plan_name_ar': ?instance.planNameAr,
      'plan_name_en': ?instance.planNameEn,
      'seats': ?instance.seats,
      'employees_used': instance.employeesUsed,
      'subscription_status': ?instance.subscriptionStatus,
      'current_period_end': ?instance.currentPeriodEnd?.toIso8601String(),
      'trial_ends_at': ?instance.trialEndsAt?.toIso8601String(),
      'created_at': ?instance.createdAt?.toIso8601String(),
    };

const _$TenantStatusEnumMap = {
  TenantStatus.trial: 'trial',
  TenantStatus.active: 'active',
  TenantStatus.pastDue: 'past_due',
  TenantStatus.suspended: 'suspended',
  TenantStatus.cancelled: 'cancelled',
};

_SaTenantList _$SaTenantListFromJson(Map<String, dynamic> json) =>
    _SaTenantList(
      kpis: json['kpis'] == null
          ? const SaKpis()
          : SaKpis.fromJson(json['kpis'] as Map<String, dynamic>),
      rows:
          (json['rows'] as List<dynamic>?)
              ?.map((e) => SaTenantRow.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SaTenantRow>[],
    );

Map<String, dynamic> _$SaTenantListToJson(_SaTenantList instance) =>
    <String, dynamic>{
      'kpis': instance.kpis.toJson(),
      'rows': instance.rows.map((e) => e.toJson()).toList(),
    };

_UsagePoint _$UsagePointFromJson(Map<String, dynamic> json) => _UsagePoint(
  date: DateTime.parse(json['date'] as String),
  employees: (json['employees'] as num?)?.toInt() ?? 0,
  active: (json['active'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$UsagePointToJson(_UsagePoint instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'employees': instance.employees,
      'active': instance.active,
    };

_SupportGrant _$SupportGrantFromJson(Map<String, dynamic> json) =>
    _SupportGrant(
      id: json['id'] as String,
      scope:
          (json['scope'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const <String>[],
      reason: json['reason'] as String,
      startsAt: DateTime.parse(json['starts_at'] as String),
      expiresAt: DateTime.parse(json['expires_at'] as String),
      revokedAt: json['revoked_at'] == null
          ? null
          : DateTime.parse(json['revoked_at'] as String),
      active: json['active'] as bool? ?? false,
    );

Map<String, dynamic> _$SupportGrantToJson(_SupportGrant instance) =>
    <String, dynamic>{
      'id': instance.id,
      'scope': instance.scope,
      'reason': instance.reason,
      'starts_at': instance.startsAt.toIso8601String(),
      'expires_at': instance.expiresAt.toIso8601String(),
      'revoked_at': ?instance.revokedAt?.toIso8601String(),
      'active': instance.active,
    };

_SaTenantCounts _$SaTenantCountsFromJson(Map<String, dynamic> json) =>
    _SaTenantCounts(
      employees: (json['employees'] as num?)?.toInt() ?? 0,
      branches: (json['branches'] as num?)?.toInt() ?? 0,
      sites: (json['sites'] as num?)?.toInt() ?? 0,
      checkIns7d: (json['check_ins_7d'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$SaTenantCountsToJson(_SaTenantCounts instance) =>
    <String, dynamic>{
      'employees': instance.employees,
      'branches': instance.branches,
      'sites': instance.sites,
      'check_ins_7d': instance.checkIns7d,
    };

_SaTenantDetail _$SaTenantDetailFromJson(Map<String, dynamic> json) =>
    _SaTenantDetail(
      tenant: json['tenant'] as Map<String, dynamic>,
      plan: json['plan'] as Map<String, dynamic>?,
      subscription: json['subscription'] as Map<String, dynamic>?,
      usage:
          (json['usage'] as List<dynamic>?)
              ?.map((e) => UsagePoint.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <UsagePoint>[],
      counts: json['counts'] == null
          ? const SaTenantCounts()
          : SaTenantCounts.fromJson(json['counts'] as Map<String, dynamic>),
      invoices:
          (json['invoices'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const <Map<String, dynamic>>[],
      supportGrants:
          (json['support_grants'] as List<dynamic>?)
              ?.map((e) => SupportGrant.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <SupportGrant>[],
    );

Map<String, dynamic> _$SaTenantDetailToJson(_SaTenantDetail instance) =>
    <String, dynamic>{
      'tenant': instance.tenant,
      'plan': ?instance.plan,
      'subscription': ?instance.subscription,
      'usage': instance.usage.map((e) => e.toJson()).toList(),
      'counts': instance.counts.toJson(),
      'invoices': instance.invoices,
      'support_grants': instance.supportGrants.map((e) => e.toJson()).toList(),
    };
