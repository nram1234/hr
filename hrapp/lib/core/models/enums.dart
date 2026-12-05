import 'package:json_annotation/json_annotation.dart';

/// Enum values = JSON/SQL values (BACKEND_API.md §2). Unknown values map to a safe default.

@JsonEnum(fieldRename: FieldRename.snake)
enum WorkType { office, remote, field, hybrid }

@JsonEnum(fieldRename: FieldRename.snake)
enum AppRole { employee, teamLead, projectManager, hr, companyAdmin, executive }

@JsonEnum(fieldRename: FieldRename.snake)
enum DayStatus { present, late, absent, leave, remote, field, holiday, halfDay, weekend, pending, notYet }

@JsonEnum(fieldRename: FieldRename.snake)
enum CheckMethod { gps, qr, wifi, manual }

@JsonEnum(fieldRename: FieldRename.snake)
enum EventResult { accepted, rejected, pendingException }

@JsonEnum(fieldRename: FieldRename.snake)
enum RequestStatus { pendingManager, pendingHr, approved, rejected, cancelled }

@JsonEnum(fieldRename: FieldRename.snake)
enum EmployeeStatus { invited, active, suspended, terminated }

@JsonEnum(fieldRename: FieldRename.snake)
enum DeviceStatus { active, pending, revoked }

@JsonEnum(fieldRename: FieldRename.snake)
enum SiteKind { branch, client, other }

@JsonEnum(fieldRename: FieldRename.snake)
enum OutOfZonePolicy { reject, exception }

@JsonEnum(fieldRename: FieldRename.snake)
enum TenantStatus { trial, active, pastDue, suspended, cancelled }

@JsonEnum(fieldRename: FieldRename.snake)
enum AlertType { mockLocation, repeatedAbsence, deviceChange }

extension AppRoleX on AppRole {
  String get wire => switch (this) {
        AppRole.employee => 'employee',
        AppRole.teamLead => 'team_lead',
        AppRole.projectManager => 'project_manager',
        AppRole.hr => 'hr',
        AppRole.companyAdmin => 'company_admin',
        AppRole.executive => 'executive',
      };
  static AppRole? parse(String s) => AppRole.values.where((r) => r.wire == s).firstOrNull;
}

extension WorkTypeX on WorkType {
  String get wire => name;
}
