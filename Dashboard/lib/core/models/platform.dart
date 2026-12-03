import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'platform.freezed.dart';
part 'platform.g.dart';

@freezed
abstract class Plan with _$Plan {
  const factory Plan({
    required String id,
    required String code,
    required String nameAr,
    required String nameEn,
    int? maxEmployees,
    double? pricePerEmployee,
    String? currency,
    @Default(<String, dynamic>{}) Map<String, dynamic> features,
    @Default(0) int sortOrder,
    @Default(true) bool active,
  }) = _Plan;
  factory Plan.fromJson(Map<String, dynamic> json) => _$PlanFromJson(json);
}

@freezed
abstract class SaKpis with _$SaKpis {
  const factory SaKpis({
    @Default(0) int active,
    @Default(0) int activeNewThisMonth,
    @Default(0) int trial,
    @Default(0) int trialEndingThisWeek,
    @Default(0) int employeesTotal,
    @Default(0) int pastDue,
  }) = _SaKpis;
  factory SaKpis.fromJson(Map<String, dynamic> json) => _$SaKpisFromJson(json);
}

@freezed
abstract class SaTenantRow with _$SaTenantRow {
  const factory SaTenantRow({
    required String id,
    required String name,
    String? nameEn,
    required String code,
    required String country,
    @JsonKey(unknownEnumValue: TenantStatus.active) required TenantStatus status,
    String? planCode,
    String? planNameAr,
    String? planNameEn,
    int? seats,
    @Default(0) int employeesUsed,
    String? subscriptionStatus,
    DateTime? currentPeriodEnd,
    DateTime? trialEndsAt,
    DateTime? createdAt,
  }) = _SaTenantRow;
  factory SaTenantRow.fromJson(Map<String, dynamic> json) => _$SaTenantRowFromJson(json);
}

@freezed
abstract class SaTenantList with _$SaTenantList {
  const factory SaTenantList({@Default(SaKpis()) SaKpis kpis, @Default(<SaTenantRow>[]) List<SaTenantRow> rows}) = _SaTenantList;
  factory SaTenantList.fromJson(Map<String, dynamic> json) => _$SaTenantListFromJson(json);
}

@freezed
abstract class UsagePoint with _$UsagePoint {
  const factory UsagePoint({required DateTime date, @Default(0) int employees, @Default(0) int active}) = _UsagePoint;
  factory UsagePoint.fromJson(Map<String, dynamic> json) => _$UsagePointFromJson(json);
}

@freezed
abstract class SupportGrant with _$SupportGrant {
  const factory SupportGrant({
    required String id,
    @Default(<String>[]) List<String> scope,
    required String reason,
    required DateTime startsAt,
    required DateTime expiresAt,
    DateTime? revokedAt,
    @Default(false) bool active,
  }) = _SupportGrant;
  factory SupportGrant.fromJson(Map<String, dynamic> json) => _$SupportGrantFromJson(json);
}

@freezed
abstract class SaTenantCounts with _$SaTenantCounts {
  const factory SaTenantCounts({
    @Default(0) int employees,
    @Default(0) int branches,
    @Default(0) int sites,
    @JsonKey(name: 'check_ins_7d') @Default(0) int checkIns7d,
  }) = _SaTenantCounts;
  factory SaTenantCounts.fromJson(Map<String, dynamic> json) => _$SaTenantCountsFromJson(json);
}

/// `sa_tenant_detail` result (tenant/plan/subscription kept as maps — display only).
@freezed
abstract class SaTenantDetail with _$SaTenantDetail {
  const factory SaTenantDetail({
    required Map<String, dynamic> tenant,
    Map<String, dynamic>? plan,
    Map<String, dynamic>? subscription,
    @Default(<UsagePoint>[]) List<UsagePoint> usage,
    @Default(SaTenantCounts()) SaTenantCounts counts,
    @Default(<Map<String, dynamic>>[]) List<Map<String, dynamic>> invoices,
    @Default(<SupportGrant>[]) List<SupportGrant> supportGrants,
  }) = _SaTenantDetail;
  factory SaTenantDetail.fromJson(Map<String, dynamic> json) => _$SaTenantDetailFromJson(json);
}
