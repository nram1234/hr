// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaves.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LeaveType {

 String get id; String get tenantId; String get code; String get nameAr; String? get nameEn; bool get paid; bool get tracksBalance; bool get requiresAttachment; bool get requiresHrApproval; bool get countsWeekends; bool get allowsHalfDay; Map<String, dynamic> get accrual; double? get carryOverMax; int? get expiresAfterMonths; double? get maxDaysPerRequest; String get colorRole; int get sortOrder; bool get active;
/// Create a copy of LeaveType
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveTypeCopyWith<LeaveType> get copyWith => _$LeaveTypeCopyWithImpl<LeaveType>(this as LeaveType, _$identity);

  /// Serializes this LeaveType to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveType&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.code, code) || other.code == code)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.tracksBalance, tracksBalance) || other.tracksBalance == tracksBalance)&&(identical(other.requiresAttachment, requiresAttachment) || other.requiresAttachment == requiresAttachment)&&(identical(other.requiresHrApproval, requiresHrApproval) || other.requiresHrApproval == requiresHrApproval)&&(identical(other.countsWeekends, countsWeekends) || other.countsWeekends == countsWeekends)&&(identical(other.allowsHalfDay, allowsHalfDay) || other.allowsHalfDay == allowsHalfDay)&&const DeepCollectionEquality().equals(other.accrual, accrual)&&(identical(other.carryOverMax, carryOverMax) || other.carryOverMax == carryOverMax)&&(identical(other.expiresAfterMonths, expiresAfterMonths) || other.expiresAfterMonths == expiresAfterMonths)&&(identical(other.maxDaysPerRequest, maxDaysPerRequest) || other.maxDaysPerRequest == maxDaysPerRequest)&&(identical(other.colorRole, colorRole) || other.colorRole == colorRole)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,code,nameAr,nameEn,paid,tracksBalance,requiresAttachment,requiresHrApproval,countsWeekends,allowsHalfDay,const DeepCollectionEquality().hash(accrual),carryOverMax,expiresAfterMonths,maxDaysPerRequest,colorRole,sortOrder,active);

@override
String toString() {
  return 'LeaveType(id: $id, tenantId: $tenantId, code: $code, nameAr: $nameAr, nameEn: $nameEn, paid: $paid, tracksBalance: $tracksBalance, requiresAttachment: $requiresAttachment, requiresHrApproval: $requiresHrApproval, countsWeekends: $countsWeekends, allowsHalfDay: $allowsHalfDay, accrual: $accrual, carryOverMax: $carryOverMax, expiresAfterMonths: $expiresAfterMonths, maxDaysPerRequest: $maxDaysPerRequest, colorRole: $colorRole, sortOrder: $sortOrder, active: $active)';
}


}

/// @nodoc
abstract mixin class $LeaveTypeCopyWith<$Res>  {
  factory $LeaveTypeCopyWith(LeaveType value, $Res Function(LeaveType) _then) = _$LeaveTypeCopyWithImpl;
@useResult
$Res call({
 String id, String tenantId, String code, String nameAr, String? nameEn, bool paid, bool tracksBalance, bool requiresAttachment, bool requiresHrApproval, bool countsWeekends, bool allowsHalfDay, Map<String, dynamic> accrual, double? carryOverMax, int? expiresAfterMonths, double? maxDaysPerRequest, String colorRole, int sortOrder, bool active
});




}
/// @nodoc
class _$LeaveTypeCopyWithImpl<$Res>
    implements $LeaveTypeCopyWith<$Res> {
  _$LeaveTypeCopyWithImpl(this._self, this._then);

  final LeaveType _self;
  final $Res Function(LeaveType) _then;

/// Create a copy of LeaveType
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? code = null,Object? nameAr = null,Object? nameEn = freezed,Object? paid = null,Object? tracksBalance = null,Object? requiresAttachment = null,Object? requiresHrApproval = null,Object? countsWeekends = null,Object? allowsHalfDay = null,Object? accrual = null,Object? carryOverMax = freezed,Object? expiresAfterMonths = freezed,Object? maxDaysPerRequest = freezed,Object? colorRole = null,Object? sortOrder = null,Object? active = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,tracksBalance: null == tracksBalance ? _self.tracksBalance : tracksBalance // ignore: cast_nullable_to_non_nullable
as bool,requiresAttachment: null == requiresAttachment ? _self.requiresAttachment : requiresAttachment // ignore: cast_nullable_to_non_nullable
as bool,requiresHrApproval: null == requiresHrApproval ? _self.requiresHrApproval : requiresHrApproval // ignore: cast_nullable_to_non_nullable
as bool,countsWeekends: null == countsWeekends ? _self.countsWeekends : countsWeekends // ignore: cast_nullable_to_non_nullable
as bool,allowsHalfDay: null == allowsHalfDay ? _self.allowsHalfDay : allowsHalfDay // ignore: cast_nullable_to_non_nullable
as bool,accrual: null == accrual ? _self.accrual : accrual // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,carryOverMax: freezed == carryOverMax ? _self.carryOverMax : carryOverMax // ignore: cast_nullable_to_non_nullable
as double?,expiresAfterMonths: freezed == expiresAfterMonths ? _self.expiresAfterMonths : expiresAfterMonths // ignore: cast_nullable_to_non_nullable
as int?,maxDaysPerRequest: freezed == maxDaysPerRequest ? _self.maxDaysPerRequest : maxDaysPerRequest // ignore: cast_nullable_to_non_nullable
as double?,colorRole: null == colorRole ? _self.colorRole : colorRole // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveType].
extension LeaveTypePatterns on LeaveType {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveType value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveType() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveType value)  $default,){
final _that = this;
switch (_that) {
case _LeaveType():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveType value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveType() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tenantId,  String code,  String nameAr,  String? nameEn,  bool paid,  bool tracksBalance,  bool requiresAttachment,  bool requiresHrApproval,  bool countsWeekends,  bool allowsHalfDay,  Map<String, dynamic> accrual,  double? carryOverMax,  int? expiresAfterMonths,  double? maxDaysPerRequest,  String colorRole,  int sortOrder,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveType() when $default != null:
return $default(_that.id,_that.tenantId,_that.code,_that.nameAr,_that.nameEn,_that.paid,_that.tracksBalance,_that.requiresAttachment,_that.requiresHrApproval,_that.countsWeekends,_that.allowsHalfDay,_that.accrual,_that.carryOverMax,_that.expiresAfterMonths,_that.maxDaysPerRequest,_that.colorRole,_that.sortOrder,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tenantId,  String code,  String nameAr,  String? nameEn,  bool paid,  bool tracksBalance,  bool requiresAttachment,  bool requiresHrApproval,  bool countsWeekends,  bool allowsHalfDay,  Map<String, dynamic> accrual,  double? carryOverMax,  int? expiresAfterMonths,  double? maxDaysPerRequest,  String colorRole,  int sortOrder,  bool active)  $default,) {final _that = this;
switch (_that) {
case _LeaveType():
return $default(_that.id,_that.tenantId,_that.code,_that.nameAr,_that.nameEn,_that.paid,_that.tracksBalance,_that.requiresAttachment,_that.requiresHrApproval,_that.countsWeekends,_that.allowsHalfDay,_that.accrual,_that.carryOverMax,_that.expiresAfterMonths,_that.maxDaysPerRequest,_that.colorRole,_that.sortOrder,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tenantId,  String code,  String nameAr,  String? nameEn,  bool paid,  bool tracksBalance,  bool requiresAttachment,  bool requiresHrApproval,  bool countsWeekends,  bool allowsHalfDay,  Map<String, dynamic> accrual,  double? carryOverMax,  int? expiresAfterMonths,  double? maxDaysPerRequest,  String colorRole,  int sortOrder,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _LeaveType() when $default != null:
return $default(_that.id,_that.tenantId,_that.code,_that.nameAr,_that.nameEn,_that.paid,_that.tracksBalance,_that.requiresAttachment,_that.requiresHrApproval,_that.countsWeekends,_that.allowsHalfDay,_that.accrual,_that.carryOverMax,_that.expiresAfterMonths,_that.maxDaysPerRequest,_that.colorRole,_that.sortOrder,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveType implements LeaveType {
  const _LeaveType({required this.id, required this.tenantId, required this.code, required this.nameAr, this.nameEn, this.paid = true, this.tracksBalance = true, this.requiresAttachment = false, this.requiresHrApproval = false, this.countsWeekends = false, this.allowsHalfDay = true, final  Map<String, dynamic> accrual = const <String, dynamic>{}, this.carryOverMax, this.expiresAfterMonths, this.maxDaysPerRequest, this.colorRole = 'leave', this.sortOrder = 0, this.active = true}): _accrual = accrual;
  factory _LeaveType.fromJson(Map<String, dynamic> json) => _$LeaveTypeFromJson(json);

@override final  String id;
@override final  String tenantId;
@override final  String code;
@override final  String nameAr;
@override final  String? nameEn;
@override@JsonKey() final  bool paid;
@override@JsonKey() final  bool tracksBalance;
@override@JsonKey() final  bool requiresAttachment;
@override@JsonKey() final  bool requiresHrApproval;
@override@JsonKey() final  bool countsWeekends;
@override@JsonKey() final  bool allowsHalfDay;
 final  Map<String, dynamic> _accrual;
@override@JsonKey() Map<String, dynamic> get accrual {
  if (_accrual is EqualUnmodifiableMapView) return _accrual;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_accrual);
}

@override final  double? carryOverMax;
@override final  int? expiresAfterMonths;
@override final  double? maxDaysPerRequest;
@override@JsonKey() final  String colorRole;
@override@JsonKey() final  int sortOrder;
@override@JsonKey() final  bool active;

/// Create a copy of LeaveType
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveTypeCopyWith<_LeaveType> get copyWith => __$LeaveTypeCopyWithImpl<_LeaveType>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveTypeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveType&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.code, code) || other.code == code)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.paid, paid) || other.paid == paid)&&(identical(other.tracksBalance, tracksBalance) || other.tracksBalance == tracksBalance)&&(identical(other.requiresAttachment, requiresAttachment) || other.requiresAttachment == requiresAttachment)&&(identical(other.requiresHrApproval, requiresHrApproval) || other.requiresHrApproval == requiresHrApproval)&&(identical(other.countsWeekends, countsWeekends) || other.countsWeekends == countsWeekends)&&(identical(other.allowsHalfDay, allowsHalfDay) || other.allowsHalfDay == allowsHalfDay)&&const DeepCollectionEquality().equals(other._accrual, _accrual)&&(identical(other.carryOverMax, carryOverMax) || other.carryOverMax == carryOverMax)&&(identical(other.expiresAfterMonths, expiresAfterMonths) || other.expiresAfterMonths == expiresAfterMonths)&&(identical(other.maxDaysPerRequest, maxDaysPerRequest) || other.maxDaysPerRequest == maxDaysPerRequest)&&(identical(other.colorRole, colorRole) || other.colorRole == colorRole)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,code,nameAr,nameEn,paid,tracksBalance,requiresAttachment,requiresHrApproval,countsWeekends,allowsHalfDay,const DeepCollectionEquality().hash(_accrual),carryOverMax,expiresAfterMonths,maxDaysPerRequest,colorRole,sortOrder,active);

@override
String toString() {
  return 'LeaveType(id: $id, tenantId: $tenantId, code: $code, nameAr: $nameAr, nameEn: $nameEn, paid: $paid, tracksBalance: $tracksBalance, requiresAttachment: $requiresAttachment, requiresHrApproval: $requiresHrApproval, countsWeekends: $countsWeekends, allowsHalfDay: $allowsHalfDay, accrual: $accrual, carryOverMax: $carryOverMax, expiresAfterMonths: $expiresAfterMonths, maxDaysPerRequest: $maxDaysPerRequest, colorRole: $colorRole, sortOrder: $sortOrder, active: $active)';
}


}

/// @nodoc
abstract mixin class _$LeaveTypeCopyWith<$Res> implements $LeaveTypeCopyWith<$Res> {
  factory _$LeaveTypeCopyWith(_LeaveType value, $Res Function(_LeaveType) _then) = __$LeaveTypeCopyWithImpl;
@override @useResult
$Res call({
 String id, String tenantId, String code, String nameAr, String? nameEn, bool paid, bool tracksBalance, bool requiresAttachment, bool requiresHrApproval, bool countsWeekends, bool allowsHalfDay, Map<String, dynamic> accrual, double? carryOverMax, int? expiresAfterMonths, double? maxDaysPerRequest, String colorRole, int sortOrder, bool active
});




}
/// @nodoc
class __$LeaveTypeCopyWithImpl<$Res>
    implements _$LeaveTypeCopyWith<$Res> {
  __$LeaveTypeCopyWithImpl(this._self, this._then);

  final _LeaveType _self;
  final $Res Function(_LeaveType) _then;

/// Create a copy of LeaveType
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? code = null,Object? nameAr = null,Object? nameEn = freezed,Object? paid = null,Object? tracksBalance = null,Object? requiresAttachment = null,Object? requiresHrApproval = null,Object? countsWeekends = null,Object? allowsHalfDay = null,Object? accrual = null,Object? carryOverMax = freezed,Object? expiresAfterMonths = freezed,Object? maxDaysPerRequest = freezed,Object? colorRole = null,Object? sortOrder = null,Object? active = null,}) {
  return _then(_LeaveType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,paid: null == paid ? _self.paid : paid // ignore: cast_nullable_to_non_nullable
as bool,tracksBalance: null == tracksBalance ? _self.tracksBalance : tracksBalance // ignore: cast_nullable_to_non_nullable
as bool,requiresAttachment: null == requiresAttachment ? _self.requiresAttachment : requiresAttachment // ignore: cast_nullable_to_non_nullable
as bool,requiresHrApproval: null == requiresHrApproval ? _self.requiresHrApproval : requiresHrApproval // ignore: cast_nullable_to_non_nullable
as bool,countsWeekends: null == countsWeekends ? _self.countsWeekends : countsWeekends // ignore: cast_nullable_to_non_nullable
as bool,allowsHalfDay: null == allowsHalfDay ? _self.allowsHalfDay : allowsHalfDay // ignore: cast_nullable_to_non_nullable
as bool,accrual: null == accrual ? _self._accrual : accrual // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,carryOverMax: freezed == carryOverMax ? _self.carryOverMax : carryOverMax // ignore: cast_nullable_to_non_nullable
as double?,expiresAfterMonths: freezed == expiresAfterMonths ? _self.expiresAfterMonths : expiresAfterMonths // ignore: cast_nullable_to_non_nullable
as int?,maxDaysPerRequest: freezed == maxDaysPerRequest ? _self.maxDaysPerRequest : maxDaysPerRequest // ignore: cast_nullable_to_non_nullable
as double?,colorRole: null == colorRole ? _self.colorRole : colorRole // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$LeaveBalance {

 String get id; String get employeeId; String get leaveTypeId; int get year; double get entitled; double get carried; double get adjusted; double get used; double get pending; double get available;
/// Create a copy of LeaveBalance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveBalanceCopyWith<LeaveBalance> get copyWith => _$LeaveBalanceCopyWithImpl<LeaveBalance>(this as LeaveBalance, _$identity);

  /// Serializes this LeaveBalance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveBalance&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.leaveTypeId, leaveTypeId) || other.leaveTypeId == leaveTypeId)&&(identical(other.year, year) || other.year == year)&&(identical(other.entitled, entitled) || other.entitled == entitled)&&(identical(other.carried, carried) || other.carried == carried)&&(identical(other.adjusted, adjusted) || other.adjusted == adjusted)&&(identical(other.used, used) || other.used == used)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.available, available) || other.available == available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,leaveTypeId,year,entitled,carried,adjusted,used,pending,available);

@override
String toString() {
  return 'LeaveBalance(id: $id, employeeId: $employeeId, leaveTypeId: $leaveTypeId, year: $year, entitled: $entitled, carried: $carried, adjusted: $adjusted, used: $used, pending: $pending, available: $available)';
}


}

/// @nodoc
abstract mixin class $LeaveBalanceCopyWith<$Res>  {
  factory $LeaveBalanceCopyWith(LeaveBalance value, $Res Function(LeaveBalance) _then) = _$LeaveBalanceCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, String leaveTypeId, int year, double entitled, double carried, double adjusted, double used, double pending, double available
});




}
/// @nodoc
class _$LeaveBalanceCopyWithImpl<$Res>
    implements $LeaveBalanceCopyWith<$Res> {
  _$LeaveBalanceCopyWithImpl(this._self, this._then);

  final LeaveBalance _self;
  final $Res Function(LeaveBalance) _then;

/// Create a copy of LeaveBalance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? leaveTypeId = null,Object? year = null,Object? entitled = null,Object? carried = null,Object? adjusted = null,Object? used = null,Object? pending = null,Object? available = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,leaveTypeId: null == leaveTypeId ? _self.leaveTypeId : leaveTypeId // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,entitled: null == entitled ? _self.entitled : entitled // ignore: cast_nullable_to_non_nullable
as double,carried: null == carried ? _self.carried : carried // ignore: cast_nullable_to_non_nullable
as double,adjusted: null == adjusted ? _self.adjusted : adjusted // ignore: cast_nullable_to_non_nullable
as double,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as double,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as double,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveBalance].
extension LeaveBalancePatterns on LeaveBalance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveBalance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveBalance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveBalance value)  $default,){
final _that = this;
switch (_that) {
case _LeaveBalance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveBalance value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveBalance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  String leaveTypeId,  int year,  double entitled,  double carried,  double adjusted,  double used,  double pending,  double available)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveBalance() when $default != null:
return $default(_that.id,_that.employeeId,_that.leaveTypeId,_that.year,_that.entitled,_that.carried,_that.adjusted,_that.used,_that.pending,_that.available);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  String leaveTypeId,  int year,  double entitled,  double carried,  double adjusted,  double used,  double pending,  double available)  $default,) {final _that = this;
switch (_that) {
case _LeaveBalance():
return $default(_that.id,_that.employeeId,_that.leaveTypeId,_that.year,_that.entitled,_that.carried,_that.adjusted,_that.used,_that.pending,_that.available);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  String leaveTypeId,  int year,  double entitled,  double carried,  double adjusted,  double used,  double pending,  double available)?  $default,) {final _that = this;
switch (_that) {
case _LeaveBalance() when $default != null:
return $default(_that.id,_that.employeeId,_that.leaveTypeId,_that.year,_that.entitled,_that.carried,_that.adjusted,_that.used,_that.pending,_that.available);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveBalance implements LeaveBalance {
  const _LeaveBalance({required this.id, required this.employeeId, required this.leaveTypeId, required this.year, this.entitled = 0, this.carried = 0, this.adjusted = 0, this.used = 0, this.pending = 0, this.available = 0});
  factory _LeaveBalance.fromJson(Map<String, dynamic> json) => _$LeaveBalanceFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  String leaveTypeId;
@override final  int year;
@override@JsonKey() final  double entitled;
@override@JsonKey() final  double carried;
@override@JsonKey() final  double adjusted;
@override@JsonKey() final  double used;
@override@JsonKey() final  double pending;
@override@JsonKey() final  double available;

/// Create a copy of LeaveBalance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveBalanceCopyWith<_LeaveBalance> get copyWith => __$LeaveBalanceCopyWithImpl<_LeaveBalance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveBalanceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveBalance&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.leaveTypeId, leaveTypeId) || other.leaveTypeId == leaveTypeId)&&(identical(other.year, year) || other.year == year)&&(identical(other.entitled, entitled) || other.entitled == entitled)&&(identical(other.carried, carried) || other.carried == carried)&&(identical(other.adjusted, adjusted) || other.adjusted == adjusted)&&(identical(other.used, used) || other.used == used)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.available, available) || other.available == available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,leaveTypeId,year,entitled,carried,adjusted,used,pending,available);

@override
String toString() {
  return 'LeaveBalance(id: $id, employeeId: $employeeId, leaveTypeId: $leaveTypeId, year: $year, entitled: $entitled, carried: $carried, adjusted: $adjusted, used: $used, pending: $pending, available: $available)';
}


}

/// @nodoc
abstract mixin class _$LeaveBalanceCopyWith<$Res> implements $LeaveBalanceCopyWith<$Res> {
  factory _$LeaveBalanceCopyWith(_LeaveBalance value, $Res Function(_LeaveBalance) _then) = __$LeaveBalanceCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, String leaveTypeId, int year, double entitled, double carried, double adjusted, double used, double pending, double available
});




}
/// @nodoc
class __$LeaveBalanceCopyWithImpl<$Res>
    implements _$LeaveBalanceCopyWith<$Res> {
  __$LeaveBalanceCopyWithImpl(this._self, this._then);

  final _LeaveBalance _self;
  final $Res Function(_LeaveBalance) _then;

/// Create a copy of LeaveBalance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? leaveTypeId = null,Object? year = null,Object? entitled = null,Object? carried = null,Object? adjusted = null,Object? used = null,Object? pending = null,Object? available = null,}) {
  return _then(_LeaveBalance(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,leaveTypeId: null == leaveTypeId ? _self.leaveTypeId : leaveTypeId // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,entitled: null == entitled ? _self.entitled : entitled // ignore: cast_nullable_to_non_nullable
as double,carried: null == carried ? _self.carried : carried // ignore: cast_nullable_to_non_nullable
as double,adjusted: null == adjusted ? _self.adjusted : adjusted // ignore: cast_nullable_to_non_nullable
as double,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as double,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as double,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$LeaveRequest {

 String get id; String get tenantId; String get employeeId; String get leaveTypeId; DateTime get startDate; DateTime get endDate; bool get halfDay; String? get halfDayPart; double get workingDays; String? get reason; String? get attachmentPath;@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus get status; String? get managerId; DateTime? get managerDecidedAt; String? get hrId; DateTime? get hrDecidedAt; String? get decisionNote; DateTime? get cancelledAt; DateTime? get createdAt;
/// Create a copy of LeaveRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveRequestCopyWith<LeaveRequest> get copyWith => _$LeaveRequestCopyWithImpl<LeaveRequest>(this as LeaveRequest, _$identity);

  /// Serializes this LeaveRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.leaveTypeId, leaveTypeId) || other.leaveTypeId == leaveTypeId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.halfDay, halfDay) || other.halfDay == halfDay)&&(identical(other.halfDayPart, halfDayPart) || other.halfDayPart == halfDayPart)&&(identical(other.workingDays, workingDays) || other.workingDays == workingDays)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.attachmentPath, attachmentPath) || other.attachmentPath == attachmentPath)&&(identical(other.status, status) || other.status == status)&&(identical(other.managerId, managerId) || other.managerId == managerId)&&(identical(other.managerDecidedAt, managerDecidedAt) || other.managerDecidedAt == managerDecidedAt)&&(identical(other.hrId, hrId) || other.hrId == hrId)&&(identical(other.hrDecidedAt, hrDecidedAt) || other.hrDecidedAt == hrDecidedAt)&&(identical(other.decisionNote, decisionNote) || other.decisionNote == decisionNote)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,tenantId,employeeId,leaveTypeId,startDate,endDate,halfDay,halfDayPart,workingDays,reason,attachmentPath,status,managerId,managerDecidedAt,hrId,hrDecidedAt,decisionNote,cancelledAt,createdAt]);

@override
String toString() {
  return 'LeaveRequest(id: $id, tenantId: $tenantId, employeeId: $employeeId, leaveTypeId: $leaveTypeId, startDate: $startDate, endDate: $endDate, halfDay: $halfDay, halfDayPart: $halfDayPart, workingDays: $workingDays, reason: $reason, attachmentPath: $attachmentPath, status: $status, managerId: $managerId, managerDecidedAt: $managerDecidedAt, hrId: $hrId, hrDecidedAt: $hrDecidedAt, decisionNote: $decisionNote, cancelledAt: $cancelledAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $LeaveRequestCopyWith<$Res>  {
  factory $LeaveRequestCopyWith(LeaveRequest value, $Res Function(LeaveRequest) _then) = _$LeaveRequestCopyWithImpl;
@useResult
$Res call({
 String id, String tenantId, String employeeId, String leaveTypeId, DateTime startDate, DateTime endDate, bool halfDay, String? halfDayPart, double workingDays, String? reason, String? attachmentPath,@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus status, String? managerId, DateTime? managerDecidedAt, String? hrId, DateTime? hrDecidedAt, String? decisionNote, DateTime? cancelledAt, DateTime? createdAt
});




}
/// @nodoc
class _$LeaveRequestCopyWithImpl<$Res>
    implements $LeaveRequestCopyWith<$Res> {
  _$LeaveRequestCopyWithImpl(this._self, this._then);

  final LeaveRequest _self;
  final $Res Function(LeaveRequest) _then;

/// Create a copy of LeaveRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? employeeId = null,Object? leaveTypeId = null,Object? startDate = null,Object? endDate = null,Object? halfDay = null,Object? halfDayPart = freezed,Object? workingDays = null,Object? reason = freezed,Object? attachmentPath = freezed,Object? status = null,Object? managerId = freezed,Object? managerDecidedAt = freezed,Object? hrId = freezed,Object? hrDecidedAt = freezed,Object? decisionNote = freezed,Object? cancelledAt = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,leaveTypeId: null == leaveTypeId ? _self.leaveTypeId : leaveTypeId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,halfDayPart: freezed == halfDayPart ? _self.halfDayPart : halfDayPart // ignore: cast_nullable_to_non_nullable
as String?,workingDays: null == workingDays ? _self.workingDays : workingDays // ignore: cast_nullable_to_non_nullable
as double,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,attachmentPath: freezed == attachmentPath ? _self.attachmentPath : attachmentPath // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,managerId: freezed == managerId ? _self.managerId : managerId // ignore: cast_nullable_to_non_nullable
as String?,managerDecidedAt: freezed == managerDecidedAt ? _self.managerDecidedAt : managerDecidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,hrId: freezed == hrId ? _self.hrId : hrId // ignore: cast_nullable_to_non_nullable
as String?,hrDecidedAt: freezed == hrDecidedAt ? _self.hrDecidedAt : hrDecidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decisionNote: freezed == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveRequest].
extension LeaveRequestPatterns on LeaveRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveRequest value)  $default,){
final _that = this;
switch (_that) {
case _LeaveRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveRequest value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tenantId,  String employeeId,  String leaveTypeId,  DateTime startDate,  DateTime endDate,  bool halfDay,  String? halfDayPart,  double workingDays,  String? reason,  String? attachmentPath, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status,  String? managerId,  DateTime? managerDecidedAt,  String? hrId,  DateTime? hrDecidedAt,  String? decisionNote,  DateTime? cancelledAt,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveRequest() when $default != null:
return $default(_that.id,_that.tenantId,_that.employeeId,_that.leaveTypeId,_that.startDate,_that.endDate,_that.halfDay,_that.halfDayPart,_that.workingDays,_that.reason,_that.attachmentPath,_that.status,_that.managerId,_that.managerDecidedAt,_that.hrId,_that.hrDecidedAt,_that.decisionNote,_that.cancelledAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tenantId,  String employeeId,  String leaveTypeId,  DateTime startDate,  DateTime endDate,  bool halfDay,  String? halfDayPart,  double workingDays,  String? reason,  String? attachmentPath, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status,  String? managerId,  DateTime? managerDecidedAt,  String? hrId,  DateTime? hrDecidedAt,  String? decisionNote,  DateTime? cancelledAt,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _LeaveRequest():
return $default(_that.id,_that.tenantId,_that.employeeId,_that.leaveTypeId,_that.startDate,_that.endDate,_that.halfDay,_that.halfDayPart,_that.workingDays,_that.reason,_that.attachmentPath,_that.status,_that.managerId,_that.managerDecidedAt,_that.hrId,_that.hrDecidedAt,_that.decisionNote,_that.cancelledAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tenantId,  String employeeId,  String leaveTypeId,  DateTime startDate,  DateTime endDate,  bool halfDay,  String? halfDayPart,  double workingDays,  String? reason,  String? attachmentPath, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status,  String? managerId,  DateTime? managerDecidedAt,  String? hrId,  DateTime? hrDecidedAt,  String? decisionNote,  DateTime? cancelledAt,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _LeaveRequest() when $default != null:
return $default(_that.id,_that.tenantId,_that.employeeId,_that.leaveTypeId,_that.startDate,_that.endDate,_that.halfDay,_that.halfDayPart,_that.workingDays,_that.reason,_that.attachmentPath,_that.status,_that.managerId,_that.managerDecidedAt,_that.hrId,_that.hrDecidedAt,_that.decisionNote,_that.cancelledAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveRequest implements LeaveRequest {
  const _LeaveRequest({required this.id, required this.tenantId, required this.employeeId, required this.leaveTypeId, required this.startDate, required this.endDate, this.halfDay = false, this.halfDayPart, required this.workingDays, this.reason, this.attachmentPath, @JsonKey(unknownEnumValue: RequestStatus.pendingManager) required this.status, this.managerId, this.managerDecidedAt, this.hrId, this.hrDecidedAt, this.decisionNote, this.cancelledAt, this.createdAt});
  factory _LeaveRequest.fromJson(Map<String, dynamic> json) => _$LeaveRequestFromJson(json);

@override final  String id;
@override final  String tenantId;
@override final  String employeeId;
@override final  String leaveTypeId;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override@JsonKey() final  bool halfDay;
@override final  String? halfDayPart;
@override final  double workingDays;
@override final  String? reason;
@override final  String? attachmentPath;
@override@JsonKey(unknownEnumValue: RequestStatus.pendingManager) final  RequestStatus status;
@override final  String? managerId;
@override final  DateTime? managerDecidedAt;
@override final  String? hrId;
@override final  DateTime? hrDecidedAt;
@override final  String? decisionNote;
@override final  DateTime? cancelledAt;
@override final  DateTime? createdAt;

/// Create a copy of LeaveRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveRequestCopyWith<_LeaveRequest> get copyWith => __$LeaveRequestCopyWithImpl<_LeaveRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveRequest&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.leaveTypeId, leaveTypeId) || other.leaveTypeId == leaveTypeId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.halfDay, halfDay) || other.halfDay == halfDay)&&(identical(other.halfDayPart, halfDayPart) || other.halfDayPart == halfDayPart)&&(identical(other.workingDays, workingDays) || other.workingDays == workingDays)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.attachmentPath, attachmentPath) || other.attachmentPath == attachmentPath)&&(identical(other.status, status) || other.status == status)&&(identical(other.managerId, managerId) || other.managerId == managerId)&&(identical(other.managerDecidedAt, managerDecidedAt) || other.managerDecidedAt == managerDecidedAt)&&(identical(other.hrId, hrId) || other.hrId == hrId)&&(identical(other.hrDecidedAt, hrDecidedAt) || other.hrDecidedAt == hrDecidedAt)&&(identical(other.decisionNote, decisionNote) || other.decisionNote == decisionNote)&&(identical(other.cancelledAt, cancelledAt) || other.cancelledAt == cancelledAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,tenantId,employeeId,leaveTypeId,startDate,endDate,halfDay,halfDayPart,workingDays,reason,attachmentPath,status,managerId,managerDecidedAt,hrId,hrDecidedAt,decisionNote,cancelledAt,createdAt]);

@override
String toString() {
  return 'LeaveRequest(id: $id, tenantId: $tenantId, employeeId: $employeeId, leaveTypeId: $leaveTypeId, startDate: $startDate, endDate: $endDate, halfDay: $halfDay, halfDayPart: $halfDayPart, workingDays: $workingDays, reason: $reason, attachmentPath: $attachmentPath, status: $status, managerId: $managerId, managerDecidedAt: $managerDecidedAt, hrId: $hrId, hrDecidedAt: $hrDecidedAt, decisionNote: $decisionNote, cancelledAt: $cancelledAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$LeaveRequestCopyWith<$Res> implements $LeaveRequestCopyWith<$Res> {
  factory _$LeaveRequestCopyWith(_LeaveRequest value, $Res Function(_LeaveRequest) _then) = __$LeaveRequestCopyWithImpl;
@override @useResult
$Res call({
 String id, String tenantId, String employeeId, String leaveTypeId, DateTime startDate, DateTime endDate, bool halfDay, String? halfDayPart, double workingDays, String? reason, String? attachmentPath,@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus status, String? managerId, DateTime? managerDecidedAt, String? hrId, DateTime? hrDecidedAt, String? decisionNote, DateTime? cancelledAt, DateTime? createdAt
});




}
/// @nodoc
class __$LeaveRequestCopyWithImpl<$Res>
    implements _$LeaveRequestCopyWith<$Res> {
  __$LeaveRequestCopyWithImpl(this._self, this._then);

  final _LeaveRequest _self;
  final $Res Function(_LeaveRequest) _then;

/// Create a copy of LeaveRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? employeeId = null,Object? leaveTypeId = null,Object? startDate = null,Object? endDate = null,Object? halfDay = null,Object? halfDayPart = freezed,Object? workingDays = null,Object? reason = freezed,Object? attachmentPath = freezed,Object? status = null,Object? managerId = freezed,Object? managerDecidedAt = freezed,Object? hrId = freezed,Object? hrDecidedAt = freezed,Object? decisionNote = freezed,Object? cancelledAt = freezed,Object? createdAt = freezed,}) {
  return _then(_LeaveRequest(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,leaveTypeId: null == leaveTypeId ? _self.leaveTypeId : leaveTypeId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,halfDayPart: freezed == halfDayPart ? _self.halfDayPart : halfDayPart // ignore: cast_nullable_to_non_nullable
as String?,workingDays: null == workingDays ? _self.workingDays : workingDays // ignore: cast_nullable_to_non_nullable
as double,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,attachmentPath: freezed == attachmentPath ? _self.attachmentPath : attachmentPath // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,managerId: freezed == managerId ? _self.managerId : managerId // ignore: cast_nullable_to_non_nullable
as String?,managerDecidedAt: freezed == managerDecidedAt ? _self.managerDecidedAt : managerDecidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,hrId: freezed == hrId ? _self.hrId : hrId // ignore: cast_nullable_to_non_nullable
as String?,hrDecidedAt: freezed == hrDecidedAt ? _self.hrDecidedAt : hrDecidedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,decisionNote: freezed == decisionNote ? _self.decisionNote : decisionNote // ignore: cast_nullable_to_non_nullable
as String?,cancelledAt: freezed == cancelledAt ? _self.cancelledAt : cancelledAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$Holiday {

 String get id; DateTime get date; String get nameAr; String? get nameEn;
/// Create a copy of Holiday
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HolidayCopyWith<Holiday> get copyWith => _$HolidayCopyWithImpl<Holiday>(this as Holiday, _$identity);

  /// Serializes this Holiday to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Holiday&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,date,nameAr,nameEn);

@override
String toString() {
  return 'Holiday(id: $id, date: $date, nameAr: $nameAr, nameEn: $nameEn)';
}


}

/// @nodoc
abstract mixin class $HolidayCopyWith<$Res>  {
  factory $HolidayCopyWith(Holiday value, $Res Function(Holiday) _then) = _$HolidayCopyWithImpl;
@useResult
$Res call({
 String id, DateTime date, String nameAr, String? nameEn
});




}
/// @nodoc
class _$HolidayCopyWithImpl<$Res>
    implements $HolidayCopyWith<$Res> {
  _$HolidayCopyWithImpl(this._self, this._then);

  final Holiday _self;
  final $Res Function(Holiday) _then;

/// Create a copy of Holiday
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? date = null,Object? nameAr = null,Object? nameEn = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Holiday].
extension HolidayPatterns on Holiday {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Holiday value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Holiday() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Holiday value)  $default,){
final _that = this;
switch (_that) {
case _Holiday():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Holiday value)?  $default,){
final _that = this;
switch (_that) {
case _Holiday() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime date,  String nameAr,  String? nameEn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Holiday() when $default != null:
return $default(_that.id,_that.date,_that.nameAr,_that.nameEn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime date,  String nameAr,  String? nameEn)  $default,) {final _that = this;
switch (_that) {
case _Holiday():
return $default(_that.id,_that.date,_that.nameAr,_that.nameEn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime date,  String nameAr,  String? nameEn)?  $default,) {final _that = this;
switch (_that) {
case _Holiday() when $default != null:
return $default(_that.id,_that.date,_that.nameAr,_that.nameEn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Holiday implements Holiday {
  const _Holiday({required this.id, required this.date, required this.nameAr, this.nameEn});
  factory _Holiday.fromJson(Map<String, dynamic> json) => _$HolidayFromJson(json);

@override final  String id;
@override final  DateTime date;
@override final  String nameAr;
@override final  String? nameEn;

/// Create a copy of Holiday
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HolidayCopyWith<_Holiday> get copyWith => __$HolidayCopyWithImpl<_Holiday>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HolidayToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Holiday&&(identical(other.id, id) || other.id == id)&&(identical(other.date, date) || other.date == date)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,date,nameAr,nameEn);

@override
String toString() {
  return 'Holiday(id: $id, date: $date, nameAr: $nameAr, nameEn: $nameEn)';
}


}

/// @nodoc
abstract mixin class _$HolidayCopyWith<$Res> implements $HolidayCopyWith<$Res> {
  factory _$HolidayCopyWith(_Holiday value, $Res Function(_Holiday) _then) = __$HolidayCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime date, String nameAr, String? nameEn
});




}
/// @nodoc
class __$HolidayCopyWithImpl<$Res>
    implements _$HolidayCopyWith<$Res> {
  __$HolidayCopyWithImpl(this._self, this._then);

  final _Holiday _self;
  final $Res Function(_Holiday) _then;

/// Create a copy of Holiday
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? date = null,Object? nameAr = null,Object? nameEn = freezed,}) {
  return _then(_Holiday(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LeaveCalendarEntry {

 String get id; String get employeeId; String get leaveTypeId; DateTime get startDate; DateTime get endDate; bool get halfDay;@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus get status; String? get departmentId; String? get managerId;
/// Create a copy of LeaveCalendarEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveCalendarEntryCopyWith<LeaveCalendarEntry> get copyWith => _$LeaveCalendarEntryCopyWithImpl<LeaveCalendarEntry>(this as LeaveCalendarEntry, _$identity);

  /// Serializes this LeaveCalendarEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveCalendarEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.leaveTypeId, leaveTypeId) || other.leaveTypeId == leaveTypeId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.halfDay, halfDay) || other.halfDay == halfDay)&&(identical(other.status, status) || other.status == status)&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.managerId, managerId) || other.managerId == managerId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,leaveTypeId,startDate,endDate,halfDay,status,departmentId,managerId);

@override
String toString() {
  return 'LeaveCalendarEntry(id: $id, employeeId: $employeeId, leaveTypeId: $leaveTypeId, startDate: $startDate, endDate: $endDate, halfDay: $halfDay, status: $status, departmentId: $departmentId, managerId: $managerId)';
}


}

/// @nodoc
abstract mixin class $LeaveCalendarEntryCopyWith<$Res>  {
  factory $LeaveCalendarEntryCopyWith(LeaveCalendarEntry value, $Res Function(LeaveCalendarEntry) _then) = _$LeaveCalendarEntryCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, String leaveTypeId, DateTime startDate, DateTime endDate, bool halfDay,@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus status, String? departmentId, String? managerId
});




}
/// @nodoc
class _$LeaveCalendarEntryCopyWithImpl<$Res>
    implements $LeaveCalendarEntryCopyWith<$Res> {
  _$LeaveCalendarEntryCopyWithImpl(this._self, this._then);

  final LeaveCalendarEntry _self;
  final $Res Function(LeaveCalendarEntry) _then;

/// Create a copy of LeaveCalendarEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? leaveTypeId = null,Object? startDate = null,Object? endDate = null,Object? halfDay = null,Object? status = null,Object? departmentId = freezed,Object? managerId = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,leaveTypeId: null == leaveTypeId ? _self.leaveTypeId : leaveTypeId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,departmentId: freezed == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as String?,managerId: freezed == managerId ? _self.managerId : managerId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveCalendarEntry].
extension LeaveCalendarEntryPatterns on LeaveCalendarEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveCalendarEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveCalendarEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveCalendarEntry value)  $default,){
final _that = this;
switch (_that) {
case _LeaveCalendarEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveCalendarEntry value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveCalendarEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  String leaveTypeId,  DateTime startDate,  DateTime endDate,  bool halfDay, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status,  String? departmentId,  String? managerId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveCalendarEntry() when $default != null:
return $default(_that.id,_that.employeeId,_that.leaveTypeId,_that.startDate,_that.endDate,_that.halfDay,_that.status,_that.departmentId,_that.managerId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  String leaveTypeId,  DateTime startDate,  DateTime endDate,  bool halfDay, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status,  String? departmentId,  String? managerId)  $default,) {final _that = this;
switch (_that) {
case _LeaveCalendarEntry():
return $default(_that.id,_that.employeeId,_that.leaveTypeId,_that.startDate,_that.endDate,_that.halfDay,_that.status,_that.departmentId,_that.managerId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  String leaveTypeId,  DateTime startDate,  DateTime endDate,  bool halfDay, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status,  String? departmentId,  String? managerId)?  $default,) {final _that = this;
switch (_that) {
case _LeaveCalendarEntry() when $default != null:
return $default(_that.id,_that.employeeId,_that.leaveTypeId,_that.startDate,_that.endDate,_that.halfDay,_that.status,_that.departmentId,_that.managerId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveCalendarEntry implements LeaveCalendarEntry {
  const _LeaveCalendarEntry({required this.id, required this.employeeId, required this.leaveTypeId, required this.startDate, required this.endDate, this.halfDay = false, @JsonKey(unknownEnumValue: RequestStatus.pendingManager) required this.status, this.departmentId, this.managerId});
  factory _LeaveCalendarEntry.fromJson(Map<String, dynamic> json) => _$LeaveCalendarEntryFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  String leaveTypeId;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override@JsonKey() final  bool halfDay;
@override@JsonKey(unknownEnumValue: RequestStatus.pendingManager) final  RequestStatus status;
@override final  String? departmentId;
@override final  String? managerId;

/// Create a copy of LeaveCalendarEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveCalendarEntryCopyWith<_LeaveCalendarEntry> get copyWith => __$LeaveCalendarEntryCopyWithImpl<_LeaveCalendarEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveCalendarEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveCalendarEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.leaveTypeId, leaveTypeId) || other.leaveTypeId == leaveTypeId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.halfDay, halfDay) || other.halfDay == halfDay)&&(identical(other.status, status) || other.status == status)&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.managerId, managerId) || other.managerId == managerId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,leaveTypeId,startDate,endDate,halfDay,status,departmentId,managerId);

@override
String toString() {
  return 'LeaveCalendarEntry(id: $id, employeeId: $employeeId, leaveTypeId: $leaveTypeId, startDate: $startDate, endDate: $endDate, halfDay: $halfDay, status: $status, departmentId: $departmentId, managerId: $managerId)';
}


}

/// @nodoc
abstract mixin class _$LeaveCalendarEntryCopyWith<$Res> implements $LeaveCalendarEntryCopyWith<$Res> {
  factory _$LeaveCalendarEntryCopyWith(_LeaveCalendarEntry value, $Res Function(_LeaveCalendarEntry) _then) = __$LeaveCalendarEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, String leaveTypeId, DateTime startDate, DateTime endDate, bool halfDay,@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus status, String? departmentId, String? managerId
});




}
/// @nodoc
class __$LeaveCalendarEntryCopyWithImpl<$Res>
    implements _$LeaveCalendarEntryCopyWith<$Res> {
  __$LeaveCalendarEntryCopyWithImpl(this._self, this._then);

  final _LeaveCalendarEntry _self;
  final $Res Function(_LeaveCalendarEntry) _then;

/// Create a copy of LeaveCalendarEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? leaveTypeId = null,Object? startDate = null,Object? endDate = null,Object? halfDay = null,Object? status = null,Object? departmentId = freezed,Object? managerId = freezed,}) {
  return _then(_LeaveCalendarEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,leaveTypeId: null == leaveTypeId ? _self.leaveTypeId : leaveTypeId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,departmentId: freezed == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as String?,managerId: freezed == managerId ? _self.managerId : managerId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LeaveConflict {

 String get employeeId; String get fullNameAr; String? get fullNameEn; DateTime get startDate; DateTime get endDate;@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus get status;
/// Create a copy of LeaveConflict
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveConflictCopyWith<LeaveConflict> get copyWith => _$LeaveConflictCopyWithImpl<LeaveConflict>(this as LeaveConflict, _$identity);

  /// Serializes this LeaveConflict to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveConflict&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,employeeId,fullNameAr,fullNameEn,startDate,endDate,status);

@override
String toString() {
  return 'LeaveConflict(employeeId: $employeeId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, startDate: $startDate, endDate: $endDate, status: $status)';
}


}

/// @nodoc
abstract mixin class $LeaveConflictCopyWith<$Res>  {
  factory $LeaveConflictCopyWith(LeaveConflict value, $Res Function(LeaveConflict) _then) = _$LeaveConflictCopyWithImpl;
@useResult
$Res call({
 String employeeId, String fullNameAr, String? fullNameEn, DateTime startDate, DateTime endDate,@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus status
});




}
/// @nodoc
class _$LeaveConflictCopyWithImpl<$Res>
    implements $LeaveConflictCopyWith<$Res> {
  _$LeaveConflictCopyWithImpl(this._self, this._then);

  final LeaveConflict _self;
  final $Res Function(LeaveConflict) _then;

/// Create a copy of LeaveConflict
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? fullNameAr = null,Object? fullNameEn = freezed,Object? startDate = null,Object? endDate = null,Object? status = null,}) {
  return _then(_self.copyWith(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveConflict].
extension LeaveConflictPatterns on LeaveConflict {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveConflict value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveConflict() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveConflict value)  $default,){
final _that = this;
switch (_that) {
case _LeaveConflict():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveConflict value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveConflict() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  String fullNameAr,  String? fullNameEn,  DateTime startDate,  DateTime endDate, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveConflict() when $default != null:
return $default(_that.employeeId,_that.fullNameAr,_that.fullNameEn,_that.startDate,_that.endDate,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  String fullNameAr,  String? fullNameEn,  DateTime startDate,  DateTime endDate, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status)  $default,) {final _that = this;
switch (_that) {
case _LeaveConflict():
return $default(_that.employeeId,_that.fullNameAr,_that.fullNameEn,_that.startDate,_that.endDate,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  String fullNameAr,  String? fullNameEn,  DateTime startDate,  DateTime endDate, @JsonKey(unknownEnumValue: RequestStatus.pendingManager)  RequestStatus status)?  $default,) {final _that = this;
switch (_that) {
case _LeaveConflict() when $default != null:
return $default(_that.employeeId,_that.fullNameAr,_that.fullNameEn,_that.startDate,_that.endDate,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveConflict implements LeaveConflict {
  const _LeaveConflict({required this.employeeId, required this.fullNameAr, this.fullNameEn, required this.startDate, required this.endDate, @JsonKey(unknownEnumValue: RequestStatus.pendingManager) required this.status});
  factory _LeaveConflict.fromJson(Map<String, dynamic> json) => _$LeaveConflictFromJson(json);

@override final  String employeeId;
@override final  String fullNameAr;
@override final  String? fullNameEn;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override@JsonKey(unknownEnumValue: RequestStatus.pendingManager) final  RequestStatus status;

/// Create a copy of LeaveConflict
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveConflictCopyWith<_LeaveConflict> get copyWith => __$LeaveConflictCopyWithImpl<_LeaveConflict>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveConflictToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveConflict&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,employeeId,fullNameAr,fullNameEn,startDate,endDate,status);

@override
String toString() {
  return 'LeaveConflict(employeeId: $employeeId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, startDate: $startDate, endDate: $endDate, status: $status)';
}


}

/// @nodoc
abstract mixin class _$LeaveConflictCopyWith<$Res> implements $LeaveConflictCopyWith<$Res> {
  factory _$LeaveConflictCopyWith(_LeaveConflict value, $Res Function(_LeaveConflict) _then) = __$LeaveConflictCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, String fullNameAr, String? fullNameEn, DateTime startDate, DateTime endDate,@JsonKey(unknownEnumValue: RequestStatus.pendingManager) RequestStatus status
});




}
/// @nodoc
class __$LeaveConflictCopyWithImpl<$Res>
    implements _$LeaveConflictCopyWith<$Res> {
  __$LeaveConflictCopyWithImpl(this._self, this._then);

  final _LeaveConflict _self;
  final $Res Function(_LeaveConflict) _then;

/// Create a copy of LeaveConflict
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? fullNameAr = null,Object? fullNameEn = freezed,Object? startDate = null,Object? endDate = null,Object? status = null,}) {
  return _then(_LeaveConflict(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as RequestStatus,
  ));
}


}


/// @nodoc
mixin _$LeaveTeam {

 String get departmentId; int get size; int? get minPresent; int? get minPresence; bool get ok;
/// Create a copy of LeaveTeam
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaveTeamCopyWith<LeaveTeam> get copyWith => _$LeaveTeamCopyWithImpl<LeaveTeam>(this as LeaveTeam, _$identity);

  /// Serializes this LeaveTeam to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeaveTeam&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.size, size) || other.size == size)&&(identical(other.minPresent, minPresent) || other.minPresent == minPresent)&&(identical(other.minPresence, minPresence) || other.minPresence == minPresence)&&(identical(other.ok, ok) || other.ok == ok));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,departmentId,size,minPresent,minPresence,ok);

@override
String toString() {
  return 'LeaveTeam(departmentId: $departmentId, size: $size, minPresent: $minPresent, minPresence: $minPresence, ok: $ok)';
}


}

/// @nodoc
abstract mixin class $LeaveTeamCopyWith<$Res>  {
  factory $LeaveTeamCopyWith(LeaveTeam value, $Res Function(LeaveTeam) _then) = _$LeaveTeamCopyWithImpl;
@useResult
$Res call({
 String departmentId, int size, int? minPresent, int? minPresence, bool ok
});




}
/// @nodoc
class _$LeaveTeamCopyWithImpl<$Res>
    implements $LeaveTeamCopyWith<$Res> {
  _$LeaveTeamCopyWithImpl(this._self, this._then);

  final LeaveTeam _self;
  final $Res Function(LeaveTeam) _then;

/// Create a copy of LeaveTeam
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? departmentId = null,Object? size = null,Object? minPresent = freezed,Object? minPresence = freezed,Object? ok = null,}) {
  return _then(_self.copyWith(
departmentId: null == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,minPresent: freezed == minPresent ? _self.minPresent : minPresent // ignore: cast_nullable_to_non_nullable
as int?,minPresence: freezed == minPresence ? _self.minPresence : minPresence // ignore: cast_nullable_to_non_nullable
as int?,ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LeaveTeam].
extension LeaveTeamPatterns on LeaveTeam {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeaveTeam value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeaveTeam() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeaveTeam value)  $default,){
final _that = this;
switch (_that) {
case _LeaveTeam():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeaveTeam value)?  $default,){
final _that = this;
switch (_that) {
case _LeaveTeam() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String departmentId,  int size,  int? minPresent,  int? minPresence,  bool ok)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeaveTeam() when $default != null:
return $default(_that.departmentId,_that.size,_that.minPresent,_that.minPresence,_that.ok);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String departmentId,  int size,  int? minPresent,  int? minPresence,  bool ok)  $default,) {final _that = this;
switch (_that) {
case _LeaveTeam():
return $default(_that.departmentId,_that.size,_that.minPresent,_that.minPresence,_that.ok);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String departmentId,  int size,  int? minPresent,  int? minPresence,  bool ok)?  $default,) {final _that = this;
switch (_that) {
case _LeaveTeam() when $default != null:
return $default(_that.departmentId,_that.size,_that.minPresent,_that.minPresence,_that.ok);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeaveTeam implements LeaveTeam {
  const _LeaveTeam({required this.departmentId, required this.size, this.minPresent, this.minPresence, this.ok = true});
  factory _LeaveTeam.fromJson(Map<String, dynamic> json) => _$LeaveTeamFromJson(json);

@override final  String departmentId;
@override final  int size;
@override final  int? minPresent;
@override final  int? minPresence;
@override@JsonKey() final  bool ok;

/// Create a copy of LeaveTeam
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaveTeamCopyWith<_LeaveTeam> get copyWith => __$LeaveTeamCopyWithImpl<_LeaveTeam>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeaveTeamToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeaveTeam&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.size, size) || other.size == size)&&(identical(other.minPresent, minPresent) || other.minPresent == minPresent)&&(identical(other.minPresence, minPresence) || other.minPresence == minPresence)&&(identical(other.ok, ok) || other.ok == ok));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,departmentId,size,minPresent,minPresence,ok);

@override
String toString() {
  return 'LeaveTeam(departmentId: $departmentId, size: $size, minPresent: $minPresent, minPresence: $minPresence, ok: $ok)';
}


}

/// @nodoc
abstract mixin class _$LeaveTeamCopyWith<$Res> implements $LeaveTeamCopyWith<$Res> {
  factory _$LeaveTeamCopyWith(_LeaveTeam value, $Res Function(_LeaveTeam) _then) = __$LeaveTeamCopyWithImpl;
@override @useResult
$Res call({
 String departmentId, int size, int? minPresent, int? minPresence, bool ok
});




}
/// @nodoc
class __$LeaveTeamCopyWithImpl<$Res>
    implements _$LeaveTeamCopyWith<$Res> {
  __$LeaveTeamCopyWithImpl(this._self, this._then);

  final _LeaveTeam _self;
  final $Res Function(_LeaveTeam) _then;

/// Create a copy of LeaveTeam
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? departmentId = null,Object? size = null,Object? minPresent = freezed,Object? minPresence = freezed,Object? ok = null,}) {
  return _then(_LeaveTeam(
departmentId: null == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,minPresent: freezed == minPresent ? _self.minPresent : minPresent // ignore: cast_nullable_to_non_nullable
as int?,minPresence: freezed == minPresence ? _self.minPresence : minPresence // ignore: cast_nullable_to_non_nullable
as int?,ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$ApprovalStep {

 String get step; String? get employeeId; String? get fullNameAr; String? get fullNameEn;
/// Create a copy of ApprovalStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApprovalStepCopyWith<ApprovalStep> get copyWith => _$ApprovalStepCopyWithImpl<ApprovalStep>(this as ApprovalStep, _$identity);

  /// Serializes this ApprovalStep to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApprovalStep&&(identical(other.step, step) || other.step == step)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,step,employeeId,fullNameAr,fullNameEn);

@override
String toString() {
  return 'ApprovalStep(step: $step, employeeId: $employeeId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn)';
}


}

/// @nodoc
abstract mixin class $ApprovalStepCopyWith<$Res>  {
  factory $ApprovalStepCopyWith(ApprovalStep value, $Res Function(ApprovalStep) _then) = _$ApprovalStepCopyWithImpl;
@useResult
$Res call({
 String step, String? employeeId, String? fullNameAr, String? fullNameEn
});




}
/// @nodoc
class _$ApprovalStepCopyWithImpl<$Res>
    implements $ApprovalStepCopyWith<$Res> {
  _$ApprovalStepCopyWithImpl(this._self, this._then);

  final ApprovalStep _self;
  final $Res Function(ApprovalStep) _then;

/// Create a copy of ApprovalStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? employeeId = freezed,Object? fullNameAr = freezed,Object? fullNameEn = freezed,}) {
  return _then(_self.copyWith(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as String,employeeId: freezed == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String?,fullNameAr: freezed == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String?,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApprovalStep].
extension ApprovalStepPatterns on ApprovalStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApprovalStep value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApprovalStep() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApprovalStep value)  $default,){
final _that = this;
switch (_that) {
case _ApprovalStep():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApprovalStep value)?  $default,){
final _that = this;
switch (_that) {
case _ApprovalStep() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String step,  String? employeeId,  String? fullNameAr,  String? fullNameEn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApprovalStep() when $default != null:
return $default(_that.step,_that.employeeId,_that.fullNameAr,_that.fullNameEn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String step,  String? employeeId,  String? fullNameAr,  String? fullNameEn)  $default,) {final _that = this;
switch (_that) {
case _ApprovalStep():
return $default(_that.step,_that.employeeId,_that.fullNameAr,_that.fullNameEn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String step,  String? employeeId,  String? fullNameAr,  String? fullNameEn)?  $default,) {final _that = this;
switch (_that) {
case _ApprovalStep() when $default != null:
return $default(_that.step,_that.employeeId,_that.fullNameAr,_that.fullNameEn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ApprovalStep implements ApprovalStep {
  const _ApprovalStep({required this.step, this.employeeId, this.fullNameAr, this.fullNameEn});
  factory _ApprovalStep.fromJson(Map<String, dynamic> json) => _$ApprovalStepFromJson(json);

@override final  String step;
@override final  String? employeeId;
@override final  String? fullNameAr;
@override final  String? fullNameEn;

/// Create a copy of ApprovalStep
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApprovalStepCopyWith<_ApprovalStep> get copyWith => __$ApprovalStepCopyWithImpl<_ApprovalStep>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApprovalStepToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApprovalStep&&(identical(other.step, step) || other.step == step)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,step,employeeId,fullNameAr,fullNameEn);

@override
String toString() {
  return 'ApprovalStep(step: $step, employeeId: $employeeId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn)';
}


}

/// @nodoc
abstract mixin class _$ApprovalStepCopyWith<$Res> implements $ApprovalStepCopyWith<$Res> {
  factory _$ApprovalStepCopyWith(_ApprovalStep value, $Res Function(_ApprovalStep) _then) = __$ApprovalStepCopyWithImpl;
@override @useResult
$Res call({
 String step, String? employeeId, String? fullNameAr, String? fullNameEn
});




}
/// @nodoc
class __$ApprovalStepCopyWithImpl<$Res>
    implements _$ApprovalStepCopyWith<$Res> {
  __$ApprovalStepCopyWithImpl(this._self, this._then);

  final _ApprovalStep _self;
  final $Res Function(_ApprovalStep) _then;

/// Create a copy of ApprovalStep
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? employeeId = freezed,Object? fullNameAr = freezed,Object? fullNameEn = freezed,}) {
  return _then(_ApprovalStep(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as String,employeeId: freezed == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String?,fullNameAr: freezed == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String?,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$LeavePreview {

 String get leaveTypeId; DateTime get startDate; DateTime get endDate; bool get halfDay; double get workingDays; bool get tracksBalance; double? get balanceBefore; double? get balanceAfter; bool get requiresAttachment; List<LeaveConflict> get conflicts; LeaveTeam? get team; List<ApprovalStep> get approvalPath; List<String> get errors; bool get canSubmit;
/// Create a copy of LeavePreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeavePreviewCopyWith<LeavePreview> get copyWith => _$LeavePreviewCopyWithImpl<LeavePreview>(this as LeavePreview, _$identity);

  /// Serializes this LeavePreview to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeavePreview&&(identical(other.leaveTypeId, leaveTypeId) || other.leaveTypeId == leaveTypeId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.halfDay, halfDay) || other.halfDay == halfDay)&&(identical(other.workingDays, workingDays) || other.workingDays == workingDays)&&(identical(other.tracksBalance, tracksBalance) || other.tracksBalance == tracksBalance)&&(identical(other.balanceBefore, balanceBefore) || other.balanceBefore == balanceBefore)&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.requiresAttachment, requiresAttachment) || other.requiresAttachment == requiresAttachment)&&const DeepCollectionEquality().equals(other.conflicts, conflicts)&&(identical(other.team, team) || other.team == team)&&const DeepCollectionEquality().equals(other.approvalPath, approvalPath)&&const DeepCollectionEquality().equals(other.errors, errors)&&(identical(other.canSubmit, canSubmit) || other.canSubmit == canSubmit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,leaveTypeId,startDate,endDate,halfDay,workingDays,tracksBalance,balanceBefore,balanceAfter,requiresAttachment,const DeepCollectionEquality().hash(conflicts),team,const DeepCollectionEquality().hash(approvalPath),const DeepCollectionEquality().hash(errors),canSubmit);

@override
String toString() {
  return 'LeavePreview(leaveTypeId: $leaveTypeId, startDate: $startDate, endDate: $endDate, halfDay: $halfDay, workingDays: $workingDays, tracksBalance: $tracksBalance, balanceBefore: $balanceBefore, balanceAfter: $balanceAfter, requiresAttachment: $requiresAttachment, conflicts: $conflicts, team: $team, approvalPath: $approvalPath, errors: $errors, canSubmit: $canSubmit)';
}


}

/// @nodoc
abstract mixin class $LeavePreviewCopyWith<$Res>  {
  factory $LeavePreviewCopyWith(LeavePreview value, $Res Function(LeavePreview) _then) = _$LeavePreviewCopyWithImpl;
@useResult
$Res call({
 String leaveTypeId, DateTime startDate, DateTime endDate, bool halfDay, double workingDays, bool tracksBalance, double? balanceBefore, double? balanceAfter, bool requiresAttachment, List<LeaveConflict> conflicts, LeaveTeam? team, List<ApprovalStep> approvalPath, List<String> errors, bool canSubmit
});


$LeaveTeamCopyWith<$Res>? get team;

}
/// @nodoc
class _$LeavePreviewCopyWithImpl<$Res>
    implements $LeavePreviewCopyWith<$Res> {
  _$LeavePreviewCopyWithImpl(this._self, this._then);

  final LeavePreview _self;
  final $Res Function(LeavePreview) _then;

/// Create a copy of LeavePreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? leaveTypeId = null,Object? startDate = null,Object? endDate = null,Object? halfDay = null,Object? workingDays = null,Object? tracksBalance = null,Object? balanceBefore = freezed,Object? balanceAfter = freezed,Object? requiresAttachment = null,Object? conflicts = null,Object? team = freezed,Object? approvalPath = null,Object? errors = null,Object? canSubmit = null,}) {
  return _then(_self.copyWith(
leaveTypeId: null == leaveTypeId ? _self.leaveTypeId : leaveTypeId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,workingDays: null == workingDays ? _self.workingDays : workingDays // ignore: cast_nullable_to_non_nullable
as double,tracksBalance: null == tracksBalance ? _self.tracksBalance : tracksBalance // ignore: cast_nullable_to_non_nullable
as bool,balanceBefore: freezed == balanceBefore ? _self.balanceBefore : balanceBefore // ignore: cast_nullable_to_non_nullable
as double?,balanceAfter: freezed == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as double?,requiresAttachment: null == requiresAttachment ? _self.requiresAttachment : requiresAttachment // ignore: cast_nullable_to_non_nullable
as bool,conflicts: null == conflicts ? _self.conflicts : conflicts // ignore: cast_nullable_to_non_nullable
as List<LeaveConflict>,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as LeaveTeam?,approvalPath: null == approvalPath ? _self.approvalPath : approvalPath // ignore: cast_nullable_to_non_nullable
as List<ApprovalStep>,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,canSubmit: null == canSubmit ? _self.canSubmit : canSubmit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of LeavePreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveTeamCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $LeaveTeamCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}
}


/// Adds pattern-matching-related methods to [LeavePreview].
extension LeavePreviewPatterns on LeavePreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeavePreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeavePreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeavePreview value)  $default,){
final _that = this;
switch (_that) {
case _LeavePreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeavePreview value)?  $default,){
final _that = this;
switch (_that) {
case _LeavePreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String leaveTypeId,  DateTime startDate,  DateTime endDate,  bool halfDay,  double workingDays,  bool tracksBalance,  double? balanceBefore,  double? balanceAfter,  bool requiresAttachment,  List<LeaveConflict> conflicts,  LeaveTeam? team,  List<ApprovalStep> approvalPath,  List<String> errors,  bool canSubmit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeavePreview() when $default != null:
return $default(_that.leaveTypeId,_that.startDate,_that.endDate,_that.halfDay,_that.workingDays,_that.tracksBalance,_that.balanceBefore,_that.balanceAfter,_that.requiresAttachment,_that.conflicts,_that.team,_that.approvalPath,_that.errors,_that.canSubmit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String leaveTypeId,  DateTime startDate,  DateTime endDate,  bool halfDay,  double workingDays,  bool tracksBalance,  double? balanceBefore,  double? balanceAfter,  bool requiresAttachment,  List<LeaveConflict> conflicts,  LeaveTeam? team,  List<ApprovalStep> approvalPath,  List<String> errors,  bool canSubmit)  $default,) {final _that = this;
switch (_that) {
case _LeavePreview():
return $default(_that.leaveTypeId,_that.startDate,_that.endDate,_that.halfDay,_that.workingDays,_that.tracksBalance,_that.balanceBefore,_that.balanceAfter,_that.requiresAttachment,_that.conflicts,_that.team,_that.approvalPath,_that.errors,_that.canSubmit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String leaveTypeId,  DateTime startDate,  DateTime endDate,  bool halfDay,  double workingDays,  bool tracksBalance,  double? balanceBefore,  double? balanceAfter,  bool requiresAttachment,  List<LeaveConflict> conflicts,  LeaveTeam? team,  List<ApprovalStep> approvalPath,  List<String> errors,  bool canSubmit)?  $default,) {final _that = this;
switch (_that) {
case _LeavePreview() when $default != null:
return $default(_that.leaveTypeId,_that.startDate,_that.endDate,_that.halfDay,_that.workingDays,_that.tracksBalance,_that.balanceBefore,_that.balanceAfter,_that.requiresAttachment,_that.conflicts,_that.team,_that.approvalPath,_that.errors,_that.canSubmit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LeavePreview implements LeavePreview {
  const _LeavePreview({required this.leaveTypeId, required this.startDate, required this.endDate, this.halfDay = false, required this.workingDays, this.tracksBalance = true, this.balanceBefore, this.balanceAfter, this.requiresAttachment = false, final  List<LeaveConflict> conflicts = const <LeaveConflict>[], this.team, final  List<ApprovalStep> approvalPath = const <ApprovalStep>[], final  List<String> errors = const <String>[], this.canSubmit = false}): _conflicts = conflicts,_approvalPath = approvalPath,_errors = errors;
  factory _LeavePreview.fromJson(Map<String, dynamic> json) => _$LeavePreviewFromJson(json);

@override final  String leaveTypeId;
@override final  DateTime startDate;
@override final  DateTime endDate;
@override@JsonKey() final  bool halfDay;
@override final  double workingDays;
@override@JsonKey() final  bool tracksBalance;
@override final  double? balanceBefore;
@override final  double? balanceAfter;
@override@JsonKey() final  bool requiresAttachment;
 final  List<LeaveConflict> _conflicts;
@override@JsonKey() List<LeaveConflict> get conflicts {
  if (_conflicts is EqualUnmodifiableListView) return _conflicts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conflicts);
}

@override final  LeaveTeam? team;
 final  List<ApprovalStep> _approvalPath;
@override@JsonKey() List<ApprovalStep> get approvalPath {
  if (_approvalPath is EqualUnmodifiableListView) return _approvalPath;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_approvalPath);
}

 final  List<String> _errors;
@override@JsonKey() List<String> get errors {
  if (_errors is EqualUnmodifiableListView) return _errors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_errors);
}

@override@JsonKey() final  bool canSubmit;

/// Create a copy of LeavePreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeavePreviewCopyWith<_LeavePreview> get copyWith => __$LeavePreviewCopyWithImpl<_LeavePreview>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LeavePreviewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeavePreview&&(identical(other.leaveTypeId, leaveTypeId) || other.leaveTypeId == leaveTypeId)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.halfDay, halfDay) || other.halfDay == halfDay)&&(identical(other.workingDays, workingDays) || other.workingDays == workingDays)&&(identical(other.tracksBalance, tracksBalance) || other.tracksBalance == tracksBalance)&&(identical(other.balanceBefore, balanceBefore) || other.balanceBefore == balanceBefore)&&(identical(other.balanceAfter, balanceAfter) || other.balanceAfter == balanceAfter)&&(identical(other.requiresAttachment, requiresAttachment) || other.requiresAttachment == requiresAttachment)&&const DeepCollectionEquality().equals(other._conflicts, _conflicts)&&(identical(other.team, team) || other.team == team)&&const DeepCollectionEquality().equals(other._approvalPath, _approvalPath)&&const DeepCollectionEquality().equals(other._errors, _errors)&&(identical(other.canSubmit, canSubmit) || other.canSubmit == canSubmit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,leaveTypeId,startDate,endDate,halfDay,workingDays,tracksBalance,balanceBefore,balanceAfter,requiresAttachment,const DeepCollectionEquality().hash(_conflicts),team,const DeepCollectionEquality().hash(_approvalPath),const DeepCollectionEquality().hash(_errors),canSubmit);

@override
String toString() {
  return 'LeavePreview(leaveTypeId: $leaveTypeId, startDate: $startDate, endDate: $endDate, halfDay: $halfDay, workingDays: $workingDays, tracksBalance: $tracksBalance, balanceBefore: $balanceBefore, balanceAfter: $balanceAfter, requiresAttachment: $requiresAttachment, conflicts: $conflicts, team: $team, approvalPath: $approvalPath, errors: $errors, canSubmit: $canSubmit)';
}


}

/// @nodoc
abstract mixin class _$LeavePreviewCopyWith<$Res> implements $LeavePreviewCopyWith<$Res> {
  factory _$LeavePreviewCopyWith(_LeavePreview value, $Res Function(_LeavePreview) _then) = __$LeavePreviewCopyWithImpl;
@override @useResult
$Res call({
 String leaveTypeId, DateTime startDate, DateTime endDate, bool halfDay, double workingDays, bool tracksBalance, double? balanceBefore, double? balanceAfter, bool requiresAttachment, List<LeaveConflict> conflicts, LeaveTeam? team, List<ApprovalStep> approvalPath, List<String> errors, bool canSubmit
});


@override $LeaveTeamCopyWith<$Res>? get team;

}
/// @nodoc
class __$LeavePreviewCopyWithImpl<$Res>
    implements _$LeavePreviewCopyWith<$Res> {
  __$LeavePreviewCopyWithImpl(this._self, this._then);

  final _LeavePreview _self;
  final $Res Function(_LeavePreview) _then;

/// Create a copy of LeavePreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? leaveTypeId = null,Object? startDate = null,Object? endDate = null,Object? halfDay = null,Object? workingDays = null,Object? tracksBalance = null,Object? balanceBefore = freezed,Object? balanceAfter = freezed,Object? requiresAttachment = null,Object? conflicts = null,Object? team = freezed,Object? approvalPath = null,Object? errors = null,Object? canSubmit = null,}) {
  return _then(_LeavePreview(
leaveTypeId: null == leaveTypeId ? _self.leaveTypeId : leaveTypeId // ignore: cast_nullable_to_non_nullable
as String,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,halfDay: null == halfDay ? _self.halfDay : halfDay // ignore: cast_nullable_to_non_nullable
as bool,workingDays: null == workingDays ? _self.workingDays : workingDays // ignore: cast_nullable_to_non_nullable
as double,tracksBalance: null == tracksBalance ? _self.tracksBalance : tracksBalance // ignore: cast_nullable_to_non_nullable
as bool,balanceBefore: freezed == balanceBefore ? _self.balanceBefore : balanceBefore // ignore: cast_nullable_to_non_nullable
as double?,balanceAfter: freezed == balanceAfter ? _self.balanceAfter : balanceAfter // ignore: cast_nullable_to_non_nullable
as double?,requiresAttachment: null == requiresAttachment ? _self.requiresAttachment : requiresAttachment // ignore: cast_nullable_to_non_nullable
as bool,conflicts: null == conflicts ? _self._conflicts : conflicts // ignore: cast_nullable_to_non_nullable
as List<LeaveConflict>,team: freezed == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as LeaveTeam?,approvalPath: null == approvalPath ? _self._approvalPath : approvalPath // ignore: cast_nullable_to_non_nullable
as List<ApprovalStep>,errors: null == errors ? _self._errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,canSubmit: null == canSubmit ? _self.canSubmit : canSubmit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of LeavePreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeaveTeamCopyWith<$Res>? get team {
    if (_self.team == null) {
    return null;
  }

  return $LeaveTeamCopyWith<$Res>(_self.team!, (value) {
    return _then(_self.copyWith(team: value));
  });
}
}


/// @nodoc
mixin _$BulkDecision {

 List<String> get decided; List<String> get skipped;
/// Create a copy of BulkDecision
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BulkDecisionCopyWith<BulkDecision> get copyWith => _$BulkDecisionCopyWithImpl<BulkDecision>(this as BulkDecision, _$identity);

  /// Serializes this BulkDecision to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BulkDecision&&const DeepCollectionEquality().equals(other.decided, decided)&&const DeepCollectionEquality().equals(other.skipped, skipped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(decided),const DeepCollectionEquality().hash(skipped));

@override
String toString() {
  return 'BulkDecision(decided: $decided, skipped: $skipped)';
}


}

/// @nodoc
abstract mixin class $BulkDecisionCopyWith<$Res>  {
  factory $BulkDecisionCopyWith(BulkDecision value, $Res Function(BulkDecision) _then) = _$BulkDecisionCopyWithImpl;
@useResult
$Res call({
 List<String> decided, List<String> skipped
});




}
/// @nodoc
class _$BulkDecisionCopyWithImpl<$Res>
    implements $BulkDecisionCopyWith<$Res> {
  _$BulkDecisionCopyWithImpl(this._self, this._then);

  final BulkDecision _self;
  final $Res Function(BulkDecision) _then;

/// Create a copy of BulkDecision
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? decided = null,Object? skipped = null,}) {
  return _then(_self.copyWith(
decided: null == decided ? _self.decided : decided // ignore: cast_nullable_to_non_nullable
as List<String>,skipped: null == skipped ? _self.skipped : skipped // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [BulkDecision].
extension BulkDecisionPatterns on BulkDecision {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BulkDecision value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BulkDecision() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BulkDecision value)  $default,){
final _that = this;
switch (_that) {
case _BulkDecision():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BulkDecision value)?  $default,){
final _that = this;
switch (_that) {
case _BulkDecision() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> decided,  List<String> skipped)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BulkDecision() when $default != null:
return $default(_that.decided,_that.skipped);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> decided,  List<String> skipped)  $default,) {final _that = this;
switch (_that) {
case _BulkDecision():
return $default(_that.decided,_that.skipped);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> decided,  List<String> skipped)?  $default,) {final _that = this;
switch (_that) {
case _BulkDecision() when $default != null:
return $default(_that.decided,_that.skipped);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BulkDecision implements BulkDecision {
  const _BulkDecision({final  List<String> decided = const <String>[], final  List<String> skipped = const <String>[]}): _decided = decided,_skipped = skipped;
  factory _BulkDecision.fromJson(Map<String, dynamic> json) => _$BulkDecisionFromJson(json);

 final  List<String> _decided;
@override@JsonKey() List<String> get decided {
  if (_decided is EqualUnmodifiableListView) return _decided;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_decided);
}

 final  List<String> _skipped;
@override@JsonKey() List<String> get skipped {
  if (_skipped is EqualUnmodifiableListView) return _skipped;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skipped);
}


/// Create a copy of BulkDecision
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BulkDecisionCopyWith<_BulkDecision> get copyWith => __$BulkDecisionCopyWithImpl<_BulkDecision>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BulkDecisionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BulkDecision&&const DeepCollectionEquality().equals(other._decided, _decided)&&const DeepCollectionEquality().equals(other._skipped, _skipped));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_decided),const DeepCollectionEquality().hash(_skipped));

@override
String toString() {
  return 'BulkDecision(decided: $decided, skipped: $skipped)';
}


}

/// @nodoc
abstract mixin class _$BulkDecisionCopyWith<$Res> implements $BulkDecisionCopyWith<$Res> {
  factory _$BulkDecisionCopyWith(_BulkDecision value, $Res Function(_BulkDecision) _then) = __$BulkDecisionCopyWithImpl;
@override @useResult
$Res call({
 List<String> decided, List<String> skipped
});




}
/// @nodoc
class __$BulkDecisionCopyWithImpl<$Res>
    implements _$BulkDecisionCopyWith<$Res> {
  __$BulkDecisionCopyWithImpl(this._self, this._then);

  final _BulkDecision _self;
  final $Res Function(_BulkDecision) _then;

/// Create a copy of BulkDecision
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? decided = null,Object? skipped = null,}) {
  return _then(_BulkDecision(
decided: null == decided ? _self._decided : decided // ignore: cast_nullable_to_non_nullable
as List<String>,skipped: null == skipped ? _self._skipped : skipped // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
