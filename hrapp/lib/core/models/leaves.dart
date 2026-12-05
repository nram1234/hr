import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'leaves.freezed.dart';
part 'leaves.g.dart';

@freezed
abstract class LeaveType with _$LeaveType {
  const factory LeaveType({
    required String id,
    required String tenantId,
    required String code,
    required String nameAr,
    String? nameEn,
    @Default(true) bool paid,
    @Default(true) bool tracksBalance,
    @Default(false) bool requiresAttachment,
    @Default(false) bool requiresHrApproval,
    @Default(false) bool countsWeekends,
    @Default(true) bool allowsHalfDay,
    @Default(<String, dynamic>{}) Map<String, dynamic> accrual,
    double? carryOverMax,
    int? expiresAfterMonths,
    double? maxDaysPerRequest,
    @Default('leave') String colorRole,
    @Default(0) int sortOrder,
    @Default(true) bool active,
  }) = _LeaveType;
  factory LeaveType.fromJson(Map<String, dynamic> json) => _$LeaveTypeFromJson(json);
}

@freezed
abstract class LeaveBalance with _$LeaveBalance {
  const factory LeaveBalance({
    required String id,
    required String employeeId,
    required String leaveTypeId,
    required int year,
    @Default(0) double entitled,
    @Default(0) double carried,
    @Default(0) double adjusted,
    @Default(0) double used,
    @Default(0) double pending,
    @Default(0) double available,
  }) = _LeaveBalance;
  factory LeaveBalance.fromJson(Map<String, dynamic> json) => _$LeaveBalanceFromJson(json);
}

@freezed
abstract class LeaveRequest with _$LeaveRequest {
  const factory LeaveRequest({
    required String id,
    required String tenantId,
    required String employeeId,
    required String leaveTypeId,
    required DateTime startDate,
    required DateTime endDate,
    @Default(false) bool halfDay,
    String? halfDayPart,
    required double workingDays,
    String? reason,
    String? attachmentPath,
    @JsonKey(unknownEnumValue: RequestStatus.pendingManager) required RequestStatus status,
    String? managerId,
    DateTime? managerDecidedAt,
    String? hrId,
    DateTime? hrDecidedAt,
    String? decisionNote,
    DateTime? cancelledAt,
    DateTime? createdAt,
  }) = _LeaveRequest;
  factory LeaveRequest.fromJson(Map<String, dynamic> json) => _$LeaveRequestFromJson(json);
}

@freezed
abstract class Holiday with _$Holiday {
  const factory Holiday({required String id, required DateTime date, required String nameAr, String? nameEn}) = _Holiday;
  factory Holiday.fromJson(Map<String, dynamic> json) => _$HolidayFromJson(json);
}

/// `leave_calendar` view.
@freezed
abstract class LeaveCalendarEntry with _$LeaveCalendarEntry {
  const factory LeaveCalendarEntry({
    required String id,
    required String employeeId,
    required String leaveTypeId,
    required DateTime startDate,
    required DateTime endDate,
    @Default(false) bool halfDay,
    @JsonKey(unknownEnumValue: RequestStatus.pendingManager) required RequestStatus status,
    String? departmentId,
    String? managerId,
  }) = _LeaveCalendarEntry;
  factory LeaveCalendarEntry.fromJson(Map<String, dynamic> json) => _$LeaveCalendarEntryFromJson(json);
}

@freezed
abstract class LeaveConflict with _$LeaveConflict {
  const factory LeaveConflict({
    required String employeeId,
    required String fullNameAr,
    String? fullNameEn,
    required DateTime startDate,
    required DateTime endDate,
    @JsonKey(unknownEnumValue: RequestStatus.pendingManager) required RequestStatus status,
  }) = _LeaveConflict;
  factory LeaveConflict.fromJson(Map<String, dynamic> json) => _$LeaveConflictFromJson(json);
}

@freezed
abstract class LeaveTeam with _$LeaveTeam {
  const factory LeaveTeam({
    required String departmentId,
    required int size,
    int? minPresent,
    int? minPresence,
    @Default(true) bool ok,
  }) = _LeaveTeam;
  factory LeaveTeam.fromJson(Map<String, dynamic> json) => _$LeaveTeamFromJson(json);
}

@freezed
abstract class ApprovalStep with _$ApprovalStep {
  const factory ApprovalStep({required String step, String? employeeId, String? fullNameAr, String? fullNameEn}) = _ApprovalStep;
  factory ApprovalStep.fromJson(Map<String, dynamic> json) => _$ApprovalStepFromJson(json);
}

/// `leave_request_preview` result.
@freezed
abstract class LeavePreview with _$LeavePreview {
  const factory LeavePreview({
    required String leaveTypeId,
    required DateTime startDate,
    required DateTime endDate,
    @Default(false) bool halfDay,
    required double workingDays,
    @Default(true) bool tracksBalance,
    double? balanceBefore,
    double? balanceAfter,
    @Default(false) bool requiresAttachment,
    @Default(<LeaveConflict>[]) List<LeaveConflict> conflicts,
    LeaveTeam? team,
    @Default(<ApprovalStep>[]) List<ApprovalStep> approvalPath,
    @Default(<String>[]) List<String> errors,
    @Default(false) bool canSubmit,
  }) = _LeavePreview;
  factory LeavePreview.fromJson(Map<String, dynamic> json) => _$LeavePreviewFromJson(json);
}

@freezed
abstract class BulkDecision with _$BulkDecision {
  const factory BulkDecision({@Default(<String>[]) List<String> decided, @Default(<String>[]) List<String> skipped}) = _BulkDecision;
  factory BulkDecision.fromJson(Map<String, dynamic> json) => _$BulkDecisionFromJson(json);
}
