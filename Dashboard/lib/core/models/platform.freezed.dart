// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'platform.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Plan {

 String get id; String get code; String get nameAr; String get nameEn; int? get maxEmployees; double? get pricePerEmployee; String? get currency; Map<String, dynamic> get features; int get sortOrder; bool get active;
/// Create a copy of Plan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanCopyWith<Plan> get copyWith => _$PlanCopyWithImpl<Plan>(this as Plan, _$identity);

  /// Serializes this Plan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Plan&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.maxEmployees, maxEmployees) || other.maxEmployees == maxEmployees)&&(identical(other.pricePerEmployee, pricePerEmployee) || other.pricePerEmployee == pricePerEmployee)&&(identical(other.currency, currency) || other.currency == currency)&&const DeepCollectionEquality().equals(other.features, features)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,nameAr,nameEn,maxEmployees,pricePerEmployee,currency,const DeepCollectionEquality().hash(features),sortOrder,active);

@override
String toString() {
  return 'Plan(id: $id, code: $code, nameAr: $nameAr, nameEn: $nameEn, maxEmployees: $maxEmployees, pricePerEmployee: $pricePerEmployee, currency: $currency, features: $features, sortOrder: $sortOrder, active: $active)';
}


}

/// @nodoc
abstract mixin class $PlanCopyWith<$Res>  {
  factory $PlanCopyWith(Plan value, $Res Function(Plan) _then) = _$PlanCopyWithImpl;
@useResult
$Res call({
 String id, String code, String nameAr, String nameEn, int? maxEmployees, double? pricePerEmployee, String? currency, Map<String, dynamic> features, int sortOrder, bool active
});




}
/// @nodoc
class _$PlanCopyWithImpl<$Res>
    implements $PlanCopyWith<$Res> {
  _$PlanCopyWithImpl(this._self, this._then);

  final Plan _self;
  final $Res Function(Plan) _then;

/// Create a copy of Plan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? nameAr = null,Object? nameEn = null,Object? maxEmployees = freezed,Object? pricePerEmployee = freezed,Object? currency = freezed,Object? features = null,Object? sortOrder = null,Object? active = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,maxEmployees: freezed == maxEmployees ? _self.maxEmployees : maxEmployees // ignore: cast_nullable_to_non_nullable
as int?,pricePerEmployee: freezed == pricePerEmployee ? _self.pricePerEmployee : pricePerEmployee // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Plan].
extension PlanPatterns on Plan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Plan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Plan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Plan value)  $default,){
final _that = this;
switch (_that) {
case _Plan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Plan value)?  $default,){
final _that = this;
switch (_that) {
case _Plan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String nameAr,  String nameEn,  int? maxEmployees,  double? pricePerEmployee,  String? currency,  Map<String, dynamic> features,  int sortOrder,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Plan() when $default != null:
return $default(_that.id,_that.code,_that.nameAr,_that.nameEn,_that.maxEmployees,_that.pricePerEmployee,_that.currency,_that.features,_that.sortOrder,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String nameAr,  String nameEn,  int? maxEmployees,  double? pricePerEmployee,  String? currency,  Map<String, dynamic> features,  int sortOrder,  bool active)  $default,) {final _that = this;
switch (_that) {
case _Plan():
return $default(_that.id,_that.code,_that.nameAr,_that.nameEn,_that.maxEmployees,_that.pricePerEmployee,_that.currency,_that.features,_that.sortOrder,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String nameAr,  String nameEn,  int? maxEmployees,  double? pricePerEmployee,  String? currency,  Map<String, dynamic> features,  int sortOrder,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _Plan() when $default != null:
return $default(_that.id,_that.code,_that.nameAr,_that.nameEn,_that.maxEmployees,_that.pricePerEmployee,_that.currency,_that.features,_that.sortOrder,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Plan implements Plan {
  const _Plan({required this.id, required this.code, required this.nameAr, required this.nameEn, this.maxEmployees, this.pricePerEmployee, this.currency, final  Map<String, dynamic> features = const <String, dynamic>{}, this.sortOrder = 0, this.active = true}): _features = features;
  factory _Plan.fromJson(Map<String, dynamic> json) => _$PlanFromJson(json);

@override final  String id;
@override final  String code;
@override final  String nameAr;
@override final  String nameEn;
@override final  int? maxEmployees;
@override final  double? pricePerEmployee;
@override final  String? currency;
 final  Map<String, dynamic> _features;
@override@JsonKey() Map<String, dynamic> get features {
  if (_features is EqualUnmodifiableMapView) return _features;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_features);
}

@override@JsonKey() final  int sortOrder;
@override@JsonKey() final  bool active;

/// Create a copy of Plan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanCopyWith<_Plan> get copyWith => __$PlanCopyWithImpl<_Plan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Plan&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.maxEmployees, maxEmployees) || other.maxEmployees == maxEmployees)&&(identical(other.pricePerEmployee, pricePerEmployee) || other.pricePerEmployee == pricePerEmployee)&&(identical(other.currency, currency) || other.currency == currency)&&const DeepCollectionEquality().equals(other._features, _features)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,nameAr,nameEn,maxEmployees,pricePerEmployee,currency,const DeepCollectionEquality().hash(_features),sortOrder,active);

@override
String toString() {
  return 'Plan(id: $id, code: $code, nameAr: $nameAr, nameEn: $nameEn, maxEmployees: $maxEmployees, pricePerEmployee: $pricePerEmployee, currency: $currency, features: $features, sortOrder: $sortOrder, active: $active)';
}


}

/// @nodoc
abstract mixin class _$PlanCopyWith<$Res> implements $PlanCopyWith<$Res> {
  factory _$PlanCopyWith(_Plan value, $Res Function(_Plan) _then) = __$PlanCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String nameAr, String nameEn, int? maxEmployees, double? pricePerEmployee, String? currency, Map<String, dynamic> features, int sortOrder, bool active
});




}
/// @nodoc
class __$PlanCopyWithImpl<$Res>
    implements _$PlanCopyWith<$Res> {
  __$PlanCopyWithImpl(this._self, this._then);

  final _Plan _self;
  final $Res Function(_Plan) _then;

/// Create a copy of Plan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? nameAr = null,Object? nameEn = null,Object? maxEmployees = freezed,Object? pricePerEmployee = freezed,Object? currency = freezed,Object? features = null,Object? sortOrder = null,Object? active = null,}) {
  return _then(_Plan(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,maxEmployees: freezed == maxEmployees ? _self.maxEmployees : maxEmployees // ignore: cast_nullable_to_non_nullable
as int?,pricePerEmployee: freezed == pricePerEmployee ? _self.pricePerEmployee : pricePerEmployee // ignore: cast_nullable_to_non_nullable
as double?,currency: freezed == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String?,features: null == features ? _self._features : features // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SaKpis {

 int get active; int get activeNewThisMonth; int get trial; int get trialEndingThisWeek; int get employeesTotal; int get pastDue;
/// Create a copy of SaKpis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaKpisCopyWith<SaKpis> get copyWith => _$SaKpisCopyWithImpl<SaKpis>(this as SaKpis, _$identity);

  /// Serializes this SaKpis to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaKpis&&(identical(other.active, active) || other.active == active)&&(identical(other.activeNewThisMonth, activeNewThisMonth) || other.activeNewThisMonth == activeNewThisMonth)&&(identical(other.trial, trial) || other.trial == trial)&&(identical(other.trialEndingThisWeek, trialEndingThisWeek) || other.trialEndingThisWeek == trialEndingThisWeek)&&(identical(other.employeesTotal, employeesTotal) || other.employeesTotal == employeesTotal)&&(identical(other.pastDue, pastDue) || other.pastDue == pastDue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,active,activeNewThisMonth,trial,trialEndingThisWeek,employeesTotal,pastDue);

@override
String toString() {
  return 'SaKpis(active: $active, activeNewThisMonth: $activeNewThisMonth, trial: $trial, trialEndingThisWeek: $trialEndingThisWeek, employeesTotal: $employeesTotal, pastDue: $pastDue)';
}


}

/// @nodoc
abstract mixin class $SaKpisCopyWith<$Res>  {
  factory $SaKpisCopyWith(SaKpis value, $Res Function(SaKpis) _then) = _$SaKpisCopyWithImpl;
@useResult
$Res call({
 int active, int activeNewThisMonth, int trial, int trialEndingThisWeek, int employeesTotal, int pastDue
});




}
/// @nodoc
class _$SaKpisCopyWithImpl<$Res>
    implements $SaKpisCopyWith<$Res> {
  _$SaKpisCopyWithImpl(this._self, this._then);

  final SaKpis _self;
  final $Res Function(SaKpis) _then;

/// Create a copy of SaKpis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? activeNewThisMonth = null,Object? trial = null,Object? trialEndingThisWeek = null,Object? employeesTotal = null,Object? pastDue = null,}) {
  return _then(_self.copyWith(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as int,activeNewThisMonth: null == activeNewThisMonth ? _self.activeNewThisMonth : activeNewThisMonth // ignore: cast_nullable_to_non_nullable
as int,trial: null == trial ? _self.trial : trial // ignore: cast_nullable_to_non_nullable
as int,trialEndingThisWeek: null == trialEndingThisWeek ? _self.trialEndingThisWeek : trialEndingThisWeek // ignore: cast_nullable_to_non_nullable
as int,employeesTotal: null == employeesTotal ? _self.employeesTotal : employeesTotal // ignore: cast_nullable_to_non_nullable
as int,pastDue: null == pastDue ? _self.pastDue : pastDue // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SaKpis].
extension SaKpisPatterns on SaKpis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaKpis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaKpis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaKpis value)  $default,){
final _that = this;
switch (_that) {
case _SaKpis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaKpis value)?  $default,){
final _that = this;
switch (_that) {
case _SaKpis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int active,  int activeNewThisMonth,  int trial,  int trialEndingThisWeek,  int employeesTotal,  int pastDue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaKpis() when $default != null:
return $default(_that.active,_that.activeNewThisMonth,_that.trial,_that.trialEndingThisWeek,_that.employeesTotal,_that.pastDue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int active,  int activeNewThisMonth,  int trial,  int trialEndingThisWeek,  int employeesTotal,  int pastDue)  $default,) {final _that = this;
switch (_that) {
case _SaKpis():
return $default(_that.active,_that.activeNewThisMonth,_that.trial,_that.trialEndingThisWeek,_that.employeesTotal,_that.pastDue);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int active,  int activeNewThisMonth,  int trial,  int trialEndingThisWeek,  int employeesTotal,  int pastDue)?  $default,) {final _that = this;
switch (_that) {
case _SaKpis() when $default != null:
return $default(_that.active,_that.activeNewThisMonth,_that.trial,_that.trialEndingThisWeek,_that.employeesTotal,_that.pastDue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaKpis implements SaKpis {
  const _SaKpis({this.active = 0, this.activeNewThisMonth = 0, this.trial = 0, this.trialEndingThisWeek = 0, this.employeesTotal = 0, this.pastDue = 0});
  factory _SaKpis.fromJson(Map<String, dynamic> json) => _$SaKpisFromJson(json);

@override@JsonKey() final  int active;
@override@JsonKey() final  int activeNewThisMonth;
@override@JsonKey() final  int trial;
@override@JsonKey() final  int trialEndingThisWeek;
@override@JsonKey() final  int employeesTotal;
@override@JsonKey() final  int pastDue;

/// Create a copy of SaKpis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaKpisCopyWith<_SaKpis> get copyWith => __$SaKpisCopyWithImpl<_SaKpis>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaKpisToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaKpis&&(identical(other.active, active) || other.active == active)&&(identical(other.activeNewThisMonth, activeNewThisMonth) || other.activeNewThisMonth == activeNewThisMonth)&&(identical(other.trial, trial) || other.trial == trial)&&(identical(other.trialEndingThisWeek, trialEndingThisWeek) || other.trialEndingThisWeek == trialEndingThisWeek)&&(identical(other.employeesTotal, employeesTotal) || other.employeesTotal == employeesTotal)&&(identical(other.pastDue, pastDue) || other.pastDue == pastDue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,active,activeNewThisMonth,trial,trialEndingThisWeek,employeesTotal,pastDue);

@override
String toString() {
  return 'SaKpis(active: $active, activeNewThisMonth: $activeNewThisMonth, trial: $trial, trialEndingThisWeek: $trialEndingThisWeek, employeesTotal: $employeesTotal, pastDue: $pastDue)';
}


}

/// @nodoc
abstract mixin class _$SaKpisCopyWith<$Res> implements $SaKpisCopyWith<$Res> {
  factory _$SaKpisCopyWith(_SaKpis value, $Res Function(_SaKpis) _then) = __$SaKpisCopyWithImpl;
@override @useResult
$Res call({
 int active, int activeNewThisMonth, int trial, int trialEndingThisWeek, int employeesTotal, int pastDue
});




}
/// @nodoc
class __$SaKpisCopyWithImpl<$Res>
    implements _$SaKpisCopyWith<$Res> {
  __$SaKpisCopyWithImpl(this._self, this._then);

  final _SaKpis _self;
  final $Res Function(_SaKpis) _then;

/// Create a copy of SaKpis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? activeNewThisMonth = null,Object? trial = null,Object? trialEndingThisWeek = null,Object? employeesTotal = null,Object? pastDue = null,}) {
  return _then(_SaKpis(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as int,activeNewThisMonth: null == activeNewThisMonth ? _self.activeNewThisMonth : activeNewThisMonth // ignore: cast_nullable_to_non_nullable
as int,trial: null == trial ? _self.trial : trial // ignore: cast_nullable_to_non_nullable
as int,trialEndingThisWeek: null == trialEndingThisWeek ? _self.trialEndingThisWeek : trialEndingThisWeek // ignore: cast_nullable_to_non_nullable
as int,employeesTotal: null == employeesTotal ? _self.employeesTotal : employeesTotal // ignore: cast_nullable_to_non_nullable
as int,pastDue: null == pastDue ? _self.pastDue : pastDue // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SaTenantRow {

 String get id; String get name; String? get nameEn; String get code; String get country;@JsonKey(unknownEnumValue: TenantStatus.active) TenantStatus get status; String? get planCode; String? get planNameAr; String? get planNameEn; int? get seats; int get employeesUsed; String? get subscriptionStatus; DateTime? get currentPeriodEnd; DateTime? get trialEndsAt; DateTime? get createdAt;
/// Create a copy of SaTenantRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaTenantRowCopyWith<SaTenantRow> get copyWith => _$SaTenantRowCopyWithImpl<SaTenantRow>(this as SaTenantRow, _$identity);

  /// Serializes this SaTenantRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaTenantRow&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.code, code) || other.code == code)&&(identical(other.country, country) || other.country == country)&&(identical(other.status, status) || other.status == status)&&(identical(other.planCode, planCode) || other.planCode == planCode)&&(identical(other.planNameAr, planNameAr) || other.planNameAr == planNameAr)&&(identical(other.planNameEn, planNameEn) || other.planNameEn == planNameEn)&&(identical(other.seats, seats) || other.seats == seats)&&(identical(other.employeesUsed, employeesUsed) || other.employeesUsed == employeesUsed)&&(identical(other.subscriptionStatus, subscriptionStatus) || other.subscriptionStatus == subscriptionStatus)&&(identical(other.currentPeriodEnd, currentPeriodEnd) || other.currentPeriodEnd == currentPeriodEnd)&&(identical(other.trialEndsAt, trialEndsAt) || other.trialEndsAt == trialEndsAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,nameEn,code,country,status,planCode,planNameAr,planNameEn,seats,employeesUsed,subscriptionStatus,currentPeriodEnd,trialEndsAt,createdAt);

@override
String toString() {
  return 'SaTenantRow(id: $id, name: $name, nameEn: $nameEn, code: $code, country: $country, status: $status, planCode: $planCode, planNameAr: $planNameAr, planNameEn: $planNameEn, seats: $seats, employeesUsed: $employeesUsed, subscriptionStatus: $subscriptionStatus, currentPeriodEnd: $currentPeriodEnd, trialEndsAt: $trialEndsAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $SaTenantRowCopyWith<$Res>  {
  factory $SaTenantRowCopyWith(SaTenantRow value, $Res Function(SaTenantRow) _then) = _$SaTenantRowCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? nameEn, String code, String country,@JsonKey(unknownEnumValue: TenantStatus.active) TenantStatus status, String? planCode, String? planNameAr, String? planNameEn, int? seats, int employeesUsed, String? subscriptionStatus, DateTime? currentPeriodEnd, DateTime? trialEndsAt, DateTime? createdAt
});




}
/// @nodoc
class _$SaTenantRowCopyWithImpl<$Res>
    implements $SaTenantRowCopyWith<$Res> {
  _$SaTenantRowCopyWithImpl(this._self, this._then);

  final SaTenantRow _self;
  final $Res Function(SaTenantRow) _then;

/// Create a copy of SaTenantRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? nameEn = freezed,Object? code = null,Object? country = null,Object? status = null,Object? planCode = freezed,Object? planNameAr = freezed,Object? planNameEn = freezed,Object? seats = freezed,Object? employeesUsed = null,Object? subscriptionStatus = freezed,Object? currentPeriodEnd = freezed,Object? trialEndsAt = freezed,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TenantStatus,planCode: freezed == planCode ? _self.planCode : planCode // ignore: cast_nullable_to_non_nullable
as String?,planNameAr: freezed == planNameAr ? _self.planNameAr : planNameAr // ignore: cast_nullable_to_non_nullable
as String?,planNameEn: freezed == planNameEn ? _self.planNameEn : planNameEn // ignore: cast_nullable_to_non_nullable
as String?,seats: freezed == seats ? _self.seats : seats // ignore: cast_nullable_to_non_nullable
as int?,employeesUsed: null == employeesUsed ? _self.employeesUsed : employeesUsed // ignore: cast_nullable_to_non_nullable
as int,subscriptionStatus: freezed == subscriptionStatus ? _self.subscriptionStatus : subscriptionStatus // ignore: cast_nullable_to_non_nullable
as String?,currentPeriodEnd: freezed == currentPeriodEnd ? _self.currentPeriodEnd : currentPeriodEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,trialEndsAt: freezed == trialEndsAt ? _self.trialEndsAt : trialEndsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [SaTenantRow].
extension SaTenantRowPatterns on SaTenantRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaTenantRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaTenantRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaTenantRow value)  $default,){
final _that = this;
switch (_that) {
case _SaTenantRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaTenantRow value)?  $default,){
final _that = this;
switch (_that) {
case _SaTenantRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? nameEn,  String code,  String country, @JsonKey(unknownEnumValue: TenantStatus.active)  TenantStatus status,  String? planCode,  String? planNameAr,  String? planNameEn,  int? seats,  int employeesUsed,  String? subscriptionStatus,  DateTime? currentPeriodEnd,  DateTime? trialEndsAt,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaTenantRow() when $default != null:
return $default(_that.id,_that.name,_that.nameEn,_that.code,_that.country,_that.status,_that.planCode,_that.planNameAr,_that.planNameEn,_that.seats,_that.employeesUsed,_that.subscriptionStatus,_that.currentPeriodEnd,_that.trialEndsAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? nameEn,  String code,  String country, @JsonKey(unknownEnumValue: TenantStatus.active)  TenantStatus status,  String? planCode,  String? planNameAr,  String? planNameEn,  int? seats,  int employeesUsed,  String? subscriptionStatus,  DateTime? currentPeriodEnd,  DateTime? trialEndsAt,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _SaTenantRow():
return $default(_that.id,_that.name,_that.nameEn,_that.code,_that.country,_that.status,_that.planCode,_that.planNameAr,_that.planNameEn,_that.seats,_that.employeesUsed,_that.subscriptionStatus,_that.currentPeriodEnd,_that.trialEndsAt,_that.createdAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? nameEn,  String code,  String country, @JsonKey(unknownEnumValue: TenantStatus.active)  TenantStatus status,  String? planCode,  String? planNameAr,  String? planNameEn,  int? seats,  int employeesUsed,  String? subscriptionStatus,  DateTime? currentPeriodEnd,  DateTime? trialEndsAt,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _SaTenantRow() when $default != null:
return $default(_that.id,_that.name,_that.nameEn,_that.code,_that.country,_that.status,_that.planCode,_that.planNameAr,_that.planNameEn,_that.seats,_that.employeesUsed,_that.subscriptionStatus,_that.currentPeriodEnd,_that.trialEndsAt,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaTenantRow implements SaTenantRow {
  const _SaTenantRow({required this.id, required this.name, this.nameEn, required this.code, required this.country, @JsonKey(unknownEnumValue: TenantStatus.active) required this.status, this.planCode, this.planNameAr, this.planNameEn, this.seats, this.employeesUsed = 0, this.subscriptionStatus, this.currentPeriodEnd, this.trialEndsAt, this.createdAt});
  factory _SaTenantRow.fromJson(Map<String, dynamic> json) => _$SaTenantRowFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? nameEn;
@override final  String code;
@override final  String country;
@override@JsonKey(unknownEnumValue: TenantStatus.active) final  TenantStatus status;
@override final  String? planCode;
@override final  String? planNameAr;
@override final  String? planNameEn;
@override final  int? seats;
@override@JsonKey() final  int employeesUsed;
@override final  String? subscriptionStatus;
@override final  DateTime? currentPeriodEnd;
@override final  DateTime? trialEndsAt;
@override final  DateTime? createdAt;

/// Create a copy of SaTenantRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaTenantRowCopyWith<_SaTenantRow> get copyWith => __$SaTenantRowCopyWithImpl<_SaTenantRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaTenantRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaTenantRow&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.code, code) || other.code == code)&&(identical(other.country, country) || other.country == country)&&(identical(other.status, status) || other.status == status)&&(identical(other.planCode, planCode) || other.planCode == planCode)&&(identical(other.planNameAr, planNameAr) || other.planNameAr == planNameAr)&&(identical(other.planNameEn, planNameEn) || other.planNameEn == planNameEn)&&(identical(other.seats, seats) || other.seats == seats)&&(identical(other.employeesUsed, employeesUsed) || other.employeesUsed == employeesUsed)&&(identical(other.subscriptionStatus, subscriptionStatus) || other.subscriptionStatus == subscriptionStatus)&&(identical(other.currentPeriodEnd, currentPeriodEnd) || other.currentPeriodEnd == currentPeriodEnd)&&(identical(other.trialEndsAt, trialEndsAt) || other.trialEndsAt == trialEndsAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,nameEn,code,country,status,planCode,planNameAr,planNameEn,seats,employeesUsed,subscriptionStatus,currentPeriodEnd,trialEndsAt,createdAt);

@override
String toString() {
  return 'SaTenantRow(id: $id, name: $name, nameEn: $nameEn, code: $code, country: $country, status: $status, planCode: $planCode, planNameAr: $planNameAr, planNameEn: $planNameEn, seats: $seats, employeesUsed: $employeesUsed, subscriptionStatus: $subscriptionStatus, currentPeriodEnd: $currentPeriodEnd, trialEndsAt: $trialEndsAt, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$SaTenantRowCopyWith<$Res> implements $SaTenantRowCopyWith<$Res> {
  factory _$SaTenantRowCopyWith(_SaTenantRow value, $Res Function(_SaTenantRow) _then) = __$SaTenantRowCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? nameEn, String code, String country,@JsonKey(unknownEnumValue: TenantStatus.active) TenantStatus status, String? planCode, String? planNameAr, String? planNameEn, int? seats, int employeesUsed, String? subscriptionStatus, DateTime? currentPeriodEnd, DateTime? trialEndsAt, DateTime? createdAt
});




}
/// @nodoc
class __$SaTenantRowCopyWithImpl<$Res>
    implements _$SaTenantRowCopyWith<$Res> {
  __$SaTenantRowCopyWithImpl(this._self, this._then);

  final _SaTenantRow _self;
  final $Res Function(_SaTenantRow) _then;

/// Create a copy of SaTenantRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? nameEn = freezed,Object? code = null,Object? country = null,Object? status = null,Object? planCode = freezed,Object? planNameAr = freezed,Object? planNameEn = freezed,Object? seats = freezed,Object? employeesUsed = null,Object? subscriptionStatus = freezed,Object? currentPeriodEnd = freezed,Object? trialEndsAt = freezed,Object? createdAt = freezed,}) {
  return _then(_SaTenantRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TenantStatus,planCode: freezed == planCode ? _self.planCode : planCode // ignore: cast_nullable_to_non_nullable
as String?,planNameAr: freezed == planNameAr ? _self.planNameAr : planNameAr // ignore: cast_nullable_to_non_nullable
as String?,planNameEn: freezed == planNameEn ? _self.planNameEn : planNameEn // ignore: cast_nullable_to_non_nullable
as String?,seats: freezed == seats ? _self.seats : seats // ignore: cast_nullable_to_non_nullable
as int?,employeesUsed: null == employeesUsed ? _self.employeesUsed : employeesUsed // ignore: cast_nullable_to_non_nullable
as int,subscriptionStatus: freezed == subscriptionStatus ? _self.subscriptionStatus : subscriptionStatus // ignore: cast_nullable_to_non_nullable
as String?,currentPeriodEnd: freezed == currentPeriodEnd ? _self.currentPeriodEnd : currentPeriodEnd // ignore: cast_nullable_to_non_nullable
as DateTime?,trialEndsAt: freezed == trialEndsAt ? _self.trialEndsAt : trialEndsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$SaTenantList {

 SaKpis get kpis; List<SaTenantRow> get rows;
/// Create a copy of SaTenantList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaTenantListCopyWith<SaTenantList> get copyWith => _$SaTenantListCopyWithImpl<SaTenantList>(this as SaTenantList, _$identity);

  /// Serializes this SaTenantList to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaTenantList&&(identical(other.kpis, kpis) || other.kpis == kpis)&&const DeepCollectionEquality().equals(other.rows, rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kpis,const DeepCollectionEquality().hash(rows));

@override
String toString() {
  return 'SaTenantList(kpis: $kpis, rows: $rows)';
}


}

/// @nodoc
abstract mixin class $SaTenantListCopyWith<$Res>  {
  factory $SaTenantListCopyWith(SaTenantList value, $Res Function(SaTenantList) _then) = _$SaTenantListCopyWithImpl;
@useResult
$Res call({
 SaKpis kpis, List<SaTenantRow> rows
});


$SaKpisCopyWith<$Res> get kpis;

}
/// @nodoc
class _$SaTenantListCopyWithImpl<$Res>
    implements $SaTenantListCopyWith<$Res> {
  _$SaTenantListCopyWithImpl(this._self, this._then);

  final SaTenantList _self;
  final $Res Function(SaTenantList) _then;

/// Create a copy of SaTenantList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kpis = null,Object? rows = null,}) {
  return _then(_self.copyWith(
kpis: null == kpis ? _self.kpis : kpis // ignore: cast_nullable_to_non_nullable
as SaKpis,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<SaTenantRow>,
  ));
}
/// Create a copy of SaTenantList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaKpisCopyWith<$Res> get kpis {
  
  return $SaKpisCopyWith<$Res>(_self.kpis, (value) {
    return _then(_self.copyWith(kpis: value));
  });
}
}


/// Adds pattern-matching-related methods to [SaTenantList].
extension SaTenantListPatterns on SaTenantList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaTenantList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaTenantList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaTenantList value)  $default,){
final _that = this;
switch (_that) {
case _SaTenantList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaTenantList value)?  $default,){
final _that = this;
switch (_that) {
case _SaTenantList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SaKpis kpis,  List<SaTenantRow> rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaTenantList() when $default != null:
return $default(_that.kpis,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SaKpis kpis,  List<SaTenantRow> rows)  $default,) {final _that = this;
switch (_that) {
case _SaTenantList():
return $default(_that.kpis,_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SaKpis kpis,  List<SaTenantRow> rows)?  $default,) {final _that = this;
switch (_that) {
case _SaTenantList() when $default != null:
return $default(_that.kpis,_that.rows);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaTenantList implements SaTenantList {
  const _SaTenantList({this.kpis = const SaKpis(), final  List<SaTenantRow> rows = const <SaTenantRow>[]}): _rows = rows;
  factory _SaTenantList.fromJson(Map<String, dynamic> json) => _$SaTenantListFromJson(json);

@override@JsonKey() final  SaKpis kpis;
 final  List<SaTenantRow> _rows;
@override@JsonKey() List<SaTenantRow> get rows {
  if (_rows is EqualUnmodifiableListView) return _rows;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_rows);
}


/// Create a copy of SaTenantList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaTenantListCopyWith<_SaTenantList> get copyWith => __$SaTenantListCopyWithImpl<_SaTenantList>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaTenantListToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaTenantList&&(identical(other.kpis, kpis) || other.kpis == kpis)&&const DeepCollectionEquality().equals(other._rows, _rows));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kpis,const DeepCollectionEquality().hash(_rows));

@override
String toString() {
  return 'SaTenantList(kpis: $kpis, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$SaTenantListCopyWith<$Res> implements $SaTenantListCopyWith<$Res> {
  factory _$SaTenantListCopyWith(_SaTenantList value, $Res Function(_SaTenantList) _then) = __$SaTenantListCopyWithImpl;
@override @useResult
$Res call({
 SaKpis kpis, List<SaTenantRow> rows
});


@override $SaKpisCopyWith<$Res> get kpis;

}
/// @nodoc
class __$SaTenantListCopyWithImpl<$Res>
    implements _$SaTenantListCopyWith<$Res> {
  __$SaTenantListCopyWithImpl(this._self, this._then);

  final _SaTenantList _self;
  final $Res Function(_SaTenantList) _then;

/// Create a copy of SaTenantList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kpis = null,Object? rows = null,}) {
  return _then(_SaTenantList(
kpis: null == kpis ? _self.kpis : kpis // ignore: cast_nullable_to_non_nullable
as SaKpis,rows: null == rows ? _self._rows : rows // ignore: cast_nullable_to_non_nullable
as List<SaTenantRow>,
  ));
}

/// Create a copy of SaTenantList
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaKpisCopyWith<$Res> get kpis {
  
  return $SaKpisCopyWith<$Res>(_self.kpis, (value) {
    return _then(_self.copyWith(kpis: value));
  });
}
}


/// @nodoc
mixin _$UsagePoint {

 DateTime get date; int get employees; int get active;
/// Create a copy of UsagePoint
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UsagePointCopyWith<UsagePoint> get copyWith => _$UsagePointCopyWithImpl<UsagePoint>(this as UsagePoint, _$identity);

  /// Serializes this UsagePoint to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UsagePoint&&(identical(other.date, date) || other.date == date)&&(identical(other.employees, employees) || other.employees == employees)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,employees,active);

@override
String toString() {
  return 'UsagePoint(date: $date, employees: $employees, active: $active)';
}


}

/// @nodoc
abstract mixin class $UsagePointCopyWith<$Res>  {
  factory $UsagePointCopyWith(UsagePoint value, $Res Function(UsagePoint) _then) = _$UsagePointCopyWithImpl;
@useResult
$Res call({
 DateTime date, int employees, int active
});




}
/// @nodoc
class _$UsagePointCopyWithImpl<$Res>
    implements $UsagePointCopyWith<$Res> {
  _$UsagePointCopyWithImpl(this._self, this._then);

  final UsagePoint _self;
  final $Res Function(UsagePoint) _then;

/// Create a copy of UsagePoint
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? employees = null,Object? active = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,employees: null == employees ? _self.employees : employees // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UsagePoint].
extension UsagePointPatterns on UsagePoint {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UsagePoint value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UsagePoint() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UsagePoint value)  $default,){
final _that = this;
switch (_that) {
case _UsagePoint():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UsagePoint value)?  $default,){
final _that = this;
switch (_that) {
case _UsagePoint() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  int employees,  int active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UsagePoint() when $default != null:
return $default(_that.date,_that.employees,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  int employees,  int active)  $default,) {final _that = this;
switch (_that) {
case _UsagePoint():
return $default(_that.date,_that.employees,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  int employees,  int active)?  $default,) {final _that = this;
switch (_that) {
case _UsagePoint() when $default != null:
return $default(_that.date,_that.employees,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UsagePoint implements UsagePoint {
  const _UsagePoint({required this.date, this.employees = 0, this.active = 0});
  factory _UsagePoint.fromJson(Map<String, dynamic> json) => _$UsagePointFromJson(json);

@override final  DateTime date;
@override@JsonKey() final  int employees;
@override@JsonKey() final  int active;

/// Create a copy of UsagePoint
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UsagePointCopyWith<_UsagePoint> get copyWith => __$UsagePointCopyWithImpl<_UsagePoint>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UsagePointToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UsagePoint&&(identical(other.date, date) || other.date == date)&&(identical(other.employees, employees) || other.employees == employees)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,employees,active);

@override
String toString() {
  return 'UsagePoint(date: $date, employees: $employees, active: $active)';
}


}

/// @nodoc
abstract mixin class _$UsagePointCopyWith<$Res> implements $UsagePointCopyWith<$Res> {
  factory _$UsagePointCopyWith(_UsagePoint value, $Res Function(_UsagePoint) _then) = __$UsagePointCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, int employees, int active
});




}
/// @nodoc
class __$UsagePointCopyWithImpl<$Res>
    implements _$UsagePointCopyWith<$Res> {
  __$UsagePointCopyWithImpl(this._self, this._then);

  final _UsagePoint _self;
  final $Res Function(_UsagePoint) _then;

/// Create a copy of UsagePoint
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? employees = null,Object? active = null,}) {
  return _then(_UsagePoint(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,employees: null == employees ? _self.employees : employees // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SupportGrant {

 String get id; List<String> get scope; String get reason; DateTime get startsAt; DateTime get expiresAt; DateTime? get revokedAt; bool get active;
/// Create a copy of SupportGrant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupportGrantCopyWith<SupportGrant> get copyWith => _$SupportGrantCopyWithImpl<SupportGrant>(this as SupportGrant, _$identity);

  /// Serializes this SupportGrant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SupportGrant&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.scope, scope)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.revokedAt, revokedAt) || other.revokedAt == revokedAt)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(scope),reason,startsAt,expiresAt,revokedAt,active);

@override
String toString() {
  return 'SupportGrant(id: $id, scope: $scope, reason: $reason, startsAt: $startsAt, expiresAt: $expiresAt, revokedAt: $revokedAt, active: $active)';
}


}

/// @nodoc
abstract mixin class $SupportGrantCopyWith<$Res>  {
  factory $SupportGrantCopyWith(SupportGrant value, $Res Function(SupportGrant) _then) = _$SupportGrantCopyWithImpl;
@useResult
$Res call({
 String id, List<String> scope, String reason, DateTime startsAt, DateTime expiresAt, DateTime? revokedAt, bool active
});




}
/// @nodoc
class _$SupportGrantCopyWithImpl<$Res>
    implements $SupportGrantCopyWith<$Res> {
  _$SupportGrantCopyWithImpl(this._self, this._then);

  final SupportGrant _self;
  final $Res Function(SupportGrant) _then;

/// Create a copy of SupportGrant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? scope = null,Object? reason = null,Object? startsAt = null,Object? expiresAt = null,Object? revokedAt = freezed,Object? active = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as List<String>,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,revokedAt: freezed == revokedAt ? _self.revokedAt : revokedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SupportGrant].
extension SupportGrantPatterns on SupportGrant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SupportGrant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SupportGrant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SupportGrant value)  $default,){
final _that = this;
switch (_that) {
case _SupportGrant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SupportGrant value)?  $default,){
final _that = this;
switch (_that) {
case _SupportGrant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<String> scope,  String reason,  DateTime startsAt,  DateTime expiresAt,  DateTime? revokedAt,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SupportGrant() when $default != null:
return $default(_that.id,_that.scope,_that.reason,_that.startsAt,_that.expiresAt,_that.revokedAt,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<String> scope,  String reason,  DateTime startsAt,  DateTime expiresAt,  DateTime? revokedAt,  bool active)  $default,) {final _that = this;
switch (_that) {
case _SupportGrant():
return $default(_that.id,_that.scope,_that.reason,_that.startsAt,_that.expiresAt,_that.revokedAt,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<String> scope,  String reason,  DateTime startsAt,  DateTime expiresAt,  DateTime? revokedAt,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _SupportGrant() when $default != null:
return $default(_that.id,_that.scope,_that.reason,_that.startsAt,_that.expiresAt,_that.revokedAt,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SupportGrant implements SupportGrant {
  const _SupportGrant({required this.id, final  List<String> scope = const <String>[], required this.reason, required this.startsAt, required this.expiresAt, this.revokedAt, this.active = false}): _scope = scope;
  factory _SupportGrant.fromJson(Map<String, dynamic> json) => _$SupportGrantFromJson(json);

@override final  String id;
 final  List<String> _scope;
@override@JsonKey() List<String> get scope {
  if (_scope is EqualUnmodifiableListView) return _scope;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scope);
}

@override final  String reason;
@override final  DateTime startsAt;
@override final  DateTime expiresAt;
@override final  DateTime? revokedAt;
@override@JsonKey() final  bool active;

/// Create a copy of SupportGrant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupportGrantCopyWith<_SupportGrant> get copyWith => __$SupportGrantCopyWithImpl<_SupportGrant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupportGrantToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SupportGrant&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._scope, _scope)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.startsAt, startsAt) || other.startsAt == startsAt)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt)&&(identical(other.revokedAt, revokedAt) || other.revokedAt == revokedAt)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,const DeepCollectionEquality().hash(_scope),reason,startsAt,expiresAt,revokedAt,active);

@override
String toString() {
  return 'SupportGrant(id: $id, scope: $scope, reason: $reason, startsAt: $startsAt, expiresAt: $expiresAt, revokedAt: $revokedAt, active: $active)';
}


}

/// @nodoc
abstract mixin class _$SupportGrantCopyWith<$Res> implements $SupportGrantCopyWith<$Res> {
  factory _$SupportGrantCopyWith(_SupportGrant value, $Res Function(_SupportGrant) _then) = __$SupportGrantCopyWithImpl;
@override @useResult
$Res call({
 String id, List<String> scope, String reason, DateTime startsAt, DateTime expiresAt, DateTime? revokedAt, bool active
});




}
/// @nodoc
class __$SupportGrantCopyWithImpl<$Res>
    implements _$SupportGrantCopyWith<$Res> {
  __$SupportGrantCopyWithImpl(this._self, this._then);

  final _SupportGrant _self;
  final $Res Function(_SupportGrant) _then;

/// Create a copy of SupportGrant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? scope = null,Object? reason = null,Object? startsAt = null,Object? expiresAt = null,Object? revokedAt = freezed,Object? active = null,}) {
  return _then(_SupportGrant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self._scope : scope // ignore: cast_nullable_to_non_nullable
as List<String>,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,startsAt: null == startsAt ? _self.startsAt : startsAt // ignore: cast_nullable_to_non_nullable
as DateTime,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,revokedAt: freezed == revokedAt ? _self.revokedAt : revokedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$SaTenantCounts {

 int get employees; int get branches; int get sites;@JsonKey(name: 'check_ins_7d') int get checkIns7d;
/// Create a copy of SaTenantCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaTenantCountsCopyWith<SaTenantCounts> get copyWith => _$SaTenantCountsCopyWithImpl<SaTenantCounts>(this as SaTenantCounts, _$identity);

  /// Serializes this SaTenantCounts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaTenantCounts&&(identical(other.employees, employees) || other.employees == employees)&&(identical(other.branches, branches) || other.branches == branches)&&(identical(other.sites, sites) || other.sites == sites)&&(identical(other.checkIns7d, checkIns7d) || other.checkIns7d == checkIns7d));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,employees,branches,sites,checkIns7d);

@override
String toString() {
  return 'SaTenantCounts(employees: $employees, branches: $branches, sites: $sites, checkIns7d: $checkIns7d)';
}


}

/// @nodoc
abstract mixin class $SaTenantCountsCopyWith<$Res>  {
  factory $SaTenantCountsCopyWith(SaTenantCounts value, $Res Function(SaTenantCounts) _then) = _$SaTenantCountsCopyWithImpl;
@useResult
$Res call({
 int employees, int branches, int sites,@JsonKey(name: 'check_ins_7d') int checkIns7d
});




}
/// @nodoc
class _$SaTenantCountsCopyWithImpl<$Res>
    implements $SaTenantCountsCopyWith<$Res> {
  _$SaTenantCountsCopyWithImpl(this._self, this._then);

  final SaTenantCounts _self;
  final $Res Function(SaTenantCounts) _then;

/// Create a copy of SaTenantCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employees = null,Object? branches = null,Object? sites = null,Object? checkIns7d = null,}) {
  return _then(_self.copyWith(
employees: null == employees ? _self.employees : employees // ignore: cast_nullable_to_non_nullable
as int,branches: null == branches ? _self.branches : branches // ignore: cast_nullable_to_non_nullable
as int,sites: null == sites ? _self.sites : sites // ignore: cast_nullable_to_non_nullable
as int,checkIns7d: null == checkIns7d ? _self.checkIns7d : checkIns7d // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SaTenantCounts].
extension SaTenantCountsPatterns on SaTenantCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaTenantCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaTenantCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaTenantCounts value)  $default,){
final _that = this;
switch (_that) {
case _SaTenantCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaTenantCounts value)?  $default,){
final _that = this;
switch (_that) {
case _SaTenantCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int employees,  int branches,  int sites, @JsonKey(name: 'check_ins_7d')  int checkIns7d)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaTenantCounts() when $default != null:
return $default(_that.employees,_that.branches,_that.sites,_that.checkIns7d);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int employees,  int branches,  int sites, @JsonKey(name: 'check_ins_7d')  int checkIns7d)  $default,) {final _that = this;
switch (_that) {
case _SaTenantCounts():
return $default(_that.employees,_that.branches,_that.sites,_that.checkIns7d);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int employees,  int branches,  int sites, @JsonKey(name: 'check_ins_7d')  int checkIns7d)?  $default,) {final _that = this;
switch (_that) {
case _SaTenantCounts() when $default != null:
return $default(_that.employees,_that.branches,_that.sites,_that.checkIns7d);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaTenantCounts implements SaTenantCounts {
  const _SaTenantCounts({this.employees = 0, this.branches = 0, this.sites = 0, @JsonKey(name: 'check_ins_7d') this.checkIns7d = 0});
  factory _SaTenantCounts.fromJson(Map<String, dynamic> json) => _$SaTenantCountsFromJson(json);

@override@JsonKey() final  int employees;
@override@JsonKey() final  int branches;
@override@JsonKey() final  int sites;
@override@JsonKey(name: 'check_ins_7d') final  int checkIns7d;

/// Create a copy of SaTenantCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaTenantCountsCopyWith<_SaTenantCounts> get copyWith => __$SaTenantCountsCopyWithImpl<_SaTenantCounts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaTenantCountsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaTenantCounts&&(identical(other.employees, employees) || other.employees == employees)&&(identical(other.branches, branches) || other.branches == branches)&&(identical(other.sites, sites) || other.sites == sites)&&(identical(other.checkIns7d, checkIns7d) || other.checkIns7d == checkIns7d));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,employees,branches,sites,checkIns7d);

@override
String toString() {
  return 'SaTenantCounts(employees: $employees, branches: $branches, sites: $sites, checkIns7d: $checkIns7d)';
}


}

/// @nodoc
abstract mixin class _$SaTenantCountsCopyWith<$Res> implements $SaTenantCountsCopyWith<$Res> {
  factory _$SaTenantCountsCopyWith(_SaTenantCounts value, $Res Function(_SaTenantCounts) _then) = __$SaTenantCountsCopyWithImpl;
@override @useResult
$Res call({
 int employees, int branches, int sites,@JsonKey(name: 'check_ins_7d') int checkIns7d
});




}
/// @nodoc
class __$SaTenantCountsCopyWithImpl<$Res>
    implements _$SaTenantCountsCopyWith<$Res> {
  __$SaTenantCountsCopyWithImpl(this._self, this._then);

  final _SaTenantCounts _self;
  final $Res Function(_SaTenantCounts) _then;

/// Create a copy of SaTenantCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employees = null,Object? branches = null,Object? sites = null,Object? checkIns7d = null,}) {
  return _then(_SaTenantCounts(
employees: null == employees ? _self.employees : employees // ignore: cast_nullable_to_non_nullable
as int,branches: null == branches ? _self.branches : branches // ignore: cast_nullable_to_non_nullable
as int,sites: null == sites ? _self.sites : sites // ignore: cast_nullable_to_non_nullable
as int,checkIns7d: null == checkIns7d ? _self.checkIns7d : checkIns7d // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$SaTenantDetail {

 Map<String, dynamic> get tenant; Map<String, dynamic>? get plan; Map<String, dynamic>? get subscription; List<UsagePoint> get usage; SaTenantCounts get counts; List<Map<String, dynamic>> get invoices; List<SupportGrant> get supportGrants;
/// Create a copy of SaTenantDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaTenantDetailCopyWith<SaTenantDetail> get copyWith => _$SaTenantDetailCopyWithImpl<SaTenantDetail>(this as SaTenantDetail, _$identity);

  /// Serializes this SaTenantDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaTenantDetail&&const DeepCollectionEquality().equals(other.tenant, tenant)&&const DeepCollectionEquality().equals(other.plan, plan)&&const DeepCollectionEquality().equals(other.subscription, subscription)&&const DeepCollectionEquality().equals(other.usage, usage)&&(identical(other.counts, counts) || other.counts == counts)&&const DeepCollectionEquality().equals(other.invoices, invoices)&&const DeepCollectionEquality().equals(other.supportGrants, supportGrants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(tenant),const DeepCollectionEquality().hash(plan),const DeepCollectionEquality().hash(subscription),const DeepCollectionEquality().hash(usage),counts,const DeepCollectionEquality().hash(invoices),const DeepCollectionEquality().hash(supportGrants));

@override
String toString() {
  return 'SaTenantDetail(tenant: $tenant, plan: $plan, subscription: $subscription, usage: $usage, counts: $counts, invoices: $invoices, supportGrants: $supportGrants)';
}


}

/// @nodoc
abstract mixin class $SaTenantDetailCopyWith<$Res>  {
  factory $SaTenantDetailCopyWith(SaTenantDetail value, $Res Function(SaTenantDetail) _then) = _$SaTenantDetailCopyWithImpl;
@useResult
$Res call({
 Map<String, dynamic> tenant, Map<String, dynamic>? plan, Map<String, dynamic>? subscription, List<UsagePoint> usage, SaTenantCounts counts, List<Map<String, dynamic>> invoices, List<SupportGrant> supportGrants
});


$SaTenantCountsCopyWith<$Res> get counts;

}
/// @nodoc
class _$SaTenantDetailCopyWithImpl<$Res>
    implements $SaTenantDetailCopyWith<$Res> {
  _$SaTenantDetailCopyWithImpl(this._self, this._then);

  final SaTenantDetail _self;
  final $Res Function(SaTenantDetail) _then;

/// Create a copy of SaTenantDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tenant = null,Object? plan = freezed,Object? subscription = freezed,Object? usage = null,Object? counts = null,Object? invoices = null,Object? supportGrants = null,}) {
  return _then(_self.copyWith(
tenant: null == tenant ? _self.tenant : tenant // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,plan: freezed == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,subscription: freezed == subscription ? _self.subscription : subscription // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,usage: null == usage ? _self.usage : usage // ignore: cast_nullable_to_non_nullable
as List<UsagePoint>,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as SaTenantCounts,invoices: null == invoices ? _self.invoices : invoices // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,supportGrants: null == supportGrants ? _self.supportGrants : supportGrants // ignore: cast_nullable_to_non_nullable
as List<SupportGrant>,
  ));
}
/// Create a copy of SaTenantDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaTenantCountsCopyWith<$Res> get counts {
  
  return $SaTenantCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}


/// Adds pattern-matching-related methods to [SaTenantDetail].
extension SaTenantDetailPatterns on SaTenantDetail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaTenantDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaTenantDetail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaTenantDetail value)  $default,){
final _that = this;
switch (_that) {
case _SaTenantDetail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaTenantDetail value)?  $default,){
final _that = this;
switch (_that) {
case _SaTenantDetail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, dynamic> tenant,  Map<String, dynamic>? plan,  Map<String, dynamic>? subscription,  List<UsagePoint> usage,  SaTenantCounts counts,  List<Map<String, dynamic>> invoices,  List<SupportGrant> supportGrants)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaTenantDetail() when $default != null:
return $default(_that.tenant,_that.plan,_that.subscription,_that.usage,_that.counts,_that.invoices,_that.supportGrants);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, dynamic> tenant,  Map<String, dynamic>? plan,  Map<String, dynamic>? subscription,  List<UsagePoint> usage,  SaTenantCounts counts,  List<Map<String, dynamic>> invoices,  List<SupportGrant> supportGrants)  $default,) {final _that = this;
switch (_that) {
case _SaTenantDetail():
return $default(_that.tenant,_that.plan,_that.subscription,_that.usage,_that.counts,_that.invoices,_that.supportGrants);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, dynamic> tenant,  Map<String, dynamic>? plan,  Map<String, dynamic>? subscription,  List<UsagePoint> usage,  SaTenantCounts counts,  List<Map<String, dynamic>> invoices,  List<SupportGrant> supportGrants)?  $default,) {final _that = this;
switch (_that) {
case _SaTenantDetail() when $default != null:
return $default(_that.tenant,_that.plan,_that.subscription,_that.usage,_that.counts,_that.invoices,_that.supportGrants);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SaTenantDetail implements SaTenantDetail {
  const _SaTenantDetail({required final  Map<String, dynamic> tenant, final  Map<String, dynamic>? plan, final  Map<String, dynamic>? subscription, final  List<UsagePoint> usage = const <UsagePoint>[], this.counts = const SaTenantCounts(), final  List<Map<String, dynamic>> invoices = const <Map<String, dynamic>>[], final  List<SupportGrant> supportGrants = const <SupportGrant>[]}): _tenant = tenant,_plan = plan,_subscription = subscription,_usage = usage,_invoices = invoices,_supportGrants = supportGrants;
  factory _SaTenantDetail.fromJson(Map<String, dynamic> json) => _$SaTenantDetailFromJson(json);

 final  Map<String, dynamic> _tenant;
@override Map<String, dynamic> get tenant {
  if (_tenant is EqualUnmodifiableMapView) return _tenant;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tenant);
}

 final  Map<String, dynamic>? _plan;
@override Map<String, dynamic>? get plan {
  final value = _plan;
  if (value == null) return null;
  if (_plan is EqualUnmodifiableMapView) return _plan;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _subscription;
@override Map<String, dynamic>? get subscription {
  final value = _subscription;
  if (value == null) return null;
  if (_subscription is EqualUnmodifiableMapView) return _subscription;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<UsagePoint> _usage;
@override@JsonKey() List<UsagePoint> get usage {
  if (_usage is EqualUnmodifiableListView) return _usage;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_usage);
}

@override@JsonKey() final  SaTenantCounts counts;
 final  List<Map<String, dynamic>> _invoices;
@override@JsonKey() List<Map<String, dynamic>> get invoices {
  if (_invoices is EqualUnmodifiableListView) return _invoices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_invoices);
}

 final  List<SupportGrant> _supportGrants;
@override@JsonKey() List<SupportGrant> get supportGrants {
  if (_supportGrants is EqualUnmodifiableListView) return _supportGrants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_supportGrants);
}


/// Create a copy of SaTenantDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaTenantDetailCopyWith<_SaTenantDetail> get copyWith => __$SaTenantDetailCopyWithImpl<_SaTenantDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SaTenantDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaTenantDetail&&const DeepCollectionEquality().equals(other._tenant, _tenant)&&const DeepCollectionEquality().equals(other._plan, _plan)&&const DeepCollectionEquality().equals(other._subscription, _subscription)&&const DeepCollectionEquality().equals(other._usage, _usage)&&(identical(other.counts, counts) || other.counts == counts)&&const DeepCollectionEquality().equals(other._invoices, _invoices)&&const DeepCollectionEquality().equals(other._supportGrants, _supportGrants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tenant),const DeepCollectionEquality().hash(_plan),const DeepCollectionEquality().hash(_subscription),const DeepCollectionEquality().hash(_usage),counts,const DeepCollectionEquality().hash(_invoices),const DeepCollectionEquality().hash(_supportGrants));

@override
String toString() {
  return 'SaTenantDetail(tenant: $tenant, plan: $plan, subscription: $subscription, usage: $usage, counts: $counts, invoices: $invoices, supportGrants: $supportGrants)';
}


}

/// @nodoc
abstract mixin class _$SaTenantDetailCopyWith<$Res> implements $SaTenantDetailCopyWith<$Res> {
  factory _$SaTenantDetailCopyWith(_SaTenantDetail value, $Res Function(_SaTenantDetail) _then) = __$SaTenantDetailCopyWithImpl;
@override @useResult
$Res call({
 Map<String, dynamic> tenant, Map<String, dynamic>? plan, Map<String, dynamic>? subscription, List<UsagePoint> usage, SaTenantCounts counts, List<Map<String, dynamic>> invoices, List<SupportGrant> supportGrants
});


@override $SaTenantCountsCopyWith<$Res> get counts;

}
/// @nodoc
class __$SaTenantDetailCopyWithImpl<$Res>
    implements _$SaTenantDetailCopyWith<$Res> {
  __$SaTenantDetailCopyWithImpl(this._self, this._then);

  final _SaTenantDetail _self;
  final $Res Function(_SaTenantDetail) _then;

/// Create a copy of SaTenantDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tenant = null,Object? plan = freezed,Object? subscription = freezed,Object? usage = null,Object? counts = null,Object? invoices = null,Object? supportGrants = null,}) {
  return _then(_SaTenantDetail(
tenant: null == tenant ? _self._tenant : tenant // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,plan: freezed == plan ? _self._plan : plan // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,subscription: freezed == subscription ? _self._subscription : subscription // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,usage: null == usage ? _self._usage : usage // ignore: cast_nullable_to_non_nullable
as List<UsagePoint>,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as SaTenantCounts,invoices: null == invoices ? _self._invoices : invoices // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,supportGrants: null == supportGrants ? _self._supportGrants : supportGrants // ignore: cast_nullable_to_non_nullable
as List<SupportGrant>,
  ));
}

/// Create a copy of SaTenantDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SaTenantCountsCopyWith<$Res> get counts {
  
  return $SaTenantCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}

// dart format on
