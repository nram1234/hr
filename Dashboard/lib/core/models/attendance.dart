import 'package:freezed_annotation/freezed_annotation.dart';

import 'enums.dart';

part 'attendance.freezed.dart';
part 'attendance.g.dart';

@freezed
abstract class AttendanceEvent with _$AttendanceEvent {
  const factory AttendanceEvent({
    required String id,
    required String tenantId,
    required String employeeId,
    required String kind, // in | out
    required DateTime workDate,
    required DateTime serverTime,
    DateTime? clientTime,
    DateTime? capturedOfflineAt,
    @Default(false) bool uploadedLate,
    double? accuracyM,
    double? distanceM,
    String? siteId,
    @JsonKey(unknownEnumValue: CheckMethod.gps) @Default(CheckMethod.gps) CheckMethod method,
    @Default(false) bool isMock,
    @JsonKey(unknownEnumValue: EventResult.rejected) required EventResult result,
    String? rejectReason,
    String? exceptionReason,
    String? decidedBy,
    DateTime? decidedAt,
    String? decisionNote,
  }) = _AttendanceEvent;
  factory AttendanceEvent.fromJson(Map<String, dynamic> json) => _$AttendanceEventFromJson(json);
}

/// `attendance_event_locations` view.
@freezed
abstract class AttendanceLocation with _$AttendanceLocation {
  const factory AttendanceLocation({
    required String id,
    required String employeeId,
    required String kind,
    required DateTime workDate,
    required DateTime serverTime,
    String? siteId,
    @JsonKey(unknownEnumValue: EventResult.rejected) required EventResult result,
    double? distanceM,
    double? accuracyM,
    required double lat,
    required double lng,
  }) = _AttendanceLocation;
  factory AttendanceLocation.fromJson(Map<String, dynamic> json) => _$AttendanceLocationFromJson(json);
}

@freezed
abstract class AttendanceDay with _$AttendanceDay {
  const factory AttendanceDay({
    required String id,
    required String employeeId,
    required DateTime workDate,
    String? shiftId,
    @JsonKey(unknownEnumValue: DayStatus.pending) required DayStatus status,
    DateTime? firstIn,
    DateTime? lastOut,
    @Default(0) int workedMinutes,
    @Default(0) int lateMinutes,
    @Default(0) int earlyLeaveMinutes,
    @Default(0) int overtimeMinutes,
    @Default(0) int breakMinutes,
    @Default(false) bool autoClosed,
    @Default(false) bool needsRegularization,
    String? note,
  }) = _AttendanceDay;
  factory AttendanceDay.fromJson(Map<String, dynamic> json) => _$AttendanceDayFromJson(json);
}

@freezed
abstract class Regularization with _$Regularization {
  const factory Regularization({
    required String id,
    required String employeeId,
    required DateTime workDate,
    DateTime? requestedIn,
    DateTime? requestedOut,
    required String reason,
    @JsonKey(unknownEnumValue: RequestStatus.pendingManager) required RequestStatus status,
    String? approverId,
    DateTime? decidedAt,
    String? note,
    DateTime? createdAt,
  }) = _Regularization;
  factory Regularization.fromJson(Map<String, dynamic> json) => _$RegularizationFromJson(json);
}

@freezed
abstract class ReceiptSite with _$ReceiptSite {
  const factory ReceiptSite({required String id, required String nameAr, String? nameEn, int? radiusM}) = _ReceiptSite;
  factory ReceiptSite.fromJson(Map<String, dynamic> json) => _$ReceiptSiteFromJson(json);
}

@freezed
abstract class ReceiptDay with _$ReceiptDay {
  const factory ReceiptDay({
    @JsonKey(unknownEnumValue: DayStatus.pending) required DayStatus status,
    DateTime? firstIn,
    DateTime? lastOut,
    @Default(0) int lateMinutes,
    @Default(0) int workedMinutes,
    @Default(0) int earlyLeaveMinutes,
    @Default(0) int overtimeMinutes,
  }) = _ReceiptDay;
  factory ReceiptDay.fromJson(Map<String, dynamic> json) => _$ReceiptDayFromJson(json);
}

/// `attendance_check` / decision receipt (CheckInSuccess screen).
@freezed
abstract class CheckReceipt with _$CheckReceipt {
  const factory CheckReceipt({
    required String eventId,
    required String kind,
    @JsonKey(unknownEnumValue: EventResult.rejected) required EventResult result,
    String? rejectReason,
    required DateTime serverTime,
    required DateTime effectiveTime,
    required DateTime workDate,
    @Default(false) bool uploadedLate,
    @JsonKey(unknownEnumValue: CheckMethod.gps) @Default(CheckMethod.gps) CheckMethod method,
    double? distanceM,
    double? accuracyM,
    ReceiptSite? site,
    ReceiptDay? day,
  }) = _CheckReceipt;
  factory CheckReceipt.fromJson(Map<String, dynamic> json) => _$CheckReceiptFromJson(json);
}
