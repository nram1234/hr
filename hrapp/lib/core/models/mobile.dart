import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'mobile.freezed.dart';
part 'mobile.g.dart';

/// `tenant_by_code(p_code)` — public company card shown on Login before sign-in.
@freezed
abstract class TenantPublic with _$TenantPublic {
  const factory TenantPublic({
    required String id,
    required String code,
    required String name,
    String? nameEn,
    String? logoPath,
    String? brandColor,
    @Default('ar') String defaultLocale,
  }) = _TenantPublic;
  factory TenantPublic.fromJson(Map<String, dynamic> json) => _$TenantPublicFromJson(json);
}

/// `bind_device(...)` result.
@freezed
abstract class DeviceBinding with _$DeviceBinding {
  const factory DeviceBinding({required String status, required String deviceId}) = _DeviceBinding;
  factory DeviceBinding.fromJson(Map<String, dynamic> json) => _$DeviceBindingFromJson(json);
}

extension DeviceBindingX on DeviceBinding {
  bool get needsApproval => status == 'pending_approval';
}

/// Top-level claims added by the custom access token hook (BACKEND_API §1).
@freezed
abstract class JwtClaims with _$JwtClaims {
  const JwtClaims._();
  const factory JwtClaims({
    String? tenantId,
    String? employeeId,
    @Default(<String>[]) List<String> roles,
    @Default(false) bool platformAdmin,
  }) = _JwtClaims;
  factory JwtClaims.fromJson(Map<String, dynamic> json) => _$JwtClaimsFromJson(json);

  /// Decodes the (already verified by Supabase) access token payload; invalid → empty claims.
  factory JwtClaims.fromAccessToken(String token) {
    final parts = token.split('.');
    if (parts.length != 3) return const JwtClaims();
    try {
      final payload = utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
      return JwtClaims.fromJson(jsonDecode(payload) as Map<String, dynamic>);
    } on FormatException {
      return const JwtClaims();
    }
  }

  Set<AppRole> get appRoles => roles.map(AppRoleX.parse).nonNulls.toSet();

  /// Has an active employee record in an active tenant.
  bool get hasTenant => tenantId != null && employeeId != null;

  /// Sees the manager tabs (Approvals, Team today).
  bool get isManager => appRoles.any(
    (r) => r == AppRole.teamLead || r == AppRole.projectManager || r == AppRole.hr || r == AppRole.companyAdmin,
  );
}

/// `team_today()` — manager's team right now (TeamToday screen).
@freezed
abstract class TeamToday with _$TeamToday {
  const TeamToday._();
  const factory TeamToday({
    required DateTime date,

    /// Keyed by day status (`present`, `late`, `leave`, `not_yet`, `weekend`, …); missing = 0.
    @Default(<String, int>{}) Map<String, int> counts,
    @Default(<TeamTodayRow>[]) List<TeamTodayRow> people,
  }) = _TeamToday;
  factory TeamToday.fromJson(Map<String, dynamic> json) => _$TeamTodayFromJson(json);

  int count(DayStatus s) => counts[_wire(s)] ?? 0;

  static String _wire(DayStatus s) => s.name.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}');
}

@freezed
abstract class TeamTodayRow with _$TeamTodayRow {
  const factory TeamTodayRow({
    required String employeeId,
    required String fullNameAr,
    String? fullNameEn,
    String? avatarPath,
    @JsonKey(unknownEnumValue: DayStatus.notYet) @Default(DayStatus.notYet) DayStatus status,
    DateTime? firstIn,
    @Default(0) int lateMinutes,
    String? siteId,
    String? siteNameAr,
    String? siteNameEn,
    double? distanceM,
    DateTime? leaveUntil,
    String? shiftStart,
  }) = _TeamTodayRow;
  factory TeamTodayRow.fromJson(Map<String, dynamic> json) => _$TeamTodayRowFromJson(json);
}
