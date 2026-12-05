// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PendingApprovals {

 int get leaves; int? get leavesWaitingHr; int get regularizations; int get exceptions; int get timesheets; int? get devices;
/// Create a copy of PendingApprovals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingApprovalsCopyWith<PendingApprovals> get copyWith => _$PendingApprovalsCopyWithImpl<PendingApprovals>(this as PendingApprovals, _$identity);

  /// Serializes this PendingApprovals to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PendingApprovals&&(identical(other.leaves, leaves) || other.leaves == leaves)&&(identical(other.leavesWaitingHr, leavesWaitingHr) || other.leavesWaitingHr == leavesWaitingHr)&&(identical(other.regularizations, regularizations) || other.regularizations == regularizations)&&(identical(other.exceptions, exceptions) || other.exceptions == exceptions)&&(identical(other.timesheets, timesheets) || other.timesheets == timesheets)&&(identical(other.devices, devices) || other.devices == devices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,leaves,leavesWaitingHr,regularizations,exceptions,timesheets,devices);

@override
String toString() {
  return 'PendingApprovals(leaves: $leaves, leavesWaitingHr: $leavesWaitingHr, regularizations: $regularizations, exceptions: $exceptions, timesheets: $timesheets, devices: $devices)';
}


}

/// @nodoc
abstract mixin class $PendingApprovalsCopyWith<$Res>  {
  factory $PendingApprovalsCopyWith(PendingApprovals value, $Res Function(PendingApprovals) _then) = _$PendingApprovalsCopyWithImpl;
@useResult
$Res call({
 int leaves, int? leavesWaitingHr, int regularizations, int exceptions, int timesheets, int? devices
});




}
/// @nodoc
class _$PendingApprovalsCopyWithImpl<$Res>
    implements $PendingApprovalsCopyWith<$Res> {
  _$PendingApprovalsCopyWithImpl(this._self, this._then);

  final PendingApprovals _self;
  final $Res Function(PendingApprovals) _then;

/// Create a copy of PendingApprovals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leaves = null,Object? leavesWaitingHr = freezed,Object? regularizations = null,Object? exceptions = null,Object? timesheets = null,Object? devices = freezed,}) {
  return _then(_self.copyWith(
leaves: null == leaves ? _self.leaves : leaves // ignore: cast_nullable_to_non_nullable
as int,leavesWaitingHr: freezed == leavesWaitingHr ? _self.leavesWaitingHr : leavesWaitingHr // ignore: cast_nullable_to_non_nullable
as int?,regularizations: null == regularizations ? _self.regularizations : regularizations // ignore: cast_nullable_to_non_nullable
as int,exceptions: null == exceptions ? _self.exceptions : exceptions // ignore: cast_nullable_to_non_nullable
as int,timesheets: null == timesheets ? _self.timesheets : timesheets // ignore: cast_nullable_to_non_nullable
as int,devices: freezed == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PendingApprovals].
extension PendingApprovalsPatterns on PendingApprovals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PendingApprovals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PendingApprovals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PendingApprovals value)  $default,){
final _that = this;
switch (_that) {
case _PendingApprovals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PendingApprovals value)?  $default,){
final _that = this;
switch (_that) {
case _PendingApprovals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int leaves,  int? leavesWaitingHr,  int regularizations,  int exceptions,  int timesheets,  int? devices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PendingApprovals() when $default != null:
return $default(_that.leaves,_that.leavesWaitingHr,_that.regularizations,_that.exceptions,_that.timesheets,_that.devices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int leaves,  int? leavesWaitingHr,  int regularizations,  int exceptions,  int timesheets,  int? devices)  $default,) {final _that = this;
switch (_that) {
case _PendingApprovals():
return $default(_that.leaves,_that.leavesWaitingHr,_that.regularizations,_that.exceptions,_that.timesheets,_that.devices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int leaves,  int? leavesWaitingHr,  int regularizations,  int exceptions,  int timesheets,  int? devices)?  $default,) {final _that = this;
switch (_that) {
case _PendingApprovals() when $default != null:
return $default(_that.leaves,_that.leavesWaitingHr,_that.regularizations,_that.exceptions,_that.timesheets,_that.devices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PendingApprovals implements PendingApprovals {
  const _PendingApprovals({this.leaves = 0, this.leavesWaitingHr, this.regularizations = 0, this.exceptions = 0, this.timesheets = 0, this.devices});
  factory _PendingApprovals.fromJson(Map<String, dynamic> json) => _$PendingApprovalsFromJson(json);

@override@JsonKey() final  int leaves;
@override final  int? leavesWaitingHr;
@override@JsonKey() final  int regularizations;
@override@JsonKey() final  int exceptions;
@override@JsonKey() final  int timesheets;
@override final  int? devices;

/// Create a copy of PendingApprovals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingApprovalsCopyWith<_PendingApprovals> get copyWith => __$PendingApprovalsCopyWithImpl<_PendingApprovals>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PendingApprovalsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PendingApprovals&&(identical(other.leaves, leaves) || other.leaves == leaves)&&(identical(other.leavesWaitingHr, leavesWaitingHr) || other.leavesWaitingHr == leavesWaitingHr)&&(identical(other.regularizations, regularizations) || other.regularizations == regularizations)&&(identical(other.exceptions, exceptions) || other.exceptions == exceptions)&&(identical(other.timesheets, timesheets) || other.timesheets == timesheets)&&(identical(other.devices, devices) || other.devices == devices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,leaves,leavesWaitingHr,regularizations,exceptions,timesheets,devices);

@override
String toString() {
  return 'PendingApprovals(leaves: $leaves, leavesWaitingHr: $leavesWaitingHr, regularizations: $regularizations, exceptions: $exceptions, timesheets: $timesheets, devices: $devices)';
}


}

/// @nodoc
abstract mixin class _$PendingApprovalsCopyWith<$Res> implements $PendingApprovalsCopyWith<$Res> {
  factory _$PendingApprovalsCopyWith(_PendingApprovals value, $Res Function(_PendingApprovals) _then) = __$PendingApprovalsCopyWithImpl;
@override @useResult
$Res call({
 int leaves, int? leavesWaitingHr, int regularizations, int exceptions, int timesheets, int? devices
});




}
/// @nodoc
class __$PendingApprovalsCopyWithImpl<$Res>
    implements _$PendingApprovalsCopyWith<$Res> {
  __$PendingApprovalsCopyWithImpl(this._self, this._then);

  final _PendingApprovals _self;
  final $Res Function(_PendingApprovals) _then;

/// Create a copy of PendingApprovals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaves = null,Object? leavesWaitingHr = freezed,Object? regularizations = null,Object? exceptions = null,Object? timesheets = null,Object? devices = freezed,}) {
  return _then(_PendingApprovals(
leaves: null == leaves ? _self.leaves : leaves // ignore: cast_nullable_to_non_nullable
as int,leavesWaitingHr: freezed == leavesWaitingHr ? _self.leavesWaitingHr : leavesWaitingHr // ignore: cast_nullable_to_non_nullable
as int?,regularizations: null == regularizations ? _self.regularizations : regularizations // ignore: cast_nullable_to_non_nullable
as int,exceptions: null == exceptions ? _self.exceptions : exceptions // ignore: cast_nullable_to_non_nullable
as int,timesheets: null == timesheets ? _self.timesheets : timesheets // ignore: cast_nullable_to_non_nullable
as int,devices: freezed == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$TodayCounts {

 int get present; int get late; int get remote; int get field; int get leave; int get absent; int get notYet; int get holiday; int get weekend;
/// Create a copy of TodayCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TodayCountsCopyWith<TodayCounts> get copyWith => _$TodayCountsCopyWithImpl<TodayCounts>(this as TodayCounts, _$identity);

  /// Serializes this TodayCounts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TodayCounts&&(identical(other.present, present) || other.present == present)&&(identical(other.late, late) || other.late == late)&&(identical(other.remote, remote) || other.remote == remote)&&(identical(other.field, field) || other.field == field)&&(identical(other.leave, leave) || other.leave == leave)&&(identical(other.absent, absent) || other.absent == absent)&&(identical(other.notYet, notYet) || other.notYet == notYet)&&(identical(other.holiday, holiday) || other.holiday == holiday)&&(identical(other.weekend, weekend) || other.weekend == weekend));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,present,late,remote,field,leave,absent,notYet,holiday,weekend);

@override
String toString() {
  return 'TodayCounts(present: $present, late: $late, remote: $remote, field: $field, leave: $leave, absent: $absent, notYet: $notYet, holiday: $holiday, weekend: $weekend)';
}


}

/// @nodoc
abstract mixin class $TodayCountsCopyWith<$Res>  {
  factory $TodayCountsCopyWith(TodayCounts value, $Res Function(TodayCounts) _then) = _$TodayCountsCopyWithImpl;
@useResult
$Res call({
 int present, int late, int remote, int field, int leave, int absent, int notYet, int holiday, int weekend
});




}
/// @nodoc
class _$TodayCountsCopyWithImpl<$Res>
    implements $TodayCountsCopyWith<$Res> {
  _$TodayCountsCopyWithImpl(this._self, this._then);

  final TodayCounts _self;
  final $Res Function(TodayCounts) _then;

/// Create a copy of TodayCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? present = null,Object? late = null,Object? remote = null,Object? field = null,Object? leave = null,Object? absent = null,Object? notYet = null,Object? holiday = null,Object? weekend = null,}) {
  return _then(_self.copyWith(
present: null == present ? _self.present : present // ignore: cast_nullable_to_non_nullable
as int,late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as int,remote: null == remote ? _self.remote : remote // ignore: cast_nullable_to_non_nullable
as int,field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as int,leave: null == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as int,absent: null == absent ? _self.absent : absent // ignore: cast_nullable_to_non_nullable
as int,notYet: null == notYet ? _self.notYet : notYet // ignore: cast_nullable_to_non_nullable
as int,holiday: null == holiday ? _self.holiday : holiday // ignore: cast_nullable_to_non_nullable
as int,weekend: null == weekend ? _self.weekend : weekend // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TodayCounts].
extension TodayCountsPatterns on TodayCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TodayCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TodayCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TodayCounts value)  $default,){
final _that = this;
switch (_that) {
case _TodayCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TodayCounts value)?  $default,){
final _that = this;
switch (_that) {
case _TodayCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int present,  int late,  int remote,  int field,  int leave,  int absent,  int notYet,  int holiday,  int weekend)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TodayCounts() when $default != null:
return $default(_that.present,_that.late,_that.remote,_that.field,_that.leave,_that.absent,_that.notYet,_that.holiday,_that.weekend);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int present,  int late,  int remote,  int field,  int leave,  int absent,  int notYet,  int holiday,  int weekend)  $default,) {final _that = this;
switch (_that) {
case _TodayCounts():
return $default(_that.present,_that.late,_that.remote,_that.field,_that.leave,_that.absent,_that.notYet,_that.holiday,_that.weekend);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int present,  int late,  int remote,  int field,  int leave,  int absent,  int notYet,  int holiday,  int weekend)?  $default,) {final _that = this;
switch (_that) {
case _TodayCounts() when $default != null:
return $default(_that.present,_that.late,_that.remote,_that.field,_that.leave,_that.absent,_that.notYet,_that.holiday,_that.weekend);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TodayCounts implements TodayCounts {
  const _TodayCounts({this.present = 0, this.late = 0, this.remote = 0, this.field = 0, this.leave = 0, this.absent = 0, this.notYet = 0, this.holiday = 0, this.weekend = 0});
  factory _TodayCounts.fromJson(Map<String, dynamic> json) => _$TodayCountsFromJson(json);

@override@JsonKey() final  int present;
@override@JsonKey() final  int late;
@override@JsonKey() final  int remote;
@override@JsonKey() final  int field;
@override@JsonKey() final  int leave;
@override@JsonKey() final  int absent;
@override@JsonKey() final  int notYet;
@override@JsonKey() final  int holiday;
@override@JsonKey() final  int weekend;

/// Create a copy of TodayCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TodayCountsCopyWith<_TodayCounts> get copyWith => __$TodayCountsCopyWithImpl<_TodayCounts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TodayCountsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TodayCounts&&(identical(other.present, present) || other.present == present)&&(identical(other.late, late) || other.late == late)&&(identical(other.remote, remote) || other.remote == remote)&&(identical(other.field, field) || other.field == field)&&(identical(other.leave, leave) || other.leave == leave)&&(identical(other.absent, absent) || other.absent == absent)&&(identical(other.notYet, notYet) || other.notYet == notYet)&&(identical(other.holiday, holiday) || other.holiday == holiday)&&(identical(other.weekend, weekend) || other.weekend == weekend));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,present,late,remote,field,leave,absent,notYet,holiday,weekend);

@override
String toString() {
  return 'TodayCounts(present: $present, late: $late, remote: $remote, field: $field, leave: $leave, absent: $absent, notYet: $notYet, holiday: $holiday, weekend: $weekend)';
}


}

/// @nodoc
abstract mixin class _$TodayCountsCopyWith<$Res> implements $TodayCountsCopyWith<$Res> {
  factory _$TodayCountsCopyWith(_TodayCounts value, $Res Function(_TodayCounts) _then) = __$TodayCountsCopyWithImpl;
@override @useResult
$Res call({
 int present, int late, int remote, int field, int leave, int absent, int notYet, int holiday, int weekend
});




}
/// @nodoc
class __$TodayCountsCopyWithImpl<$Res>
    implements _$TodayCountsCopyWith<$Res> {
  __$TodayCountsCopyWithImpl(this._self, this._then);

  final _TodayCounts _self;
  final $Res Function(_TodayCounts) _then;

/// Create a copy of TodayCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? present = null,Object? late = null,Object? remote = null,Object? field = null,Object? leave = null,Object? absent = null,Object? notYet = null,Object? holiday = null,Object? weekend = null,}) {
  return _then(_TodayCounts(
present: null == present ? _self.present : present // ignore: cast_nullable_to_non_nullable
as int,late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as int,remote: null == remote ? _self.remote : remote // ignore: cast_nullable_to_non_nullable
as int,field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as int,leave: null == leave ? _self.leave : leave // ignore: cast_nullable_to_non_nullable
as int,absent: null == absent ? _self.absent : absent // ignore: cast_nullable_to_non_nullable
as int,notYet: null == notYet ? _self.notYet : notYet // ignore: cast_nullable_to_non_nullable
as int,holiday: null == holiday ? _self.holiday : holiday // ignore: cast_nullable_to_non_nullable
as int,weekend: null == weekend ? _self.weekend : weekend // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$BranchCount {

 String get branchId; String get nameAr; String? get nameEn; int get onSite; int get total;
/// Create a copy of BranchCount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BranchCountCopyWith<BranchCount> get copyWith => _$BranchCountCopyWithImpl<BranchCount>(this as BranchCount, _$identity);

  /// Serializes this BranchCount to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BranchCount&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.onSite, onSite) || other.onSite == onSite)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,branchId,nameAr,nameEn,onSite,total);

@override
String toString() {
  return 'BranchCount(branchId: $branchId, nameAr: $nameAr, nameEn: $nameEn, onSite: $onSite, total: $total)';
}


}

/// @nodoc
abstract mixin class $BranchCountCopyWith<$Res>  {
  factory $BranchCountCopyWith(BranchCount value, $Res Function(BranchCount) _then) = _$BranchCountCopyWithImpl;
@useResult
$Res call({
 String branchId, String nameAr, String? nameEn, int onSite, int total
});




}
/// @nodoc
class _$BranchCountCopyWithImpl<$Res>
    implements $BranchCountCopyWith<$Res> {
  _$BranchCountCopyWithImpl(this._self, this._then);

  final BranchCount _self;
  final $Res Function(BranchCount) _then;

/// Create a copy of BranchCount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? branchId = null,Object? nameAr = null,Object? nameEn = freezed,Object? onSite = null,Object? total = null,}) {
  return _then(_self.copyWith(
branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,onSite: null == onSite ? _self.onSite : onSite // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BranchCount].
extension BranchCountPatterns on BranchCount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BranchCount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BranchCount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BranchCount value)  $default,){
final _that = this;
switch (_that) {
case _BranchCount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BranchCount value)?  $default,){
final _that = this;
switch (_that) {
case _BranchCount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String branchId,  String nameAr,  String? nameEn,  int onSite,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BranchCount() when $default != null:
return $default(_that.branchId,_that.nameAr,_that.nameEn,_that.onSite,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String branchId,  String nameAr,  String? nameEn,  int onSite,  int total)  $default,) {final _that = this;
switch (_that) {
case _BranchCount():
return $default(_that.branchId,_that.nameAr,_that.nameEn,_that.onSite,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String branchId,  String nameAr,  String? nameEn,  int onSite,  int total)?  $default,) {final _that = this;
switch (_that) {
case _BranchCount() when $default != null:
return $default(_that.branchId,_that.nameAr,_that.nameEn,_that.onSite,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BranchCount implements BranchCount {
  const _BranchCount({required this.branchId, required this.nameAr, this.nameEn, this.onSite = 0, this.total = 0});
  factory _BranchCount.fromJson(Map<String, dynamic> json) => _$BranchCountFromJson(json);

@override final  String branchId;
@override final  String nameAr;
@override final  String? nameEn;
@override@JsonKey() final  int onSite;
@override@JsonKey() final  int total;

/// Create a copy of BranchCount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BranchCountCopyWith<_BranchCount> get copyWith => __$BranchCountCopyWithImpl<_BranchCount>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BranchCountToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BranchCount&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.onSite, onSite) || other.onSite == onSite)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,branchId,nameAr,nameEn,onSite,total);

@override
String toString() {
  return 'BranchCount(branchId: $branchId, nameAr: $nameAr, nameEn: $nameEn, onSite: $onSite, total: $total)';
}


}

/// @nodoc
abstract mixin class _$BranchCountCopyWith<$Res> implements $BranchCountCopyWith<$Res> {
  factory _$BranchCountCopyWith(_BranchCount value, $Res Function(_BranchCount) _then) = __$BranchCountCopyWithImpl;
@override @useResult
$Res call({
 String branchId, String nameAr, String? nameEn, int onSite, int total
});




}
/// @nodoc
class __$BranchCountCopyWithImpl<$Res>
    implements _$BranchCountCopyWith<$Res> {
  __$BranchCountCopyWithImpl(this._self, this._then);

  final _BranchCount _self;
  final $Res Function(_BranchCount) _then;

/// Create a copy of BranchCount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? branchId = null,Object? nameAr = null,Object? nameEn = freezed,Object? onSite = null,Object? total = null,}) {
  return _then(_BranchCount(
branchId: null == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,onSite: null == onSite ? _self.onSite : onSite // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OverviewAlert {

@JsonKey(unknownEnumValue: AlertType.deviceChange) AlertType get type; String get employeeId; String get fullNameAr; String? get fullNameEn; DateTime? get at; int? get count;
/// Create a copy of OverviewAlert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverviewAlertCopyWith<OverviewAlert> get copyWith => _$OverviewAlertCopyWithImpl<OverviewAlert>(this as OverviewAlert, _$identity);

  /// Serializes this OverviewAlert to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverviewAlert&&(identical(other.type, type) || other.type == type)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.at, at) || other.at == at)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,employeeId,fullNameAr,fullNameEn,at,count);

@override
String toString() {
  return 'OverviewAlert(type: $type, employeeId: $employeeId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, at: $at, count: $count)';
}


}

/// @nodoc
abstract mixin class $OverviewAlertCopyWith<$Res>  {
  factory $OverviewAlertCopyWith(OverviewAlert value, $Res Function(OverviewAlert) _then) = _$OverviewAlertCopyWithImpl;
@useResult
$Res call({
@JsonKey(unknownEnumValue: AlertType.deviceChange) AlertType type, String employeeId, String fullNameAr, String? fullNameEn, DateTime? at, int? count
});




}
/// @nodoc
class _$OverviewAlertCopyWithImpl<$Res>
    implements $OverviewAlertCopyWith<$Res> {
  _$OverviewAlertCopyWithImpl(this._self, this._then);

  final OverviewAlert _self;
  final $Res Function(OverviewAlert) _then;

/// Create a copy of OverviewAlert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? employeeId = null,Object? fullNameAr = null,Object? fullNameEn = freezed,Object? at = freezed,Object? count = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AlertType,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [OverviewAlert].
extension OverviewAlertPatterns on OverviewAlert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverviewAlert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverviewAlert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverviewAlert value)  $default,){
final _that = this;
switch (_that) {
case _OverviewAlert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverviewAlert value)?  $default,){
final _that = this;
switch (_that) {
case _OverviewAlert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: AlertType.deviceChange)  AlertType type,  String employeeId,  String fullNameAr,  String? fullNameEn,  DateTime? at,  int? count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverviewAlert() when $default != null:
return $default(_that.type,_that.employeeId,_that.fullNameAr,_that.fullNameEn,_that.at,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(unknownEnumValue: AlertType.deviceChange)  AlertType type,  String employeeId,  String fullNameAr,  String? fullNameEn,  DateTime? at,  int? count)  $default,) {final _that = this;
switch (_that) {
case _OverviewAlert():
return $default(_that.type,_that.employeeId,_that.fullNameAr,_that.fullNameEn,_that.at,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(unknownEnumValue: AlertType.deviceChange)  AlertType type,  String employeeId,  String fullNameAr,  String? fullNameEn,  DateTime? at,  int? count)?  $default,) {final _that = this;
switch (_that) {
case _OverviewAlert() when $default != null:
return $default(_that.type,_that.employeeId,_that.fullNameAr,_that.fullNameEn,_that.at,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OverviewAlert implements OverviewAlert {
  const _OverviewAlert({@JsonKey(unknownEnumValue: AlertType.deviceChange) required this.type, required this.employeeId, required this.fullNameAr, this.fullNameEn, this.at, this.count});
  factory _OverviewAlert.fromJson(Map<String, dynamic> json) => _$OverviewAlertFromJson(json);

@override@JsonKey(unknownEnumValue: AlertType.deviceChange) final  AlertType type;
@override final  String employeeId;
@override final  String fullNameAr;
@override final  String? fullNameEn;
@override final  DateTime? at;
@override final  int? count;

/// Create a copy of OverviewAlert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverviewAlertCopyWith<_OverviewAlert> get copyWith => __$OverviewAlertCopyWithImpl<_OverviewAlert>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OverviewAlertToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverviewAlert&&(identical(other.type, type) || other.type == type)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.at, at) || other.at == at)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,employeeId,fullNameAr,fullNameEn,at,count);

@override
String toString() {
  return 'OverviewAlert(type: $type, employeeId: $employeeId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, at: $at, count: $count)';
}


}

/// @nodoc
abstract mixin class _$OverviewAlertCopyWith<$Res> implements $OverviewAlertCopyWith<$Res> {
  factory _$OverviewAlertCopyWith(_OverviewAlert value, $Res Function(_OverviewAlert) _then) = __$OverviewAlertCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(unknownEnumValue: AlertType.deviceChange) AlertType type, String employeeId, String fullNameAr, String? fullNameEn, DateTime? at, int? count
});




}
/// @nodoc
class __$OverviewAlertCopyWithImpl<$Res>
    implements _$OverviewAlertCopyWith<$Res> {
  __$OverviewAlertCopyWithImpl(this._self, this._then);

  final _OverviewAlert _self;
  final $Res Function(_OverviewAlert) _then;

/// Create a copy of OverviewAlert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? employeeId = null,Object? fullNameAr = null,Object? fullNameEn = freezed,Object? at = freezed,Object? count = freezed,}) {
  return _then(_OverviewAlert(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as AlertType,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,at: freezed == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$TenantToday {

 DateTime get date; int get total; TodayCounts get counts; int get avgLateMinutes; int get remoteWithPlan; int get fieldVisitsOpen; int get leaveSick; List<BranchCount> get byBranch; List<OverviewAlert> get alerts; PendingApprovals get pending;
/// Create a copy of TenantToday
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TenantTodayCopyWith<TenantToday> get copyWith => _$TenantTodayCopyWithImpl<TenantToday>(this as TenantToday, _$identity);

  /// Serializes this TenantToday to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TenantToday&&(identical(other.date, date) || other.date == date)&&(identical(other.total, total) || other.total == total)&&(identical(other.counts, counts) || other.counts == counts)&&(identical(other.avgLateMinutes, avgLateMinutes) || other.avgLateMinutes == avgLateMinutes)&&(identical(other.remoteWithPlan, remoteWithPlan) || other.remoteWithPlan == remoteWithPlan)&&(identical(other.fieldVisitsOpen, fieldVisitsOpen) || other.fieldVisitsOpen == fieldVisitsOpen)&&(identical(other.leaveSick, leaveSick) || other.leaveSick == leaveSick)&&const DeepCollectionEquality().equals(other.byBranch, byBranch)&&const DeepCollectionEquality().equals(other.alerts, alerts)&&(identical(other.pending, pending) || other.pending == pending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,total,counts,avgLateMinutes,remoteWithPlan,fieldVisitsOpen,leaveSick,const DeepCollectionEquality().hash(byBranch),const DeepCollectionEquality().hash(alerts),pending);

@override
String toString() {
  return 'TenantToday(date: $date, total: $total, counts: $counts, avgLateMinutes: $avgLateMinutes, remoteWithPlan: $remoteWithPlan, fieldVisitsOpen: $fieldVisitsOpen, leaveSick: $leaveSick, byBranch: $byBranch, alerts: $alerts, pending: $pending)';
}


}

/// @nodoc
abstract mixin class $TenantTodayCopyWith<$Res>  {
  factory $TenantTodayCopyWith(TenantToday value, $Res Function(TenantToday) _then) = _$TenantTodayCopyWithImpl;
@useResult
$Res call({
 DateTime date, int total, TodayCounts counts, int avgLateMinutes, int remoteWithPlan, int fieldVisitsOpen, int leaveSick, List<BranchCount> byBranch, List<OverviewAlert> alerts, PendingApprovals pending
});


$TodayCountsCopyWith<$Res> get counts;$PendingApprovalsCopyWith<$Res> get pending;

}
/// @nodoc
class _$TenantTodayCopyWithImpl<$Res>
    implements $TenantTodayCopyWith<$Res> {
  _$TenantTodayCopyWithImpl(this._self, this._then);

  final TenantToday _self;
  final $Res Function(TenantToday) _then;

/// Create a copy of TenantToday
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? total = null,Object? counts = null,Object? avgLateMinutes = null,Object? remoteWithPlan = null,Object? fieldVisitsOpen = null,Object? leaveSick = null,Object? byBranch = null,Object? alerts = null,Object? pending = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as TodayCounts,avgLateMinutes: null == avgLateMinutes ? _self.avgLateMinutes : avgLateMinutes // ignore: cast_nullable_to_non_nullable
as int,remoteWithPlan: null == remoteWithPlan ? _self.remoteWithPlan : remoteWithPlan // ignore: cast_nullable_to_non_nullable
as int,fieldVisitsOpen: null == fieldVisitsOpen ? _self.fieldVisitsOpen : fieldVisitsOpen // ignore: cast_nullable_to_non_nullable
as int,leaveSick: null == leaveSick ? _self.leaveSick : leaveSick // ignore: cast_nullable_to_non_nullable
as int,byBranch: null == byBranch ? _self.byBranch : byBranch // ignore: cast_nullable_to_non_nullable
as List<BranchCount>,alerts: null == alerts ? _self.alerts : alerts // ignore: cast_nullable_to_non_nullable
as List<OverviewAlert>,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as PendingApprovals,
  ));
}
/// Create a copy of TenantToday
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayCountsCopyWith<$Res> get counts {
  
  return $TodayCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}/// Create a copy of TenantToday
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingApprovalsCopyWith<$Res> get pending {
  
  return $PendingApprovalsCopyWith<$Res>(_self.pending, (value) {
    return _then(_self.copyWith(pending: value));
  });
}
}


/// Adds pattern-matching-related methods to [TenantToday].
extension TenantTodayPatterns on TenantToday {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TenantToday value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TenantToday() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TenantToday value)  $default,){
final _that = this;
switch (_that) {
case _TenantToday():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TenantToday value)?  $default,){
final _that = this;
switch (_that) {
case _TenantToday() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int total,  TodayCounts counts,  int avgLateMinutes,  int remoteWithPlan,  int fieldVisitsOpen,  int leaveSick,  List<BranchCount> byBranch,  List<OverviewAlert> alerts,  PendingApprovals pending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TenantToday() when $default != null:
return $default(_that.date,_that.total,_that.counts,_that.avgLateMinutes,_that.remoteWithPlan,_that.fieldVisitsOpen,_that.leaveSick,_that.byBranch,_that.alerts,_that.pending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int total,  TodayCounts counts,  int avgLateMinutes,  int remoteWithPlan,  int fieldVisitsOpen,  int leaveSick,  List<BranchCount> byBranch,  List<OverviewAlert> alerts,  PendingApprovals pending)  $default,) {final _that = this;
switch (_that) {
case _TenantToday():
return $default(_that.date,_that.total,_that.counts,_that.avgLateMinutes,_that.remoteWithPlan,_that.fieldVisitsOpen,_that.leaveSick,_that.byBranch,_that.alerts,_that.pending);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int total,  TodayCounts counts,  int avgLateMinutes,  int remoteWithPlan,  int fieldVisitsOpen,  int leaveSick,  List<BranchCount> byBranch,  List<OverviewAlert> alerts,  PendingApprovals pending)?  $default,) {final _that = this;
switch (_that) {
case _TenantToday() when $default != null:
return $default(_that.date,_that.total,_that.counts,_that.avgLateMinutes,_that.remoteWithPlan,_that.fieldVisitsOpen,_that.leaveSick,_that.byBranch,_that.alerts,_that.pending);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TenantToday implements TenantToday {
  const _TenantToday({required this.date, this.total = 0, this.counts = const TodayCounts(), this.avgLateMinutes = 0, this.remoteWithPlan = 0, this.fieldVisitsOpen = 0, this.leaveSick = 0, final  List<BranchCount> byBranch = const <BranchCount>[], final  List<OverviewAlert> alerts = const <OverviewAlert>[], this.pending = const PendingApprovals()}): _byBranch = byBranch,_alerts = alerts;
  factory _TenantToday.fromJson(Map<String, dynamic> json) => _$TenantTodayFromJson(json);

@override final  DateTime date;
@override@JsonKey() final  int total;
@override@JsonKey() final  TodayCounts counts;
@override@JsonKey() final  int avgLateMinutes;
@override@JsonKey() final  int remoteWithPlan;
@override@JsonKey() final  int fieldVisitsOpen;
@override@JsonKey() final  int leaveSick;
 final  List<BranchCount> _byBranch;
@override@JsonKey() List<BranchCount> get byBranch {
  if (_byBranch is EqualUnmodifiableListView) return _byBranch;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_byBranch);
}

 final  List<OverviewAlert> _alerts;
@override@JsonKey() List<OverviewAlert> get alerts {
  if (_alerts is EqualUnmodifiableListView) return _alerts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_alerts);
}

@override@JsonKey() final  PendingApprovals pending;

/// Create a copy of TenantToday
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TenantTodayCopyWith<_TenantToday> get copyWith => __$TenantTodayCopyWithImpl<_TenantToday>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TenantTodayToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TenantToday&&(identical(other.date, date) || other.date == date)&&(identical(other.total, total) || other.total == total)&&(identical(other.counts, counts) || other.counts == counts)&&(identical(other.avgLateMinutes, avgLateMinutes) || other.avgLateMinutes == avgLateMinutes)&&(identical(other.remoteWithPlan, remoteWithPlan) || other.remoteWithPlan == remoteWithPlan)&&(identical(other.fieldVisitsOpen, fieldVisitsOpen) || other.fieldVisitsOpen == fieldVisitsOpen)&&(identical(other.leaveSick, leaveSick) || other.leaveSick == leaveSick)&&const DeepCollectionEquality().equals(other._byBranch, _byBranch)&&const DeepCollectionEquality().equals(other._alerts, _alerts)&&(identical(other.pending, pending) || other.pending == pending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,total,counts,avgLateMinutes,remoteWithPlan,fieldVisitsOpen,leaveSick,const DeepCollectionEquality().hash(_byBranch),const DeepCollectionEquality().hash(_alerts),pending);

@override
String toString() {
  return 'TenantToday(date: $date, total: $total, counts: $counts, avgLateMinutes: $avgLateMinutes, remoteWithPlan: $remoteWithPlan, fieldVisitsOpen: $fieldVisitsOpen, leaveSick: $leaveSick, byBranch: $byBranch, alerts: $alerts, pending: $pending)';
}


}

/// @nodoc
abstract mixin class _$TenantTodayCopyWith<$Res> implements $TenantTodayCopyWith<$Res> {
  factory _$TenantTodayCopyWith(_TenantToday value, $Res Function(_TenantToday) _then) = __$TenantTodayCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int total, TodayCounts counts, int avgLateMinutes, int remoteWithPlan, int fieldVisitsOpen, int leaveSick, List<BranchCount> byBranch, List<OverviewAlert> alerts, PendingApprovals pending
});


@override $TodayCountsCopyWith<$Res> get counts;@override $PendingApprovalsCopyWith<$Res> get pending;

}
/// @nodoc
class __$TenantTodayCopyWithImpl<$Res>
    implements _$TenantTodayCopyWith<$Res> {
  __$TenantTodayCopyWithImpl(this._self, this._then);

  final _TenantToday _self;
  final $Res Function(_TenantToday) _then;

/// Create a copy of TenantToday
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? total = null,Object? counts = null,Object? avgLateMinutes = null,Object? remoteWithPlan = null,Object? fieldVisitsOpen = null,Object? leaveSick = null,Object? byBranch = null,Object? alerts = null,Object? pending = null,}) {
  return _then(_TenantToday(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as TodayCounts,avgLateMinutes: null == avgLateMinutes ? _self.avgLateMinutes : avgLateMinutes // ignore: cast_nullable_to_non_nullable
as int,remoteWithPlan: null == remoteWithPlan ? _self.remoteWithPlan : remoteWithPlan // ignore: cast_nullable_to_non_nullable
as int,fieldVisitsOpen: null == fieldVisitsOpen ? _self.fieldVisitsOpen : fieldVisitsOpen // ignore: cast_nullable_to_non_nullable
as int,leaveSick: null == leaveSick ? _self.leaveSick : leaveSick // ignore: cast_nullable_to_non_nullable
as int,byBranch: null == byBranch ? _self._byBranch : byBranch // ignore: cast_nullable_to_non_nullable
as List<BranchCount>,alerts: null == alerts ? _self._alerts : alerts // ignore: cast_nullable_to_non_nullable
as List<OverviewAlert>,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as PendingApprovals,
  ));
}

/// Create a copy of TenantToday
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TodayCountsCopyWith<$Res> get counts {
  
  return $TodayCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}/// Create a copy of TenantToday
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PendingApprovalsCopyWith<$Res> get pending {
  
  return $PendingApprovalsCopyWith<$Res>(_self.pending, (value) {
    return _then(_self.copyWith(pending: value));
  });
}
}


/// @nodoc
mixin _$TrendPoint {

 DateTime get date; int get onTime; int get late;
/// Create a copy of TrendPoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrendPointCopyWith<TrendPoint> get copyWith => _$TrendPointCopyWithImpl<TrendPoint>(this as TrendPoint, _$identity);

  /// Serializes this TrendPoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrendPoint&&(identical(other.date, date) || other.date == date)&&(identical(other.onTime, onTime) || other.onTime == onTime)&&(identical(other.late, late) || other.late == late));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,onTime,late);

@override
String toString() {
  return 'TrendPoint(date: $date, onTime: $onTime, late: $late)';
}


}

/// @nodoc
abstract mixin class $TrendPointCopyWith<$Res>  {
  factory $TrendPointCopyWith(TrendPoint value, $Res Function(TrendPoint) _then) = _$TrendPointCopyWithImpl;
@useResult
$Res call({
 DateTime date, int onTime, int late
});




}
/// @nodoc
class _$TrendPointCopyWithImpl<$Res>
    implements $TrendPointCopyWith<$Res> {
  _$TrendPointCopyWithImpl(this._self, this._then);

  final TrendPoint _self;
  final $Res Function(TrendPoint) _then;

/// Create a copy of TrendPoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? onTime = null,Object? late = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,onTime: null == onTime ? _self.onTime : onTime // ignore: cast_nullable_to_non_nullable
as int,late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TrendPoint].
extension TrendPointPatterns on TrendPoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrendPoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrendPoint value)  $default,){
final _that = this;
switch (_that) {
case _TrendPoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrendPoint value)?  $default,){
final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int onTime,  int late)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
return $default(_that.date,_that.onTime,_that.late);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int onTime,  int late)  $default,) {final _that = this;
switch (_that) {
case _TrendPoint():
return $default(_that.date,_that.onTime,_that.late);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int onTime,  int late)?  $default,) {final _that = this;
switch (_that) {
case _TrendPoint() when $default != null:
return $default(_that.date,_that.onTime,_that.late);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrendPoint implements TrendPoint {
  const _TrendPoint({required this.date, this.onTime = 0, this.late = 0});
  factory _TrendPoint.fromJson(Map<String, dynamic> json) => _$TrendPointFromJson(json);

@override final  DateTime date;
@override@JsonKey() final  int onTime;
@override@JsonKey() final  int late;

/// Create a copy of TrendPoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrendPointCopyWith<_TrendPoint> get copyWith => __$TrendPointCopyWithImpl<_TrendPoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrendPointToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrendPoint&&(identical(other.date, date) || other.date == date)&&(identical(other.onTime, onTime) || other.onTime == onTime)&&(identical(other.late, late) || other.late == late));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,onTime,late);

@override
String toString() {
  return 'TrendPoint(date: $date, onTime: $onTime, late: $late)';
}


}

/// @nodoc
abstract mixin class _$TrendPointCopyWith<$Res> implements $TrendPointCopyWith<$Res> {
  factory _$TrendPointCopyWith(_TrendPoint value, $Res Function(_TrendPoint) _then) = __$TrendPointCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int onTime, int late
});




}
/// @nodoc
class __$TrendPointCopyWithImpl<$Res>
    implements _$TrendPointCopyWith<$Res> {
  __$TrendPointCopyWithImpl(this._self, this._then);

  final _TrendPoint _self;
  final $Res Function(_TrendPoint) _then;

/// Create a copy of TrendPoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? onTime = null,Object? late = null,}) {
  return _then(_TrendPoint(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,onTime: null == onTime ? _self.onTime : onTime // ignore: cast_nullable_to_non_nullable
as int,late: null == late ? _self.late : late // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ImportError {

 int get row; String get field; String get code; String? get value;
/// Create a copy of ImportError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportErrorCopyWith<ImportError> get copyWith => _$ImportErrorCopyWithImpl<ImportError>(this as ImportError, _$identity);

  /// Serializes this ImportError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportError&&(identical(other.row, row) || other.row == row)&&(identical(other.field, field) || other.field == field)&&(identical(other.code, code) || other.code == code)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,row,field,code,value);

@override
String toString() {
  return 'ImportError(row: $row, field: $field, code: $code, value: $value)';
}


}

/// @nodoc
abstract mixin class $ImportErrorCopyWith<$Res>  {
  factory $ImportErrorCopyWith(ImportError value, $Res Function(ImportError) _then) = _$ImportErrorCopyWithImpl;
@useResult
$Res call({
 int row, String field, String code, String? value
});




}
/// @nodoc
class _$ImportErrorCopyWithImpl<$Res>
    implements $ImportErrorCopyWith<$Res> {
  _$ImportErrorCopyWithImpl(this._self, this._then);

  final ImportError _self;
  final $Res Function(ImportError) _then;

/// Create a copy of ImportError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? row = null,Object? field = null,Object? code = null,Object? value = freezed,}) {
  return _then(_self.copyWith(
row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportError].
extension ImportErrorPatterns on ImportError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportError value)  $default,){
final _that = this;
switch (_that) {
case _ImportError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportError value)?  $default,){
final _that = this;
switch (_that) {
case _ImportError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int row,  String field,  String code,  String? value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportError() when $default != null:
return $default(_that.row,_that.field,_that.code,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int row,  String field,  String code,  String? value)  $default,) {final _that = this;
switch (_that) {
case _ImportError():
return $default(_that.row,_that.field,_that.code,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int row,  String field,  String code,  String? value)?  $default,) {final _that = this;
switch (_that) {
case _ImportError() when $default != null:
return $default(_that.row,_that.field,_that.code,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportError implements ImportError {
  const _ImportError({required this.row, required this.field, required this.code, this.value});
  factory _ImportError.fromJson(Map<String, dynamic> json) => _$ImportErrorFromJson(json);

@override final  int row;
@override final  String field;
@override final  String code;
@override final  String? value;

/// Create a copy of ImportError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportErrorCopyWith<_ImportError> get copyWith => __$ImportErrorCopyWithImpl<_ImportError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportErrorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportError&&(identical(other.row, row) || other.row == row)&&(identical(other.field, field) || other.field == field)&&(identical(other.code, code) || other.code == code)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,row,field,code,value);

@override
String toString() {
  return 'ImportError(row: $row, field: $field, code: $code, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ImportErrorCopyWith<$Res> implements $ImportErrorCopyWith<$Res> {
  factory _$ImportErrorCopyWith(_ImportError value, $Res Function(_ImportError) _then) = __$ImportErrorCopyWithImpl;
@override @useResult
$Res call({
 int row, String field, String code, String? value
});




}
/// @nodoc
class __$ImportErrorCopyWithImpl<$Res>
    implements _$ImportErrorCopyWith<$Res> {
  __$ImportErrorCopyWithImpl(this._self, this._then);

  final _ImportError _self;
  final $Res Function(_ImportError) _then;

/// Create a copy of ImportError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? row = null,Object? field = null,Object? code = null,Object? value = freezed,}) {
  return _then(_ImportError(
row: null == row ? _self.row : row // ignore: cast_nullable_to_non_nullable
as int,field: null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ImportCheck {

 bool get ok; int get total; int get valid; List<ImportError> get errors;
/// Create a copy of ImportCheck
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportCheckCopyWith<ImportCheck> get copyWith => _$ImportCheckCopyWithImpl<ImportCheck>(this as ImportCheck, _$identity);

  /// Serializes this ImportCheck to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportCheck&&(identical(other.ok, ok) || other.ok == ok)&&(identical(other.total, total) || other.total == total)&&(identical(other.valid, valid) || other.valid == valid)&&const DeepCollectionEquality().equals(other.errors, errors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ok,total,valid,const DeepCollectionEquality().hash(errors));

@override
String toString() {
  return 'ImportCheck(ok: $ok, total: $total, valid: $valid, errors: $errors)';
}


}

/// @nodoc
abstract mixin class $ImportCheckCopyWith<$Res>  {
  factory $ImportCheckCopyWith(ImportCheck value, $Res Function(ImportCheck) _then) = _$ImportCheckCopyWithImpl;
@useResult
$Res call({
 bool ok, int total, int valid, List<ImportError> errors
});




}
/// @nodoc
class _$ImportCheckCopyWithImpl<$Res>
    implements $ImportCheckCopyWith<$Res> {
  _$ImportCheckCopyWithImpl(this._self, this._then);

  final ImportCheck _self;
  final $Res Function(ImportCheck) _then;

/// Create a copy of ImportCheck
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ok = null,Object? total = null,Object? valid = null,Object? errors = null,}) {
  return _then(_self.copyWith(
ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<ImportError>,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportCheck].
extension ImportCheckPatterns on ImportCheck {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportCheck value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportCheck() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportCheck value)  $default,){
final _that = this;
switch (_that) {
case _ImportCheck():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportCheck value)?  $default,){
final _that = this;
switch (_that) {
case _ImportCheck() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool ok,  int total,  int valid,  List<ImportError> errors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportCheck() when $default != null:
return $default(_that.ok,_that.total,_that.valid,_that.errors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool ok,  int total,  int valid,  List<ImportError> errors)  $default,) {final _that = this;
switch (_that) {
case _ImportCheck():
return $default(_that.ok,_that.total,_that.valid,_that.errors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool ok,  int total,  int valid,  List<ImportError> errors)?  $default,) {final _that = this;
switch (_that) {
case _ImportCheck() when $default != null:
return $default(_that.ok,_that.total,_that.valid,_that.errors);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImportCheck implements ImportCheck {
  const _ImportCheck({this.ok = false, this.total = 0, this.valid = 0, final  List<ImportError> errors = const <ImportError>[]}): _errors = errors;
  factory _ImportCheck.fromJson(Map<String, dynamic> json) => _$ImportCheckFromJson(json);

@override@JsonKey() final  bool ok;
@override@JsonKey() final  int total;
@override@JsonKey() final  int valid;
 final  List<ImportError> _errors;
@override@JsonKey() List<ImportError> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}


/// Create a copy of ImportCheck
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportCheckCopyWith<_ImportCheck> get copyWith => __$ImportCheckCopyWithImpl<_ImportCheck>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImportCheckToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportCheck&&(identical(other.ok, ok) || other.ok == ok)&&(identical(other.total, total) || other.total == total)&&(identical(other.valid, valid) || other.valid == valid)&&const DeepCollectionEquality().equals(other._errors, _errors));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,ok,total,valid,const DeepCollectionEquality().hash(_errors));

@override
String toString() {
  return 'ImportCheck(ok: $ok, total: $total, valid: $valid, errors: $errors)';
}


}

/// @nodoc
abstract mixin class _$ImportCheckCopyWith<$Res> implements $ImportCheckCopyWith<$Res> {
  factory _$ImportCheckCopyWith(_ImportCheck value, $Res Function(_ImportCheck) _then) = __$ImportCheckCopyWithImpl;
@override @useResult
$Res call({
 bool ok, int total, int valid, List<ImportError> errors
});




}
/// @nodoc
class __$ImportCheckCopyWithImpl<$Res>
    implements _$ImportCheckCopyWith<$Res> {
  __$ImportCheckCopyWithImpl(this._self, this._then);

  final _ImportCheck _self;
  final $Res Function(_ImportCheck) _then;

/// Create a copy of ImportCheck
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ok = null,Object? total = null,Object? valid = null,Object? errors = null,}) {
  return _then(_ImportCheck(
ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,valid: null == valid ? _self.valid : valid // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<ImportError>,
  ));
}


}


/// @nodoc
mixin _$AuditEntry {

 int get id; String? get tenantId; String? get actorUserId; String get action; String get entity; String? get entityId; Map<String, dynamic>? get before; Map<String, dynamic>? get after; Map<String, dynamic> get context; DateTime get at;
/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuditEntryCopyWith<AuditEntry> get copyWith => _$AuditEntryCopyWithImpl<AuditEntry>(this as AuditEntry, _$identity);

  /// Serializes this AuditEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuditEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.actorUserId, actorUserId) || other.actorUserId == actorUserId)&&(identical(other.action, action) || other.action == action)&&(identical(other.entity, entity) || other.entity == entity)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&const DeepCollectionEquality().equals(other.before, before)&&const DeepCollectionEquality().equals(other.after, after)&&const DeepCollectionEquality().equals(other.context, context)&&(identical(other.at, at) || other.at == at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,actorUserId,action,entity,entityId,const DeepCollectionEquality().hash(before),const DeepCollectionEquality().hash(after),const DeepCollectionEquality().hash(context),at);

@override
String toString() {
  return 'AuditEntry(id: $id, tenantId: $tenantId, actorUserId: $actorUserId, action: $action, entity: $entity, entityId: $entityId, before: $before, after: $after, context: $context, at: $at)';
}


}

/// @nodoc
abstract mixin class $AuditEntryCopyWith<$Res>  {
  factory $AuditEntryCopyWith(AuditEntry value, $Res Function(AuditEntry) _then) = _$AuditEntryCopyWithImpl;
@useResult
$Res call({
 int id, String? tenantId, String? actorUserId, String action, String entity, String? entityId, Map<String, dynamic>? before, Map<String, dynamic>? after, Map<String, dynamic> context, DateTime at
});




}
/// @nodoc
class _$AuditEntryCopyWithImpl<$Res>
    implements $AuditEntryCopyWith<$Res> {
  _$AuditEntryCopyWithImpl(this._self, this._then);

  final AuditEntry _self;
  final $Res Function(AuditEntry) _then;

/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = freezed,Object? actorUserId = freezed,Object? action = null,Object? entity = null,Object? entityId = freezed,Object? before = freezed,Object? after = freezed,Object? context = null,Object? at = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tenantId: freezed == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String?,actorUserId: freezed == actorUserId ? _self.actorUserId : actorUserId // ignore: cast_nullable_to_non_nullable
as String?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,entity: null == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as String,entityId: freezed == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String?,before: freezed == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,after: freezed == after ? _self.after : after // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AuditEntry].
extension AuditEntryPatterns on AuditEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuditEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuditEntry value)  $default,){
final _that = this;
switch (_that) {
case _AuditEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuditEntry value)?  $default,){
final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? tenantId,  String? actorUserId,  String action,  String entity,  String? entityId,  Map<String, dynamic>? before,  Map<String, dynamic>? after,  Map<String, dynamic> context,  DateTime at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
return $default(_that.id,_that.tenantId,_that.actorUserId,_that.action,_that.entity,_that.entityId,_that.before,_that.after,_that.context,_that.at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? tenantId,  String? actorUserId,  String action,  String entity,  String? entityId,  Map<String, dynamic>? before,  Map<String, dynamic>? after,  Map<String, dynamic> context,  DateTime at)  $default,) {final _that = this;
switch (_that) {
case _AuditEntry():
return $default(_that.id,_that.tenantId,_that.actorUserId,_that.action,_that.entity,_that.entityId,_that.before,_that.after,_that.context,_that.at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? tenantId,  String? actorUserId,  String action,  String entity,  String? entityId,  Map<String, dynamic>? before,  Map<String, dynamic>? after,  Map<String, dynamic> context,  DateTime at)?  $default,) {final _that = this;
switch (_that) {
case _AuditEntry() when $default != null:
return $default(_that.id,_that.tenantId,_that.actorUserId,_that.action,_that.entity,_that.entityId,_that.before,_that.after,_that.context,_that.at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AuditEntry implements AuditEntry {
  const _AuditEntry({required this.id, this.tenantId, this.actorUserId, required this.action, required this.entity, this.entityId, final  Map<String, dynamic>? before, final  Map<String, dynamic>? after, final  Map<String, dynamic> context = const <String, dynamic>{}, required this.at}): _before = before,_after = after,_context = context;
  factory _AuditEntry.fromJson(Map<String, dynamic> json) => _$AuditEntryFromJson(json);

@override final  int id;
@override final  String? tenantId;
@override final  String? actorUserId;
@override final  String action;
@override final  String entity;
@override final  String? entityId;
 final  Map<String, dynamic>? _before;
@override Map<String, dynamic>? get before {
  final value = _before;
  if (value == null) return null;
  if (_before is EqualUnmodifiableMapView) return _before;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _after;
@override Map<String, dynamic>? get after {
  final value = _after;
  if (value == null) return null;
  if (_after is EqualUnmodifiableMapView) return _after;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic> _context;
@override@JsonKey() Map<String, dynamic> get context {
  if (_context is EqualUnmodifiableMapView) return _context;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_context);
}

@override final  DateTime at;

/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuditEntryCopyWith<_AuditEntry> get copyWith => __$AuditEntryCopyWithImpl<_AuditEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AuditEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuditEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.actorUserId, actorUserId) || other.actorUserId == actorUserId)&&(identical(other.action, action) || other.action == action)&&(identical(other.entity, entity) || other.entity == entity)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&const DeepCollectionEquality().equals(other._before, _before)&&const DeepCollectionEquality().equals(other._after, _after)&&const DeepCollectionEquality().equals(other._context, _context)&&(identical(other.at, at) || other.at == at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,actorUserId,action,entity,entityId,const DeepCollectionEquality().hash(_before),const DeepCollectionEquality().hash(_after),const DeepCollectionEquality().hash(_context),at);

@override
String toString() {
  return 'AuditEntry(id: $id, tenantId: $tenantId, actorUserId: $actorUserId, action: $action, entity: $entity, entityId: $entityId, before: $before, after: $after, context: $context, at: $at)';
}


}

/// @nodoc
abstract mixin class _$AuditEntryCopyWith<$Res> implements $AuditEntryCopyWith<$Res> {
  factory _$AuditEntryCopyWith(_AuditEntry value, $Res Function(_AuditEntry) _then) = __$AuditEntryCopyWithImpl;
@override @useResult
$Res call({
 int id, String? tenantId, String? actorUserId, String action, String entity, String? entityId, Map<String, dynamic>? before, Map<String, dynamic>? after, Map<String, dynamic> context, DateTime at
});




}
/// @nodoc
class __$AuditEntryCopyWithImpl<$Res>
    implements _$AuditEntryCopyWith<$Res> {
  __$AuditEntryCopyWithImpl(this._self, this._then);

  final _AuditEntry _self;
  final $Res Function(_AuditEntry) _then;

/// Create a copy of AuditEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = freezed,Object? actorUserId = freezed,Object? action = null,Object? entity = null,Object? entityId = freezed,Object? before = freezed,Object? after = freezed,Object? context = null,Object? at = null,}) {
  return _then(_AuditEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,tenantId: freezed == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String?,actorUserId: freezed == actorUserId ? _self.actorUserId : actorUserId // ignore: cast_nullable_to_non_nullable
as String?,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String,entity: null == entity ? _self.entity : entity // ignore: cast_nullable_to_non_nullable
as String,entityId: freezed == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as String?,before: freezed == before ? _self._before : before // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,after: freezed == after ? _self._after : after // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,context: null == context ? _self._context : context // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$AppNotification {

 String get id; String get type; String get titleAr; String? get titleEn; String? get bodyAr; String? get bodyEn; Map<String, dynamic> get data; DateTime? get readAt; DateTime get createdAt;
/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppNotificationCopyWith<AppNotification> get copyWith => _$AppNotificationCopyWithImpl<AppNotification>(this as AppNotification, _$identity);

  /// Serializes this AppNotification to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.titleAr, titleAr) || other.titleAr == titleAr)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.bodyAr, bodyAr) || other.bodyAr == bodyAr)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,titleAr,titleEn,bodyAr,bodyEn,const DeepCollectionEquality().hash(data),readAt,createdAt);

@override
String toString() {
  return 'AppNotification(id: $id, type: $type, titleAr: $titleAr, titleEn: $titleEn, bodyAr: $bodyAr, bodyEn: $bodyEn, data: $data, readAt: $readAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $AppNotificationCopyWith<$Res>  {
  factory $AppNotificationCopyWith(AppNotification value, $Res Function(AppNotification) _then) = _$AppNotificationCopyWithImpl;
@useResult
$Res call({
 String id, String type, String titleAr, String? titleEn, String? bodyAr, String? bodyEn, Map<String, dynamic> data, DateTime? readAt, DateTime createdAt
});




}
/// @nodoc
class _$AppNotificationCopyWithImpl<$Res>
    implements $AppNotificationCopyWith<$Res> {
  _$AppNotificationCopyWithImpl(this._self, this._then);

  final AppNotification _self;
  final $Res Function(AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? titleAr = null,Object? titleEn = freezed,Object? bodyAr = freezed,Object? bodyEn = freezed,Object? data = null,Object? readAt = freezed,Object? createdAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,titleEn: freezed == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String?,bodyAr: freezed == bodyAr ? _self.bodyAr : bodyAr // ignore: cast_nullable_to_non_nullable
as String?,bodyEn: freezed == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [AppNotification].
extension AppNotificationPatterns on AppNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppNotification value)  $default,){
final _that = this;
switch (_that) {
case _AppNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppNotification value)?  $default,){
final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String type,  String titleAr,  String? titleEn,  String? bodyAr,  String? bodyEn,  Map<String, dynamic> data,  DateTime? readAt,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.type,_that.titleAr,_that.titleEn,_that.bodyAr,_that.bodyEn,_that.data,_that.readAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String type,  String titleAr,  String? titleEn,  String? bodyAr,  String? bodyEn,  Map<String, dynamic> data,  DateTime? readAt,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _AppNotification():
return $default(_that.id,_that.type,_that.titleAr,_that.titleEn,_that.bodyAr,_that.bodyEn,_that.data,_that.readAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String type,  String titleAr,  String? titleEn,  String? bodyAr,  String? bodyEn,  Map<String, dynamic> data,  DateTime? readAt,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _AppNotification() when $default != null:
return $default(_that.id,_that.type,_that.titleAr,_that.titleEn,_that.bodyAr,_that.bodyEn,_that.data,_that.readAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppNotification implements AppNotification {
  const _AppNotification({required this.id, required this.type, required this.titleAr, this.titleEn, this.bodyAr, this.bodyEn, final  Map<String, dynamic> data = const <String, dynamic>{}, this.readAt, required this.createdAt}): _data = data;
  factory _AppNotification.fromJson(Map<String, dynamic> json) => _$AppNotificationFromJson(json);

@override final  String id;
@override final  String type;
@override final  String titleAr;
@override final  String? titleEn;
@override final  String? bodyAr;
@override final  String? bodyEn;
 final  Map<String, dynamic> _data;
@override@JsonKey() Map<String, dynamic> get data {
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_data);
}

@override final  DateTime? readAt;
@override final  DateTime createdAt;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppNotificationCopyWith<_AppNotification> get copyWith => __$AppNotificationCopyWithImpl<_AppNotification>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppNotificationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.titleAr, titleAr) || other.titleAr == titleAr)&&(identical(other.titleEn, titleEn) || other.titleEn == titleEn)&&(identical(other.bodyAr, bodyAr) || other.bodyAr == bodyAr)&&(identical(other.bodyEn, bodyEn) || other.bodyEn == bodyEn)&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.readAt, readAt) || other.readAt == readAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,titleAr,titleEn,bodyAr,bodyEn,const DeepCollectionEquality().hash(_data),readAt,createdAt);

@override
String toString() {
  return 'AppNotification(id: $id, type: $type, titleAr: $titleAr, titleEn: $titleEn, bodyAr: $bodyAr, bodyEn: $bodyEn, data: $data, readAt: $readAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$AppNotificationCopyWith<$Res> implements $AppNotificationCopyWith<$Res> {
  factory _$AppNotificationCopyWith(_AppNotification value, $Res Function(_AppNotification) _then) = __$AppNotificationCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, String titleAr, String? titleEn, String? bodyAr, String? bodyEn, Map<String, dynamic> data, DateTime? readAt, DateTime createdAt
});




}
/// @nodoc
class __$AppNotificationCopyWithImpl<$Res>
    implements _$AppNotificationCopyWith<$Res> {
  __$AppNotificationCopyWithImpl(this._self, this._then);

  final _AppNotification _self;
  final $Res Function(_AppNotification) _then;

/// Create a copy of AppNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? titleAr = null,Object? titleEn = freezed,Object? bodyAr = freezed,Object? bodyEn = freezed,Object? data = null,Object? readAt = freezed,Object? createdAt = null,}) {
  return _then(_AppNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,titleEn: freezed == titleEn ? _self.titleEn : titleEn // ignore: cast_nullable_to_non_nullable
as String?,bodyAr: freezed == bodyAr ? _self.bodyAr : bodyAr // ignore: cast_nullable_to_non_nullable
as String?,bodyEn: freezed == bodyEn ? _self.bodyEn : bodyEn // ignore: cast_nullable_to_non_nullable
as String?,data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,readAt: freezed == readAt ? _self.readAt : readAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
