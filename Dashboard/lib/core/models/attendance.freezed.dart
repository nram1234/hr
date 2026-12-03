// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttendanceEvent {

 String get id; String get tenantId; String get employeeId; String get kind;// in | out
 DateTime get workDate; DateTime get serverTime; DateTime? get clientTime; DateTime? get capturedOfflineAt; bool get uploadedLate; double? get accuracyM; double? get distanceM; String? get siteId;@JsonKey(unknownEnumValue: CheckMethod.gps) CheckMethod get method; bool get isMock;@JsonKey(unknownEnumValue: EventResult.rejected) EventResult get result; String? get rejectReason; String? get exceptionReason; String? get decidedBy; DateTime? get decidedAt; String? get decisionNote;
/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceEventCopyWith<AttendanceEvent> get copyWith => _$AttendanceEventCopyWithImpl<AttendanceEvent>(this as AttendanceEvent, _$identity);

  /// Serializes this AttendanceEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.workDate, workDate) || other.workDate == workDate)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.clientTime, clientTime) || other.clientTime == clientTime)&&(identical(other.capturedOfflineAt, capturedOfflineAt) || other.capturedOfflineAt == capturedOfflineAt)&&(identical(other.uploadedLate, uploadedLate) || other.uploadedLate == uploadedLate)&&(identical(other.accuracyM, accuracyM) || other.accuracyM == accuracyM)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.method, method) || other.method == method)&&(identical(other.isMock, isMock) || other.isMock == isMock)&&(identical(other.result, result) || other.result == result)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason)&&(identical(other.exceptionReason, exceptionReason) || other.exceptionReason == exceptionReason)&&(identical(other.decidedBy, decidedBy) || other.decidedBy == decidedBy)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.decisionNote, decisionNote) || other.decisionNote == decisionNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,tenantId,employeeId,kind,workDate,serverTime,clientTime,capturedOfflineAt,uploadedLate,accuracyM,distanceM,siteId,method,isMock,result,rejectReason,exceptionReason,decidedBy,decidedAt,decisionNote]);

@override
String toString() {
  return 'AttendanceEvent(id: $id, tenantId: $tenantId, employeeId: $employeeId, kind: $kind, workDate: $workDate, serverTime: $serverTime, clientTime: $clientTime, capturedOfflineAt: $capturedOfflineAt, uploadedLate: $uploadedLate, accuracyM: $accuracyM, distanceM: $distanceM, siteId: $siteId, method: $method, isMock: $isMock, result: $result, rejectReason: $rejectReason, exceptionReason: $exceptionReason, decidedBy: $decidedBy, decidedAt: $decidedAt, decisionNote: $decisionNote)';
}


}

/// @nodoc
abstract mixin class $AttendanceEventCopyWith<$Res>  {
  factory $AttendanceEventCopyWith(AttendanceEvent value, $Res Function(AttendanceEvent) _then) = _$AttendanceEventCopyWithImpl;
@useResult
$Res call({
 String id, String tenantId, String employeeId, String kind, DateTime workDate, DateTime serverTime, DateTime? clientTime, DateTime? capturedOfflineAt, bool uploadedLate, double? accuracyM, double? distanceM, String? siteId,@JsonKey(unknownEnumValue: CheckMethod.gps) CheckMethod method, bool isMock,@JsonKey(unknownEnumValue: EventResult.rejected) EventResult result, String? rejectReason, String? exceptionReason, String? decidedBy, DateTime? decidedAt, String? decisionNote
});




}
/// @nodoc
class _$AttendanceEventCopyWithImpl<$Res>
    implements $AttendanceEventCopyWith<$Res> {
  _$AttendanceEventCopyWithImpl(this._self, this._then);

  final AttendanceEvent _self;
  final $Res Function(AttendanceEvent) _then;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? employeeId = null,Object? kind = null,Object? workDate = null,Object? serverTime = null,Object? clientTime = freezed,Object? capturedOfflineAt = freezed,Object? uploadedLate = null,Object? accuracyM = freezed,Object? distanceM = freezed,Object? siteId = freezed,Object? method = null,Object? isMock = null,Object? result = null,Object? rejectReason = freezed,Object? exceptionReason = freezed,Object? decidedBy = freezed,Object? decidedAt = freezed,Object? decisionNote = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,workDate: null == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as DateTime,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,clientTime: freezed == clientTime ? _self.clientTime : clientTime // ignore: cast_nullable_to_non_nullable
as DateTime?,capturedOfflineAt: freezed == capturedOfflineAt ? _self.capturedOfflineAt : capturedOfflineAt // ignore: cast_nullable_to_non_nullable
as DateTime?,uploadedLate: null == uploadedLate ? _self.uploadedLate : uploadedLate // ignore: cast_nullable_to_non_nullable
as bool,accuracyM: freezed == accuracyM ? _self.accuracyM : accuracyM // ignore: cast_nullable_to_non_nullable
as double?,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double?,siteId: freezed == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String?,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as CheckMethod,isMock: null == isMock ? _self.isMock : isMock // ignore: cast_nullable_to_non_nullable
as bool,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as EventResult,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,exceptionReason: freezed == exceptionReason ? _self.exceptionReason : exceptionReason // ignore: cast_nullable_to_non_nullable
as String?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decisionNote: freezed == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceEvent].
extension AttendanceEventPatterns on AttendanceEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceEvent() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceEvent value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceEvent():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceEvent value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceEvent() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tenantId,  String employeeId,  String kind,  DateTime workDate,  DateTime serverTime,  DateTime? clientTime,  DateTime? capturedOfflineAt,  bool uploadedLate,  double? accuracyM,  double? distanceM,  String? siteId, @JsonKey(unknownEnumValue: CheckMethod.gps)  CheckMethod method,  bool isMock, @JsonKey(unknownEnumValue: EventResult.rejected)  EventResult result,  String? rejectReason,  String? exceptionReason,  String? decidedBy,  DateTime? decidedAt,  String? decisionNote)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceEvent() when $default != null:
return $default(_that.id,_that.tenantId,_that.employeeId,_that.kind,_that.workDate,_that.serverTime,_that.clientTime,_that.capturedOfflineAt,_that.uploadedLate,_that.accuracyM,_that.distanceM,_that.siteId,_that.method,_that.isMock,_that.result,_that.rejectReason,_that.exceptionReason,_that.decidedBy,_that.decidedAt,_that.decisionNote);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tenantId,  String employeeId,  String kind,  DateTime workDate,  DateTime serverTime,  DateTime? clientTime,  DateTime? capturedOfflineAt,  bool uploadedLate,  double? accuracyM,  double? distanceM,  String? siteId, @JsonKey(unknownEnumValue: CheckMethod.gps)  CheckMethod method,  bool isMock, @JsonKey(unknownEnumValue: EventResult.rejected)  EventResult result,  String? rejectReason,  String? exceptionReason,  String? decidedBy,  DateTime? decidedAt,  String? decisionNote)  $default,) {final _that = this;
switch (_that) {
case _AttendanceEvent():
return $default(_that.id,_that.tenantId,_that.employeeId,_that.kind,_that.workDate,_that.serverTime,_that.clientTime,_that.capturedOfflineAt,_that.uploadedLate,_that.accuracyM,_that.distanceM,_that.siteId,_that.method,_that.isMock,_that.result,_that.rejectReason,_that.exceptionReason,_that.decidedBy,_that.decidedAt,_that.decisionNote);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tenantId,  String employeeId,  String kind,  DateTime workDate,  DateTime serverTime,  DateTime? clientTime,  DateTime? capturedOfflineAt,  bool uploadedLate,  double? accuracyM,  double? distanceM,  String? siteId, @JsonKey(unknownEnumValue: CheckMethod.gps)  CheckMethod method,  bool isMock, @JsonKey(unknownEnumValue: EventResult.rejected)  EventResult result,  String? rejectReason,  String? exceptionReason,  String? decidedBy,  DateTime? decidedAt,  String? decisionNote)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceEvent() when $default != null:
return $default(_that.id,_that.tenantId,_that.employeeId,_that.kind,_that.workDate,_that.serverTime,_that.clientTime,_that.capturedOfflineAt,_that.uploadedLate,_that.accuracyM,_that.distanceM,_that.siteId,_that.method,_that.isMock,_that.result,_that.rejectReason,_that.exceptionReason,_that.decidedBy,_that.decidedAt,_that.decisionNote);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceEvent implements AttendanceEvent {
  const _AttendanceEvent({required this.id, required this.tenantId, required this.employeeId, required this.kind, required this.workDate, required this.serverTime, this.clientTime, this.capturedOfflineAt, this.uploadedLate = false, this.accuracyM, this.distanceM, this.siteId, @JsonKey(unknownEnumValue: CheckMethod.gps) this.method = CheckMethod.gps, this.isMock = false, @JsonKey(unknownEnumValue: EventResult.rejected) required this.result, this.rejectReason, this.exceptionReason, this.decidedBy, this.decidedAt, this.decisionNote});
  factory _AttendanceEvent.fromJson(Map<String, dynamic> json) => _$AttendanceEventFromJson(json);

@override final  String id;
@override final  String tenantId;
@override final  String employeeId;
@override final  String kind;
// in | out
@override final  DateTime workDate;
@override final  DateTime serverTime;
@override final  DateTime? clientTime;
@override final  DateTime? capturedOfflineAt;
@override@JsonKey() final  bool uploadedLate;
@override final  double? accuracyM;
@override final  double? distanceM;
@override final  String? siteId;
@override@JsonKey(unknownEnumValue: CheckMethod.gps) final  CheckMethod method;
@override@JsonKey() final  bool isMock;
@override@JsonKey(unknownEnumValue: EventResult.rejected) final  EventResult result;
@override final  String? rejectReason;
@override final  String? exceptionReason;
@override final  String? decidedBy;
@override final  DateTime? decidedAt;
@override final  String? decisionNote;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceEventCopyWith<_AttendanceEvent> get copyWith => __$AttendanceEventCopyWithImpl<_AttendanceEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceEventToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.workDate, workDate) || other.workDate == workDate)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.clientTime, clientTime) || other.clientTime == clientTime)&&(identical(other.capturedOfflineAt, capturedOfflineAt) || other.capturedOfflineAt == capturedOfflineAt)&&(identical(other.uploadedLate, uploadedLate) || other.uploadedLate == uploadedLate)&&(identical(other.accuracyM, accuracyM) || other.accuracyM == accuracyM)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.method, method) || other.method == method)&&(identical(other.isMock, isMock) || other.isMock == isMock)&&(identical(other.result, result) || other.result == result)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason)&&(identical(other.exceptionReason, exceptionReason) || other.exceptionReason == exceptionReason)&&(identical(other.decidedBy, decidedBy) || other.decidedBy == decidedBy)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.decisionNote, decisionNote) || other.decisionNote == decisionNote));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,tenantId,employeeId,kind,workDate,serverTime,clientTime,capturedOfflineAt,uploadedLate,accuracyM,distanceM,siteId,method,isMock,result,rejectReason,exceptionReason,decidedBy,decidedAt,decisionNote]);

@override
String toString() {
  return 'AttendanceEvent(id: $id, tenantId: $tenantId, employeeId: $employeeId, kind: $kind, workDate: $workDate, serverTime: $serverTime, clientTime: $clientTime, capturedOfflineAt: $capturedOfflineAt, uploadedLate: $uploadedLate, accuracyM: $accuracyM, distanceM: $distanceM, siteId: $siteId, method: $method, isMock: $isMock, result: $result, rejectReason: $rejectReason, exceptionReason: $exceptionReason, decidedBy: $decidedBy, decidedAt: $decidedAt, decisionNote: $decisionNote)';
}


}

/// @nodoc
abstract mixin class _$AttendanceEventCopyWith<$Res> implements $AttendanceEventCopyWith<$Res> {
  factory _$AttendanceEventCopyWith(_AttendanceEvent value, $Res Function(_AttendanceEvent) _then) = __$AttendanceEventCopyWithImpl;
@override @useResult
$Res call({
 String id, String tenantId, String employeeId, String kind, DateTime workDate, DateTime serverTime, DateTime? clientTime, DateTime? capturedOfflineAt, bool uploadedLate, double? accuracyM, double? distanceM, String? siteId,@JsonKey(unknownEnumValue: CheckMethod.gps) CheckMethod method, bool isMock,@JsonKey(unknownEnumValue: EventResult.rejected) EventResult result, String? rejectReason, String? exceptionReason, String? decidedBy, DateTime? decidedAt, String? decisionNote
});




}
/// @nodoc
class __$AttendanceEventCopyWithImpl<$Res>
    implements _$AttendanceEventCopyWith<$Res> {
  __$AttendanceEventCopyWithImpl(this._self, this._then);

  final _AttendanceEvent _self;
  final $Res Function(_AttendanceEvent) _then;

/// Create a copy of AttendanceEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? employeeId = null,Object? kind = null,Object? workDate = null,Object? serverTime = null,Object? clientTime = freezed,Object? capturedOfflineAt = freezed,Object? uploadedLate = null,Object? accuracyM = freezed,Object? distanceM = freezed,Object? siteId = freezed,Object? method = null,Object? isMock = null,Object? result = null,Object? rejectReason = freezed,Object? exceptionReason = freezed,Object? decidedBy = freezed,Object? decidedAt = freezed,Object? decisionNote = freezed,}) {
  return _then(_AttendanceEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,workDate: null == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as DateTime,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,clientTime: freezed == clientTime ? _self.clientTime : clientTime // ignore: cast_nullable_to_non_nullable
as DateTime?,capturedOfflineAt: freezed == capturedOfflineAt ? _self.capturedOfflineAt : capturedOfflineAt // ignore: cast_nullable_to_non_nullable
as DateTime?,uploadedLate: null == uploadedLate ? _self.uploadedLate : uploadedLate // ignore: cast_nullable_to_non_nullable
as bool,accuracyM: freezed == accuracyM ? _self.accuracyM : accuracyM // ignore: cast_nullable_to_non_nullable
as double?,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double?,siteId: freezed == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String?,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as CheckMethod,isMock: null == isMock ? _self.isMock : isMock // ignore: cast_nullable_to_non_nullable
as bool,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as EventResult,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,exceptionReason: freezed == exceptionReason ? _self.exceptionReason : exceptionReason // ignore: cast_nullable_to_non_nullable
as String?,decidedBy: freezed == decidedBy ? _self.decidedBy : decidedBy // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decisionNote: freezed == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AttendanceLocation {

 String get id; String get employeeId; String get kind; DateTime get workDate; DateTime get serverTime; String? get siteId;@JsonKey(unknownEnumValue: EventResult.rejected) EventResult get result; double? get distanceM; double? get accuracyM; double get lat; double get lng;
/// Create a copy of AttendanceLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceLocationCopyWith<AttendanceLocation> get copyWith => _$AttendanceLocationCopyWithImpl<AttendanceLocation>(this as AttendanceLocation, _$identity);

  /// Serializes this AttendanceLocation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceLocation&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.workDate, workDate) || other.workDate == workDate)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.result, result) || other.result == result)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.accuracyM, accuracyM) || other.accuracyM == accuracyM)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,kind,workDate,serverTime,siteId,result,distanceM,accuracyM,lat,lng);

@override
String toString() {
  return 'AttendanceLocation(id: $id, employeeId: $employeeId, kind: $kind, workDate: $workDate, serverTime: $serverTime, siteId: $siteId, result: $result, distanceM: $distanceM, accuracyM: $accuracyM, lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class $AttendanceLocationCopyWith<$Res>  {
  factory $AttendanceLocationCopyWith(AttendanceLocation value, $Res Function(AttendanceLocation) _then) = _$AttendanceLocationCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, String kind, DateTime workDate, DateTime serverTime, String? siteId,@JsonKey(unknownEnumValue: EventResult.rejected) EventResult result, double? distanceM, double? accuracyM, double lat, double lng
});




}
/// @nodoc
class _$AttendanceLocationCopyWithImpl<$Res>
    implements $AttendanceLocationCopyWith<$Res> {
  _$AttendanceLocationCopyWithImpl(this._self, this._then);

  final AttendanceLocation _self;
  final $Res Function(AttendanceLocation) _then;

/// Create a copy of AttendanceLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? kind = null,Object? workDate = null,Object? serverTime = null,Object? siteId = freezed,Object? result = null,Object? distanceM = freezed,Object? accuracyM = freezed,Object? lat = null,Object? lng = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,workDate: null == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as DateTime,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,siteId: freezed == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String?,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as EventResult,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double?,accuracyM: freezed == accuracyM ? _self.accuracyM : accuracyM // ignore: cast_nullable_to_non_nullable
as double?,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceLocation].
extension AttendanceLocationPatterns on AttendanceLocation {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceLocation() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceLocation value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceLocation():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceLocation value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceLocation() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  String kind,  DateTime workDate,  DateTime serverTime,  String? siteId, @JsonKey(unknownEnumValue: EventResult.rejected)  EventResult result,  double? distanceM,  double? accuracyM,  double lat,  double lng)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceLocation() when $default != null:
return $default(_that.id,_that.employeeId,_that.kind,_that.workDate,_that.serverTime,_that.siteId,_that.result,_that.distanceM,_that.accuracyM,_that.lat,_that.lng);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  String kind,  DateTime workDate,  DateTime serverTime,  String? siteId, @JsonKey(unknownEnumValue: EventResult.rejected)  EventResult result,  double? distanceM,  double? accuracyM,  double lat,  double lng)  $default,) {final _that = this;
switch (_that) {
case _AttendanceLocation():
return $default(_that.id,_that.employeeId,_that.kind,_that.workDate,_that.serverTime,_that.siteId,_that.result,_that.distanceM,_that.accuracyM,_that.lat,_that.lng);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  String kind,  DateTime workDate,  DateTime serverTime,  String? siteId, @JsonKey(unknownEnumValue: EventResult.rejected)  EventResult result,  double? distanceM,  double? accuracyM,  double lat,  double lng)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceLocation() when $default != null:
return $default(_that.id,_that.employeeId,_that.kind,_that.workDate,_that.serverTime,_that.siteId,_that.result,_that.distanceM,_that.accuracyM,_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceLocation implements AttendanceLocation {
  const _AttendanceLocation({required this.id, required this.employeeId, required this.kind, required this.workDate, required this.serverTime, this.siteId, @JsonKey(unknownEnumValue: EventResult.rejected) required this.result, this.distanceM, this.accuracyM, required this.lat, required this.lng});
  factory _AttendanceLocation.fromJson(Map<String, dynamic> json) => _$AttendanceLocationFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  String kind;
@override final  DateTime workDate;
@override final  DateTime serverTime;
@override final  String? siteId;
@override@JsonKey(unknownEnumValue: EventResult.rejected) final  EventResult result;
@override final  double? distanceM;
@override final  double? accuracyM;
@override final  double lat;
@override final  double lng;

/// Create a copy of AttendanceLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceLocationCopyWith<_AttendanceLocation> get copyWith => __$AttendanceLocationCopyWithImpl<_AttendanceLocation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceLocationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceLocation&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.workDate, workDate) || other.workDate == workDate)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.result, result) || other.result == result)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.accuracyM, accuracyM) || other.accuracyM == accuracyM)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,kind,workDate,serverTime,siteId,result,distanceM,accuracyM,lat,lng);

@override
String toString() {
  return 'AttendanceLocation(id: $id, employeeId: $employeeId, kind: $kind, workDate: $workDate, serverTime: $serverTime, siteId: $siteId, result: $result, distanceM: $distanceM, accuracyM: $accuracyM, lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class _$AttendanceLocationCopyWith<$Res> implements $AttendanceLocationCopyWith<$Res> {
  factory _$AttendanceLocationCopyWith(_AttendanceLocation value, $Res Function(_AttendanceLocation) _then) = __$AttendanceLocationCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, String kind, DateTime workDate, DateTime serverTime, String? siteId,@JsonKey(unknownEnumValue: EventResult.rejected) EventResult result, double? distanceM, double? accuracyM, double lat, double lng
});




}
/// @nodoc
class __$AttendanceLocationCopyWithImpl<$Res>
    implements _$AttendanceLocationCopyWith<$Res> {
  __$AttendanceLocationCopyWithImpl(this._self, this._then);

  final _AttendanceLocation _self;
  final $Res Function(_AttendanceLocation) _then;

/// Create a copy of AttendanceLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? kind = null,Object? workDate = null,Object? serverTime = null,Object? siteId = freezed,Object? result = null,Object? distanceM = freezed,Object? accuracyM = freezed,Object? lat = null,Object? lng = null,}) {
  return _then(_AttendanceLocation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,workDate: null == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as DateTime,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,siteId: freezed == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String?,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as EventResult,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double?,accuracyM: freezed == accuracyM ? _self.accuracyM : accuracyM // ignore: cast_nullable_to_non_nullable
as double?,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$AttendanceDay {

 String get id; String get employeeId; DateTime get workDate; String? get shiftId;@JsonKey(unknownEnumValue: DayStatus.pending) DayStatus get status; DateTime? get firstIn; DateTime? get lastOut; int get workedMinutes; int get lateMinutes; int get earlyLeaveMinutes; int get overtimeMinutes; int get breakMinutes; bool get autoClosed; bool get needsRegularization; String? get note;
/// Create a copy of AttendanceDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceDayCopyWith<AttendanceDay> get copyWith => _$AttendanceDayCopyWithImpl<AttendanceDay>(this as AttendanceDay, _$identity);

  /// Serializes this AttendanceDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AttendanceDay&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.workDate, workDate) || other.workDate == workDate)&&(identical(other.shiftId, shiftId) || other.shiftId == shiftId)&&(identical(other.status, status) || other.status == status)&&(identical(other.firstIn, firstIn) || other.firstIn == firstIn)&&(identical(other.lastOut, lastOut) || other.lastOut == lastOut)&&(identical(other.workedMinutes, workedMinutes) || other.workedMinutes == workedMinutes)&&(identical(other.lateMinutes, lateMinutes) || other.lateMinutes == lateMinutes)&&(identical(other.earlyLeaveMinutes, earlyLeaveMinutes) || other.earlyLeaveMinutes == earlyLeaveMinutes)&&(identical(other.overtimeMinutes, overtimeMinutes) || other.overtimeMinutes == overtimeMinutes)&&(identical(other.breakMinutes, breakMinutes) || other.breakMinutes == breakMinutes)&&(identical(other.autoClosed, autoClosed) || other.autoClosed == autoClosed)&&(identical(other.needsRegularization, needsRegularization) || other.needsRegularization == needsRegularization)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,workDate,shiftId,status,firstIn,lastOut,workedMinutes,lateMinutes,earlyLeaveMinutes,overtimeMinutes,breakMinutes,autoClosed,needsRegularization,note);

@override
String toString() {
  return 'AttendanceDay(id: $id, employeeId: $employeeId, workDate: $workDate, shiftId: $shiftId, status: $status, firstIn: $firstIn, lastOut: $lastOut, workedMinutes: $workedMinutes, lateMinutes: $lateMinutes, earlyLeaveMinutes: $earlyLeaveMinutes, overtimeMinutes: $overtimeMinutes, breakMinutes: $breakMinutes, autoClosed: $autoClosed, needsRegularization: $needsRegularization, note: $note)';
}


}

/// @nodoc
abstract mixin class $AttendanceDayCopyWith<$Res>  {
  factory $AttendanceDayCopyWith(AttendanceDay value, $Res Function(AttendanceDay) _then) = _$AttendanceDayCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, DateTime workDate, String? shiftId,@JsonKey(unknownEnumValue: DayStatus.pending) DayStatus status, DateTime? firstIn, DateTime? lastOut, int workedMinutes, int lateMinutes, int earlyLeaveMinutes, int overtimeMinutes, int breakMinutes, bool autoClosed, bool needsRegularization, String? note
});




}
/// @nodoc
class _$AttendanceDayCopyWithImpl<$Res>
    implements $AttendanceDayCopyWith<$Res> {
  _$AttendanceDayCopyWithImpl(this._self, this._then);

  final AttendanceDay _self;
  final $Res Function(AttendanceDay) _then;

/// Create a copy of AttendanceDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? workDate = null,Object? shiftId = freezed,Object? status = null,Object? firstIn = freezed,Object? lastOut = freezed,Object? workedMinutes = null,Object? lateMinutes = null,Object? earlyLeaveMinutes = null,Object? overtimeMinutes = null,Object? breakMinutes = null,Object? autoClosed = null,Object? needsRegularization = null,Object? note = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,workDate: null == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as DateTime,shiftId: freezed == shiftId ? _self.shiftId : shiftId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DayStatus,firstIn: freezed == firstIn ? _self.firstIn : firstIn // ignore: cast_nullable_to_non_nullable
as DateTime?,lastOut: freezed == lastOut ? _self.lastOut : lastOut // ignore: cast_nullable_to_non_nullable
as DateTime?,workedMinutes: null == workedMinutes ? _self.workedMinutes : workedMinutes // ignore: cast_nullable_to_non_nullable
as int,lateMinutes: null == lateMinutes ? _self.lateMinutes : lateMinutes // ignore: cast_nullable_to_non_nullable
as int,earlyLeaveMinutes: null == earlyLeaveMinutes ? _self.earlyLeaveMinutes : earlyLeaveMinutes // ignore: cast_nullable_to_non_nullable
as int,overtimeMinutes: null == overtimeMinutes ? _self.overtimeMinutes : overtimeMinutes // ignore: cast_nullable_to_non_nullable
as int,breakMinutes: null == breakMinutes ? _self.breakMinutes : breakMinutes // ignore: cast_nullable_to_non_nullable
as int,autoClosed: null == autoClosed ? _self.autoClosed : autoClosed // ignore: cast_nullable_to_non_nullable
as bool,needsRegularization: null == needsRegularization ? _self.needsRegularization : needsRegularization // ignore: cast_nullable_to_non_nullable
as bool,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AttendanceDay].
extension AttendanceDayPatterns on AttendanceDay {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AttendanceDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AttendanceDay() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AttendanceDay value)  $default,){
final _that = this;
switch (_that) {
case _AttendanceDay():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AttendanceDay value)?  $default,){
final _that = this;
switch (_that) {
case _AttendanceDay() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime workDate,  String? shiftId, @JsonKey(unknownEnumValue: DayStatus.pending)  DayStatus status,  DateTime? firstIn,  DateTime? lastOut,  int workedMinutes,  int lateMinutes,  int earlyLeaveMinutes,  int overtimeMinutes,  int breakMinutes,  bool autoClosed,  bool needsRegularization,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AttendanceDay() when $default != null:
return $default(_that.id,_that.employeeId,_that.workDate,_that.shiftId,_that.status,_that.firstIn,_that.lastOut,_that.workedMinutes,_that.lateMinutes,_that.earlyLeaveMinutes,_that.overtimeMinutes,_that.breakMinutes,_that.autoClosed,_that.needsRegularization,_that.note);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime workDate,  String? shiftId, @JsonKey(unknownEnumValue: DayStatus.pending)  DayStatus status,  DateTime? firstIn,  DateTime? lastOut,  int workedMinutes,  int lateMinutes,  int earlyLeaveMinutes,  int overtimeMinutes,  int breakMinutes,  bool autoClosed,  bool needsRegularization,  String? note)  $default,) {final _that = this;
switch (_that) {
case _AttendanceDay():
return $default(_that.id,_that.employeeId,_that.workDate,_that.shiftId,_that.status,_that.firstIn,_that.lastOut,_that.workedMinutes,_that.lateMinutes,_that.earlyLeaveMinutes,_that.overtimeMinutes,_that.breakMinutes,_that.autoClosed,_that.needsRegularization,_that.note);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  DateTime workDate,  String? shiftId, @JsonKey(unknownEnumValue: DayStatus.pending)  DayStatus status,  DateTime? firstIn,  DateTime? lastOut,  int workedMinutes,  int lateMinutes,  int earlyLeaveMinutes,  int overtimeMinutes,  int breakMinutes,  bool autoClosed,  bool needsRegularization,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _AttendanceDay() when $default != null:
return $default(_that.id,_that.employeeId,_that.workDate,_that.shiftId,_that.status,_that.firstIn,_that.lastOut,_that.workedMinutes,_that.lateMinutes,_that.earlyLeaveMinutes,_that.overtimeMinutes,_that.breakMinutes,_that.autoClosed,_that.needsRegularization,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AttendanceDay implements AttendanceDay {
  const _AttendanceDay({required this.id, required this.employeeId, required this.workDate, this.shiftId, @JsonKey(unknownEnumValue: DayStatus.pending) required this.status, this.firstIn, this.lastOut, this.workedMinutes = 0, this.lateMinutes = 0, this.earlyLeaveMinutes = 0, this.overtimeMinutes = 0, this.breakMinutes = 0, this.autoClosed = false, this.needsRegularization = false, this.note});
  factory _AttendanceDay.fromJson(Map<String, dynamic> json) => _$AttendanceDayFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  DateTime workDate;
@override final  String? shiftId;
@override@JsonKey(unknownEnumValue: DayStatus.pending) final  DayStatus status;
@override final  DateTime? firstIn;
@override final  DateTime? lastOut;
@override@JsonKey() final  int workedMinutes;
@override@JsonKey() final  int lateMinutes;
@override@JsonKey() final  int earlyLeaveMinutes;
@override@JsonKey() final  int overtimeMinutes;
@override@JsonKey() final  int breakMinutes;
@override@JsonKey() final  bool autoClosed;
@override@JsonKey() final  bool needsRegularization;
@override final  String? note;

/// Create a copy of AttendanceDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceDayCopyWith<_AttendanceDay> get copyWith => __$AttendanceDayCopyWithImpl<_AttendanceDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceDayToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AttendanceDay&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.workDate, workDate) || other.workDate == workDate)&&(identical(other.shiftId, shiftId) || other.shiftId == shiftId)&&(identical(other.status, status) || other.status == status)&&(identical(other.firstIn, firstIn) || other.firstIn == firstIn)&&(identical(other.lastOut, lastOut) || other.lastOut == lastOut)&&(identical(other.workedMinutes, workedMinutes) || other.workedMinutes == workedMinutes)&&(identical(other.lateMinutes, lateMinutes) || other.lateMinutes == lateMinutes)&&(identical(other.earlyLeaveMinutes, earlyLeaveMinutes) || other.earlyLeaveMinutes == earlyLeaveMinutes)&&(identical(other.overtimeMinutes, overtimeMinutes) || other.overtimeMinutes == overtimeMinutes)&&(identical(other.breakMinutes, breakMinutes) || other.breakMinutes == breakMinutes)&&(identical(other.autoClosed, autoClosed) || other.autoClosed == autoClosed)&&(identical(other.needsRegularization, needsRegularization) || other.needsRegularization == needsRegularization)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,workDate,shiftId,status,firstIn,lastOut,workedMinutes,lateMinutes,earlyLeaveMinutes,overtimeMinutes,breakMinutes,autoClosed,needsRegularization,note);

@override
String toString() {
  return 'AttendanceDay(id: $id, employeeId: $employeeId, workDate: $workDate, shiftId: $shiftId, status: $status, firstIn: $firstIn, lastOut: $lastOut, workedMinutes: $workedMinutes, lateMinutes: $lateMinutes, earlyLeaveMinutes: $earlyLeaveMinutes, overtimeMinutes: $overtimeMinutes, breakMinutes: $breakMinutes, autoClosed: $autoClosed, needsRegularization: $needsRegularization, note: $note)';
}


}

/// @nodoc
abstract mixin class _$AttendanceDayCopyWith<$Res> implements $AttendanceDayCopyWith<$Res> {
  factory _$AttendanceDayCopyWith(_AttendanceDay value, $Res Function(_AttendanceDay) _then) = __$AttendanceDayCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, DateTime workDate, String? shiftId,@JsonKey(unknownEnumValue: DayStatus.pending) DayStatus status, DateTime? firstIn, DateTime? lastOut, int workedMinutes, int lateMinutes, int earlyLeaveMinutes, int overtimeMinutes, int breakMinutes, bool autoClosed, bool needsRegularization, String? note
});




}
/// @nodoc
class __$AttendanceDayCopyWithImpl<$Res>
    implements _$AttendanceDayCopyWith<$Res> {
  __$AttendanceDayCopyWithImpl(this._self, this._then);

  final _AttendanceDay _self;
  final $Res Function(_AttendanceDay) _then;

/// Create a copy of AttendanceDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? workDate = null,Object? shiftId = freezed,Object? status = null,Object? firstIn = freezed,Object? lastOut = freezed,Object? workedMinutes = null,Object? lateMinutes = null,Object? earlyLeaveMinutes = null,Object? overtimeMinutes = null,Object? breakMinutes = null,Object? autoClosed = null,Object? needsRegularization = null,Object? note = freezed,}) {
  return _then(_AttendanceDay(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,workDate: null == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as DateTime,shiftId: freezed == shiftId ? _self.shiftId : shiftId // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DayStatus,firstIn: freezed == firstIn ? _self.firstIn : firstIn // ignore: cast_nullable_to_non_nullable
as DateTime?,lastOut: freezed == lastOut ? _self.lastOut : lastOut // ignore: cast_nullable_to_non_nullable
as DateTime?,workedMinutes: null == workedMinutes ? _self.workedMinutes : workedMinutes // ignore: cast_nullable_to_non_nullable
as int,lateMinutes: null == lateMinutes ? _self.lateMinutes : lateMinutes // ignore: cast_nullable_to_non_nullable
as int,earlyLeaveMinutes: null == earlyLeaveMinutes ? _self.earlyLeaveMinutes : earlyLeaveMinutes // ignore: cast_nullable_to_non_nullable
as int,overtimeMinutes: null == overtimeMinutes ? _self.overtimeMinutes : overtimeMinutes // ignore: cast_nullable_to_non_nullable
as int,breakMinutes: null == breakMinutes ? _self.breakMinutes : breakMinutes // ignore: cast_nullable_to_non_nullable
as int,autoClosed: null == autoClosed ? _self.autoClosed : autoClosed // ignore: cast_nullable_to_non_nullable
as bool,needsRegularization: null == needsRegularization ? _self.needsRegularization : needsRegularization // ignore: cast_nullable_to_non_nullable
as bool,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Regularization {

 String get id; String get employeeId; DateTime get workDate; DateTime? get requestedIn; DateTime? get requestedOut; String get reason;@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus get status; String? get approverId; DateTime? get decidedAt; String? get note; DateTime? get createdAt;
/// Create a copy of Regularization
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegularizationCopyWith<Regularization> get copyWith => _$RegularizationCopyWithImpl<Regularization>(this as Regularization, _$identity);

  /// Serializes this Regularization to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Regularization&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.workDate, workDate) || other.workDate == workDate)&&(identical(other.requestedIn, requestedIn) || other.requestedIn == requestedIn)&&(identical(other.requestedOut, requestedOut) || other.requestedOut == requestedOut)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.status, status) || other.status == status)&&(identical(other.approverId, approverId) || other.approverId == approverId)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,workDate,requestedIn,requestedOut,reason,status,approverId,decidedAt,note,createdAt);

@override
String toString() {
  return 'Regularization(id: $id, employeeId: $employeeId, workDate: $workDate, requestedIn: $requestedIn, requestedOut: $requestedOut, reason: $reason, status: $status, approverId: $approverId, decidedAt: $decidedAt, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $RegularizationCopyWith<$Res>  {
  factory $RegularizationCopyWith(Regularization value, $Res Function(Regularization) _then) = _$RegularizationCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, DateTime workDate, DateTime? requestedIn, DateTime? requestedOut, String reason,@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus status, String? approverId, DateTime? decidedAt, String? note, DateTime? createdAt
});




}
/// @nodoc
class _$RegularizationCopyWithImpl<$Res>
    implements $RegularizationCopyWith<$Res> {
  _$RegularizationCopyWithImpl(this._self, this._then);

  final Regularization _self;
  final $Res Function(Regularization) _then;

/// Create a copy of Regularization
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? workDate = null,Object? requestedIn = freezed,Object? requestedOut = freezed,Object? reason = null,Object? status = null,Object? approverId = freezed,Object? decidedAt = freezed,Object? note = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,workDate: null == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as DateTime,requestedIn: freezed == requestedIn ? _self.requestedIn : requestedIn // ignore: cast_nullable_to_non_nullable
as DateTime?,requestedOut: freezed == requestedOut ? _self.requestedOut : requestedOut // ignore: cast_nullable_to_non_nullable
as DateTime?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,approverId: freezed == approverId ? _self.approverId : approverId // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Regularization].
extension RegularizationPatterns on Regularization {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Regularization value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Regularization() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Regularization value)  $default,){
final _that = this;
switch (_that) {
case _Regularization():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Regularization value)?  $default,){
final _that = this;
switch (_that) {
case _Regularization() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime workDate,  DateTime? requestedIn,  DateTime? requestedOut,  String reason, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status,  String? approverId,  DateTime? decidedAt,  String? note,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Regularization() when $default != null:
return $default(_that.id,_that.employeeId,_that.workDate,_that.requestedIn,_that.requestedOut,_that.reason,_that.status,_that.approverId,_that.decidedAt,_that.note,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  DateTime workDate,  DateTime? requestedIn,  DateTime? requestedOut,  String reason, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status,  String? approverId,  DateTime? decidedAt,  String? note,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _Regularization():
return $default(_that.id,_that.employeeId,_that.workDate,_that.requestedIn,_that.requestedOut,_that.reason,_that.status,_that.approverId,_that.decidedAt,_that.note,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  DateTime workDate,  DateTime? requestedIn,  DateTime? requestedOut,  String reason, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status,  String? approverId,  DateTime? decidedAt,  String? note,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _Regularization() when $default != null:
return $default(_that.id,_that.employeeId,_that.workDate,_that.requestedIn,_that.requestedOut,_that.reason,_that.status,_that.approverId,_that.decidedAt,_that.note,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Regularization implements Regularization {
  const _Regularization({required this.id, required this.employeeId, required this.workDate, this.requestedIn, this.requestedOut, required this.reason, @JsonKey(unknownEnumValue: RequestStatus.pendingManager) required this.status, this.approverId, this.decidedAt, this.note, this.createdAt});
  factory _Regularization.fromJson(Map<String, dynamic> json) => _$RegularizationFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  DateTime workDate;
@override final  DateTime? requestedIn;
@override final  DateTime? requestedOut;
@override final  String reason;
@override@JsonKey(unknownEnumValue: RequestStatus.pendingManager) final  RequestStatus status;
@override final  String? approverId;
@override final  DateTime? decidedAt;
@override final  String? note;
@override final  DateTime? createdAt;

/// Create a copy of Regularization
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegularizationCopyWith<_Regularization> get copyWith => __$RegularizationCopyWithImpl<_Regularization>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegularizationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Regularization&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.workDate, workDate) || other.workDate == workDate)&&(identical(other.requestedIn, requestedIn) || other.requestedIn == requestedIn)&&(identical(other.requestedOut, requestedOut) || other.requestedOut == requestedOut)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.status, status) || other.status == status)&&(identical(other.approverId, approverId) || other.approverId == approverId)&&(identical(other.decidedAt, decidedAt) || other.decidedAt == decidedAt)&&(identical(other.note, note) || other.note == note)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,workDate,requestedIn,requestedOut,reason,status,approverId,decidedAt,note,createdAt);

@override
String toString() {
  return 'Regularization(id: $id, employeeId: $employeeId, workDate: $workDate, requestedIn: $requestedIn, requestedOut: $requestedOut, reason: $reason, status: $status, approverId: $approverId, decidedAt: $decidedAt, note: $note, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$RegularizationCopyWith<$Res> implements $RegularizationCopyWith<$Res> {
  factory _$RegularizationCopyWith(_Regularization value, $Res Function(_Regularization) _then) = __$RegularizationCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, DateTime workDate, DateTime? requestedIn, DateTime? requestedOut, String reason,@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus status, String? approverId, DateTime? decidedAt, String? note, DateTime? createdAt
});




}
/// @nodoc
class __$RegularizationCopyWithImpl<$Res>
    implements _$RegularizationCopyWith<$Res> {
  __$RegularizationCopyWithImpl(this._self, this._then);

  final _Regularization _self;
  final $Res Function(_Regularization) _then;

/// Create a copy of Regularization
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? workDate = null,Object? requestedIn = freezed,Object? requestedOut = freezed,Object? reason = null,Object? status = null,Object? approverId = freezed,Object? decidedAt = freezed,Object? note = freezed,Object? createdAt = freezed,}) {
  return _then(_Regularization(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,workDate: null == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as DateTime,requestedIn: freezed == requestedIn ? _self.requestedIn : requestedIn // ignore: cast_nullable_to_non_nullable
as DateTime?,requestedOut: freezed == requestedOut ? _self.requestedOut : requestedOut // ignore: cast_nullable_to_non_nullable
as DateTime?,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,approverId: freezed == approverId ? _self.approverId : approverId // ignore: cast_nullable_to_non_nullable
as String?,decidedAt: freezed == decidedAt ? _self.decidedAt : decidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ReceiptSite {

 String get id; String get nameAr; String? get nameEn; int? get radiusM;
/// Create a copy of ReceiptSite
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceiptSiteCopyWith<ReceiptSite> get copyWith => _$ReceiptSiteCopyWithImpl<ReceiptSite>(this as ReceiptSite, _$identity);

  /// Serializes this ReceiptSite to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceiptSite&&(identical(other.id, id) || other.id == id)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.radiusM, radiusM) || other.radiusM == radiusM));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameAr,nameEn,radiusM);

@override
String toString() {
  return 'ReceiptSite(id: $id, nameAr: $nameAr, nameEn: $nameEn, radiusM: $radiusM)';
}


}

/// @nodoc
abstract mixin class $ReceiptSiteCopyWith<$Res>  {
  factory $ReceiptSiteCopyWith(ReceiptSite value, $Res Function(ReceiptSite) _then) = _$ReceiptSiteCopyWithImpl;
@useResult
$Res call({
 String id, String nameAr, String? nameEn, int? radiusM
});




}
/// @nodoc
class _$ReceiptSiteCopyWithImpl<$Res>
    implements $ReceiptSiteCopyWith<$Res> {
  _$ReceiptSiteCopyWithImpl(this._self, this._then);

  final ReceiptSite _self;
  final $Res Function(ReceiptSite) _then;

/// Create a copy of ReceiptSite
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nameAr = null,Object? nameEn = freezed,Object? radiusM = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,radiusM: freezed == radiusM ? _self.radiusM : radiusM // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ReceiptSite].
extension ReceiptSitePatterns on ReceiptSite {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReceiptSite value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReceiptSite() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReceiptSite value)  $default,){
final _that = this;
switch (_that) {
case _ReceiptSite():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReceiptSite value)?  $default,){
final _that = this;
switch (_that) {
case _ReceiptSite() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nameAr,  String? nameEn,  int? radiusM)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReceiptSite() when $default != null:
return $default(_that.id,_that.nameAr,_that.nameEn,_that.radiusM);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nameAr,  String? nameEn,  int? radiusM)  $default,) {final _that = this;
switch (_that) {
case _ReceiptSite():
return $default(_that.id,_that.nameAr,_that.nameEn,_that.radiusM);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nameAr,  String? nameEn,  int? radiusM)?  $default,) {final _that = this;
switch (_that) {
case _ReceiptSite() when $default != null:
return $default(_that.id,_that.nameAr,_that.nameEn,_that.radiusM);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReceiptSite implements ReceiptSite {
  const _ReceiptSite({required this.id, required this.nameAr, this.nameEn, this.radiusM});
  factory _ReceiptSite.fromJson(Map<String, dynamic> json) => _$ReceiptSiteFromJson(json);

@override final  String id;
@override final  String nameAr;
@override final  String? nameEn;
@override final  int? radiusM;

/// Create a copy of ReceiptSite
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceiptSiteCopyWith<_ReceiptSite> get copyWith => __$ReceiptSiteCopyWithImpl<_ReceiptSite>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReceiptSiteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceiptSite&&(identical(other.id, id) || other.id == id)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.radiusM, radiusM) || other.radiusM == radiusM));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,nameAr,nameEn,radiusM);

@override
String toString() {
  return 'ReceiptSite(id: $id, nameAr: $nameAr, nameEn: $nameEn, radiusM: $radiusM)';
}


}

/// @nodoc
abstract mixin class _$ReceiptSiteCopyWith<$Res> implements $ReceiptSiteCopyWith<$Res> {
  factory _$ReceiptSiteCopyWith(_ReceiptSite value, $Res Function(_ReceiptSite) _then) = __$ReceiptSiteCopyWithImpl;
@override @useResult
$Res call({
 String id, String nameAr, String? nameEn, int? radiusM
});




}
/// @nodoc
class __$ReceiptSiteCopyWithImpl<$Res>
    implements _$ReceiptSiteCopyWith<$Res> {
  __$ReceiptSiteCopyWithImpl(this._self, this._then);

  final _ReceiptSite _self;
  final $Res Function(_ReceiptSite) _then;

/// Create a copy of ReceiptSite
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nameAr = null,Object? nameEn = freezed,Object? radiusM = freezed,}) {
  return _then(_ReceiptSite(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,radiusM: freezed == radiusM ? _self.radiusM : radiusM // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ReceiptDay {

@JsonKey(unknownEnumValue: DayStatus.pending) DayStatus get status; DateTime? get firstIn; DateTime? get lastOut; int get lateMinutes; int get workedMinutes; int get earlyLeaveMinutes; int get overtimeMinutes;
/// Create a copy of ReceiptDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReceiptDayCopyWith<ReceiptDay> get copyWith => _$ReceiptDayCopyWithImpl<ReceiptDay>(this as ReceiptDay, _$identity);

  /// Serializes this ReceiptDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReceiptDay&&(identical(other.status, status) || other.status == status)&&(identical(other.firstIn, firstIn) || other.firstIn == firstIn)&&(identical(other.lastOut, lastOut) || other.lastOut == lastOut)&&(identical(other.lateMinutes, lateMinutes) || other.lateMinutes == lateMinutes)&&(identical(other.workedMinutes, workedMinutes) || other.workedMinutes == workedMinutes)&&(identical(other.earlyLeaveMinutes, earlyLeaveMinutes) || other.earlyLeaveMinutes == earlyLeaveMinutes)&&(identical(other.overtimeMinutes, overtimeMinutes) || other.overtimeMinutes == overtimeMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,firstIn,lastOut,lateMinutes,workedMinutes,earlyLeaveMinutes,overtimeMinutes);

@override
String toString() {
  return 'ReceiptDay(status: $status, firstIn: $firstIn, lastOut: $lastOut, lateMinutes: $lateMinutes, workedMinutes: $workedMinutes, earlyLeaveMinutes: $earlyLeaveMinutes, overtimeMinutes: $overtimeMinutes)';
}


}

/// @nodoc
abstract mixin class $ReceiptDayCopyWith<$Res>  {
  factory $ReceiptDayCopyWith(ReceiptDay value, $Res Function(ReceiptDay) _then) = _$ReceiptDayCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: DayStatus.pending) DayStatus status, DateTime? firstIn, DateTime? lastOut, int lateMinutes, int workedMinutes, int earlyLeaveMinutes, int overtimeMinutes
});




}
/// @nodoc
class _$ReceiptDayCopyWithImpl<$Res>
    implements $ReceiptDayCopyWith<$Res> {
  _$ReceiptDayCopyWithImpl(this._self, this._then);

  final ReceiptDay _self;
  final $Res Function(ReceiptDay) _then;

/// Create a copy of ReceiptDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? firstIn = freezed,Object? lastOut = freezed,Object? lateMinutes = null,Object? workedMinutes = null,Object? earlyLeaveMinutes = null,Object? overtimeMinutes = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DayStatus,firstIn: freezed == firstIn ? _self.firstIn : firstIn // ignore: cast_nullable_to_non_nullable
as DateTime?,lastOut: freezed == lastOut ? _self.lastOut : lastOut // ignore: cast_nullable_to_non_nullable
as DateTime?,lateMinutes: null == lateMinutes ? _self.lateMinutes : lateMinutes // ignore: cast_nullable_to_non_nullable
as int,workedMinutes: null == workedMinutes ? _self.workedMinutes : workedMinutes // ignore: cast_nullable_to_non_nullable
as int,earlyLeaveMinutes: null == earlyLeaveMinutes ? _self.earlyLeaveMinutes : earlyLeaveMinutes // ignore: cast_nullable_to_non_nullable
as int,overtimeMinutes: null == overtimeMinutes ? _self.overtimeMinutes : overtimeMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ReceiptDay].
extension ReceiptDayPatterns on ReceiptDay {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReceiptDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReceiptDay() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReceiptDay value)  $default,){
final _that = this;
switch (_that) {
case _ReceiptDay():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReceiptDay value)?  $default,){
final _that = this;
switch (_that) {
case _ReceiptDay() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: DayStatus.pending)  DayStatus status,  DateTime? firstIn,  DateTime? lastOut,  int lateMinutes,  int workedMinutes,  int earlyLeaveMinutes,  int overtimeMinutes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReceiptDay() when $default != null:
return $default(_that.status,_that.firstIn,_that.lastOut,_that.lateMinutes,_that.workedMinutes,_that.earlyLeaveMinutes,_that.overtimeMinutes);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: DayStatus.pending)  DayStatus status,  DateTime? firstIn,  DateTime? lastOut,  int lateMinutes,  int workedMinutes,  int earlyLeaveMinutes,  int overtimeMinutes)  $default,) {final _that = this;
switch (_that) {
case _ReceiptDay():
return $default(_that.status,_that.firstIn,_that.lastOut,_that.lateMinutes,_that.workedMinutes,_that.earlyLeaveMinutes,_that.overtimeMinutes);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: DayStatus.pending)  DayStatus status,  DateTime? firstIn,  DateTime? lastOut,  int lateMinutes,  int workedMinutes,  int earlyLeaveMinutes,  int overtimeMinutes)?  $default,) {final _that = this;
switch (_that) {
case _ReceiptDay() when $default != null:
return $default(_that.status,_that.firstIn,_that.lastOut,_that.lateMinutes,_that.workedMinutes,_that.earlyLeaveMinutes,_that.overtimeMinutes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReceiptDay implements ReceiptDay {
  const _ReceiptDay({@JsonKey(unknownEnumValue: DayStatus.pending) required this.status, this.firstIn, this.lastOut, this.lateMinutes = 0, this.workedMinutes = 0, this.earlyLeaveMinutes = 0, this.overtimeMinutes = 0});
  factory _ReceiptDay.fromJson(Map<String, dynamic> json) => _$ReceiptDayFromJson(json);

@override@JsonKey(unknownEnumValue: DayStatus.pending) final  DayStatus status;
@override final  DateTime? firstIn;
@override final  DateTime? lastOut;
@override@JsonKey() final  int lateMinutes;
@override@JsonKey() final  int workedMinutes;
@override@JsonKey() final  int earlyLeaveMinutes;
@override@JsonKey() final  int overtimeMinutes;

/// Create a copy of ReceiptDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceiptDayCopyWith<_ReceiptDay> get copyWith => __$ReceiptDayCopyWithImpl<_ReceiptDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReceiptDayToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceiptDay&&(identical(other.status, status) || other.status == status)&&(identical(other.firstIn, firstIn) || other.firstIn == firstIn)&&(identical(other.lastOut, lastOut) || other.lastOut == lastOut)&&(identical(other.lateMinutes, lateMinutes) || other.lateMinutes == lateMinutes)&&(identical(other.workedMinutes, workedMinutes) || other.workedMinutes == workedMinutes)&&(identical(other.earlyLeaveMinutes, earlyLeaveMinutes) || other.earlyLeaveMinutes == earlyLeaveMinutes)&&(identical(other.overtimeMinutes, overtimeMinutes) || other.overtimeMinutes == overtimeMinutes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,firstIn,lastOut,lateMinutes,workedMinutes,earlyLeaveMinutes,overtimeMinutes);

@override
String toString() {
  return 'ReceiptDay(status: $status, firstIn: $firstIn, lastOut: $lastOut, lateMinutes: $lateMinutes, workedMinutes: $workedMinutes, earlyLeaveMinutes: $earlyLeaveMinutes, overtimeMinutes: $overtimeMinutes)';
}


}

/// @nodoc
abstract mixin class _$ReceiptDayCopyWith<$Res> implements $ReceiptDayCopyWith<$Res> {
  factory _$ReceiptDayCopyWith(_ReceiptDay value, $Res Function(_ReceiptDay) _then) = __$ReceiptDayCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: DayStatus.pending) DayStatus status, DateTime? firstIn, DateTime? lastOut, int lateMinutes, int workedMinutes, int earlyLeaveMinutes, int overtimeMinutes
});




}
/// @nodoc
class __$ReceiptDayCopyWithImpl<$Res>
    implements _$ReceiptDayCopyWith<$Res> {
  __$ReceiptDayCopyWithImpl(this._self, this._then);

  final _ReceiptDay _self;
  final $Res Function(_ReceiptDay) _then;

/// Create a copy of ReceiptDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? firstIn = freezed,Object? lastOut = freezed,Object? lateMinutes = null,Object? workedMinutes = null,Object? earlyLeaveMinutes = null,Object? overtimeMinutes = null,}) {
  return _then(_ReceiptDay(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DayStatus,firstIn: freezed == firstIn ? _self.firstIn : firstIn // ignore: cast_nullable_to_non_nullable
as DateTime?,lastOut: freezed == lastOut ? _self.lastOut : lastOut // ignore: cast_nullable_to_non_nullable
as DateTime?,lateMinutes: null == lateMinutes ? _self.lateMinutes : lateMinutes // ignore: cast_nullable_to_non_nullable
as int,workedMinutes: null == workedMinutes ? _self.workedMinutes : workedMinutes // ignore: cast_nullable_to_non_nullable
as int,earlyLeaveMinutes: null == earlyLeaveMinutes ? _self.earlyLeaveMinutes : earlyLeaveMinutes // ignore: cast_nullable_to_non_nullable
as int,overtimeMinutes: null == overtimeMinutes ? _self.overtimeMinutes : overtimeMinutes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CheckReceipt {

 String get eventId; String get kind;@JsonKey(unknownEnumValue: EventResult.rejected) EventResult get result; String? get rejectReason; DateTime get serverTime; DateTime get effectiveTime; DateTime get workDate; bool get uploadedLate;@JsonKey(unknownEnumValue: CheckMethod.gps) CheckMethod get method; double? get distanceM; double? get accuracyM; ReceiptSite? get site; ReceiptDay? get day;
/// Create a copy of CheckReceipt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CheckReceiptCopyWith<CheckReceipt> get copyWith => _$CheckReceiptCopyWithImpl<CheckReceipt>(this as CheckReceipt, _$identity);

  /// Serializes this CheckReceipt to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CheckReceipt&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.result, result) || other.result == result)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.effectiveTime, effectiveTime) || other.effectiveTime == effectiveTime)&&(identical(other.workDate, workDate) || other.workDate == workDate)&&(identical(other.uploadedLate, uploadedLate) || other.uploadedLate == uploadedLate)&&(identical(other.method, method) || other.method == method)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.accuracyM, accuracyM) || other.accuracyM == accuracyM)&&(identical(other.site, site) || other.site == site)&&(identical(other.day, day) || other.day == day));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,kind,result,rejectReason,serverTime,effectiveTime,workDate,uploadedLate,method,distanceM,accuracyM,site,day);

@override
String toString() {
  return 'CheckReceipt(eventId: $eventId, kind: $kind, result: $result, rejectReason: $rejectReason, serverTime: $serverTime, effectiveTime: $effectiveTime, workDate: $workDate, uploadedLate: $uploadedLate, method: $method, distanceM: $distanceM, accuracyM: $accuracyM, site: $site, day: $day)';
}


}

/// @nodoc
abstract mixin class $CheckReceiptCopyWith<$Res>  {
  factory $CheckReceiptCopyWith(CheckReceipt value, $Res Function(CheckReceipt) _then) = _$CheckReceiptCopyWithImpl;
@useResult
$Res call({
 String eventId, String kind,@JsonKey(unknownEnumValue: EventResult.rejected) EventResult result, String? rejectReason, DateTime serverTime, DateTime effectiveTime, DateTime workDate, bool uploadedLate,@JsonKey(unknownEnumValue: CheckMethod.gps) CheckMethod method, double? distanceM, double? accuracyM, ReceiptSite? site, ReceiptDay? day
});


$ReceiptSiteCopyWith<$Res>? get site;$ReceiptDayCopyWith<$Res>? get day;

}
/// @nodoc
class _$CheckReceiptCopyWithImpl<$Res>
    implements $CheckReceiptCopyWith<$Res> {
  _$CheckReceiptCopyWithImpl(this._self, this._then);

  final CheckReceipt _self;
  final $Res Function(CheckReceipt) _then;

/// Create a copy of CheckReceipt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? kind = null,Object? result = null,Object? rejectReason = freezed,Object? serverTime = null,Object? effectiveTime = null,Object? workDate = null,Object? uploadedLate = null,Object? method = null,Object? distanceM = freezed,Object? accuracyM = freezed,Object? site = freezed,Object? day = freezed,}) {
  return _then(_self.copyWith(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as EventResult,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,effectiveTime: null == effectiveTime ? _self.effectiveTime : effectiveTime // ignore: cast_nullable_to_non_nullable
as DateTime,workDate: null == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as DateTime,uploadedLate: null == uploadedLate ? _self.uploadedLate : uploadedLate // ignore: cast_nullable_to_non_nullable
as bool,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as CheckMethod,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double?,accuracyM: freezed == accuracyM ? _self.accuracyM : accuracyM // ignore: cast_nullable_to_non_nullable
as double?,site: freezed == site ? _self.site : site // ignore: cast_nullable_to_non_nullable
as ReceiptSite?,day: freezed == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as ReceiptDay?,
  ));
}
/// Create a copy of CheckReceipt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReceiptSiteCopyWith<$Res>? get site {
    if (_self.site == null) {
    return null;
  }

  return $ReceiptSiteCopyWith<$Res>(_self.site!, (value) {
    return _then(_self.copyWith(site: value));
  });
}/// Create a copy of CheckReceipt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReceiptDayCopyWith<$Res>? get day {
    if (_self.day == null) {
    return null;
  }

  return $ReceiptDayCopyWith<$Res>(_self.day!, (value) {
    return _then(_self.copyWith(day: value));
  });
}
}


/// Adds pattern-matching-related methods to [CheckReceipt].
extension CheckReceiptPatterns on CheckReceipt {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CheckReceipt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CheckReceipt() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CheckReceipt value)  $default,){
final _that = this;
switch (_that) {
case _CheckReceipt():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CheckReceipt value)?  $default,){
final _that = this;
switch (_that) {
case _CheckReceipt() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  String kind, @JsonKey(unknownEnumValue: EventResult.rejected)  EventResult result,  String? rejectReason,  DateTime serverTime,  DateTime effectiveTime,  DateTime workDate,  bool uploadedLate, @JsonKey(unknownEnumValue: CheckMethod.gps)  CheckMethod method,  double? distanceM,  double? accuracyM,  ReceiptSite? site,  ReceiptDay? day)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CheckReceipt() when $default != null:
return $default(_that.eventId,_that.kind,_that.result,_that.rejectReason,_that.serverTime,_that.effectiveTime,_that.workDate,_that.uploadedLate,_that.method,_that.distanceM,_that.accuracyM,_that.site,_that.day);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  String kind, @JsonKey(unknownEnumValue: EventResult.rejected)  EventResult result,  String? rejectReason,  DateTime serverTime,  DateTime effectiveTime,  DateTime workDate,  bool uploadedLate, @JsonKey(unknownEnumValue: CheckMethod.gps)  CheckMethod method,  double? distanceM,  double? accuracyM,  ReceiptSite? site,  ReceiptDay? day)  $default,) {final _that = this;
switch (_that) {
case _CheckReceipt():
return $default(_that.eventId,_that.kind,_that.result,_that.rejectReason,_that.serverTime,_that.effectiveTime,_that.workDate,_that.uploadedLate,_that.method,_that.distanceM,_that.accuracyM,_that.site,_that.day);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  String kind, @JsonKey(unknownEnumValue: EventResult.rejected)  EventResult result,  String? rejectReason,  DateTime serverTime,  DateTime effectiveTime,  DateTime workDate,  bool uploadedLate, @JsonKey(unknownEnumValue: CheckMethod.gps)  CheckMethod method,  double? distanceM,  double? accuracyM,  ReceiptSite? site,  ReceiptDay? day)?  $default,) {final _that = this;
switch (_that) {
case _CheckReceipt() when $default != null:
return $default(_that.eventId,_that.kind,_that.result,_that.rejectReason,_that.serverTime,_that.effectiveTime,_that.workDate,_that.uploadedLate,_that.method,_that.distanceM,_that.accuracyM,_that.site,_that.day);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CheckReceipt implements CheckReceipt {
  const _CheckReceipt({required this.eventId, required this.kind, @JsonKey(unknownEnumValue: EventResult.rejected) required this.result, this.rejectReason, required this.serverTime, required this.effectiveTime, required this.workDate, this.uploadedLate = false, @JsonKey(unknownEnumValue: CheckMethod.gps) this.method = CheckMethod.gps, this.distanceM, this.accuracyM, this.site, this.day});
  factory _CheckReceipt.fromJson(Map<String, dynamic> json) => _$CheckReceiptFromJson(json);

@override final  String eventId;
@override final  String kind;
@override@JsonKey(unknownEnumValue: EventResult.rejected) final  EventResult result;
@override final  String? rejectReason;
@override final  DateTime serverTime;
@override final  DateTime effectiveTime;
@override final  DateTime workDate;
@override@JsonKey() final  bool uploadedLate;
@override@JsonKey(unknownEnumValue: CheckMethod.gps) final  CheckMethod method;
@override final  double? distanceM;
@override final  double? accuracyM;
@override final  ReceiptSite? site;
@override final  ReceiptDay? day;

/// Create a copy of CheckReceipt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CheckReceiptCopyWith<_CheckReceipt> get copyWith => __$CheckReceiptCopyWithImpl<_CheckReceipt>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CheckReceiptToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckReceipt&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.result, result) || other.result == result)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason)&&(identical(other.serverTime, serverTime) || other.serverTime == serverTime)&&(identical(other.effectiveTime, effectiveTime) || other.effectiveTime == effectiveTime)&&(identical(other.workDate, workDate) || other.workDate == workDate)&&(identical(other.uploadedLate, uploadedLate) || other.uploadedLate == uploadedLate)&&(identical(other.method, method) || other.method == method)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.accuracyM, accuracyM) || other.accuracyM == accuracyM)&&(identical(other.site, site) || other.site == site)&&(identical(other.day, day) || other.day == day));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,eventId,kind,result,rejectReason,serverTime,effectiveTime,workDate,uploadedLate,method,distanceM,accuracyM,site,day);

@override
String toString() {
  return 'CheckReceipt(eventId: $eventId, kind: $kind, result: $result, rejectReason: $rejectReason, serverTime: $serverTime, effectiveTime: $effectiveTime, workDate: $workDate, uploadedLate: $uploadedLate, method: $method, distanceM: $distanceM, accuracyM: $accuracyM, site: $site, day: $day)';
}


}

/// @nodoc
abstract mixin class _$CheckReceiptCopyWith<$Res> implements $CheckReceiptCopyWith<$Res> {
  factory _$CheckReceiptCopyWith(_CheckReceipt value, $Res Function(_CheckReceipt) _then) = __$CheckReceiptCopyWithImpl;
@override @useResult
$Res call({
 String eventId, String kind,@JsonKey(unknownEnumValue: EventResult.rejected) EventResult result, String? rejectReason, DateTime serverTime, DateTime effectiveTime, DateTime workDate, bool uploadedLate,@JsonKey(unknownEnumValue: CheckMethod.gps) CheckMethod method, double? distanceM, double? accuracyM, ReceiptSite? site, ReceiptDay? day
});


@override $ReceiptSiteCopyWith<$Res>? get site;@override $ReceiptDayCopyWith<$Res>? get day;

}
/// @nodoc
class __$CheckReceiptCopyWithImpl<$Res>
    implements _$CheckReceiptCopyWith<$Res> {
  __$CheckReceiptCopyWithImpl(this._self, this._then);

  final _CheckReceipt _self;
  final $Res Function(_CheckReceipt) _then;

/// Create a copy of CheckReceipt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? kind = null,Object? result = null,Object? rejectReason = freezed,Object? serverTime = null,Object? effectiveTime = null,Object? workDate = null,Object? uploadedLate = null,Object? method = null,Object? distanceM = freezed,Object? accuracyM = freezed,Object? site = freezed,Object? day = freezed,}) {
  return _then(_CheckReceipt(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as EventResult,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,serverTime: null == serverTime ? _self.serverTime : serverTime // ignore: cast_nullable_to_non_nullable
as DateTime,effectiveTime: null == effectiveTime ? _self.effectiveTime : effectiveTime // ignore: cast_nullable_to_non_nullable
as DateTime,workDate: null == workDate ? _self.workDate : workDate // ignore: cast_nullable_to_non_nullable
as DateTime,uploadedLate: null == uploadedLate ? _self.uploadedLate : uploadedLate // ignore: cast_nullable_to_non_nullable
as bool,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as CheckMethod,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double?,accuracyM: freezed == accuracyM ? _self.accuracyM : accuracyM // ignore: cast_nullable_to_non_nullable
as double?,site: freezed == site ? _self.site : site // ignore: cast_nullable_to_non_nullable
as ReceiptSite?,day: freezed == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as ReceiptDay?,
  ));
}

/// Create a copy of CheckReceipt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReceiptSiteCopyWith<$Res>? get site {
    if (_self.site == null) {
    return null;
  }

  return $ReceiptSiteCopyWith<$Res>(_self.site!, (value) {
    return _then(_self.copyWith(site: value));
  });
}/// Create a copy of CheckReceipt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReceiptDayCopyWith<$Res>? get day {
    if (_self.day == null) {
    return null;
  }

  return $ReceiptDayCopyWith<$Res>(_self.day!, (value) {
    return _then(_self.copyWith(day: value));
  });
}
}

// dart format on
