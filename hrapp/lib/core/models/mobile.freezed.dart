// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mobile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TenantPublic {

 String get id; String get code; String get name; String? get nameEn; String? get logoPath; String? get brandColor; String get defaultLocale;
/// Create a copy of TenantPublic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TenantPublicCopyWith<TenantPublic> get copyWith => _$TenantPublicCopyWithImpl<TenantPublic>(this as TenantPublic, _$identity);

  /// Serializes this TenantPublic to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TenantPublic&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.logoPath, logoPath) || other.logoPath == logoPath)&&(identical(other.brandColor, brandColor) || other.brandColor == brandColor)&&(identical(other.defaultLocale, defaultLocale) || other.defaultLocale == defaultLocale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,nameEn,logoPath,brandColor,defaultLocale);

@override
String toString() {
  return 'TenantPublic(id: $id, code: $code, name: $name, nameEn: $nameEn, logoPath: $logoPath, brandColor: $brandColor, defaultLocale: $defaultLocale)';
}


}

/// @nodoc
abstract mixin class $TenantPublicCopyWith<$Res>  {
  factory $TenantPublicCopyWith(TenantPublic value, $Res Function(TenantPublic) _then) = _$TenantPublicCopyWithImpl;
@useResult
$Res call({
 String id, String code, String name, String? nameEn, String? logoPath, String? brandColor, String defaultLocale
});




}
/// @nodoc
class _$TenantPublicCopyWithImpl<$Res>
    implements $TenantPublicCopyWith<$Res> {
  _$TenantPublicCopyWithImpl(this._self, this._then);

  final TenantPublic _self;
  final $Res Function(TenantPublic) _then;

/// Create a copy of TenantPublic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? code = null,Object? name = null,Object? nameEn = freezed,Object? logoPath = freezed,Object? brandColor = freezed,Object? defaultLocale = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,logoPath: freezed == logoPath ? _self.logoPath : logoPath // ignore: cast_nullable_to_non_nullable
as String?,brandColor: freezed == brandColor ? _self.brandColor : brandColor // ignore: cast_nullable_to_non_nullable
as String?,defaultLocale: null == defaultLocale ? _self.defaultLocale : defaultLocale // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TenantPublic].
extension TenantPublicPatterns on TenantPublic {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TenantPublic value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TenantPublic() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TenantPublic value)  $default,){
final _that = this;
switch (_that) {
case _TenantPublic():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TenantPublic value)?  $default,){
final _that = this;
switch (_that) {
case _TenantPublic() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String code,  String name,  String? nameEn,  String? logoPath,  String? brandColor,  String defaultLocale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TenantPublic() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.nameEn,_that.logoPath,_that.brandColor,_that.defaultLocale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String code,  String name,  String? nameEn,  String? logoPath,  String? brandColor,  String defaultLocale)  $default,) {final _that = this;
switch (_that) {
case _TenantPublic():
return $default(_that.id,_that.code,_that.name,_that.nameEn,_that.logoPath,_that.brandColor,_that.defaultLocale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String code,  String name,  String? nameEn,  String? logoPath,  String? brandColor,  String defaultLocale)?  $default,) {final _that = this;
switch (_that) {
case _TenantPublic() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.nameEn,_that.logoPath,_that.brandColor,_that.defaultLocale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TenantPublic implements TenantPublic {
  const _TenantPublic({required this.id, required this.code, required this.name, this.nameEn, this.logoPath, this.brandColor, this.defaultLocale = 'ar'});
  factory _TenantPublic.fromJson(Map<String, dynamic> json) => _$TenantPublicFromJson(json);

@override final  String id;
@override final  String code;
@override final  String name;
@override final  String? nameEn;
@override final  String? logoPath;
@override final  String? brandColor;
@override@JsonKey() final  String defaultLocale;

/// Create a copy of TenantPublic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TenantPublicCopyWith<_TenantPublic> get copyWith => __$TenantPublicCopyWithImpl<_TenantPublic>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TenantPublicToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TenantPublic&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.logoPath, logoPath) || other.logoPath == logoPath)&&(identical(other.brandColor, brandColor) || other.brandColor == brandColor)&&(identical(other.defaultLocale, defaultLocale) || other.defaultLocale == defaultLocale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,nameEn,logoPath,brandColor,defaultLocale);

@override
String toString() {
  return 'TenantPublic(id: $id, code: $code, name: $name, nameEn: $nameEn, logoPath: $logoPath, brandColor: $brandColor, defaultLocale: $defaultLocale)';
}


}

/// @nodoc
abstract mixin class _$TenantPublicCopyWith<$Res> implements $TenantPublicCopyWith<$Res> {
  factory _$TenantPublicCopyWith(_TenantPublic value, $Res Function(_TenantPublic) _then) = __$TenantPublicCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String name, String? nameEn, String? logoPath, String? brandColor, String defaultLocale
});




}
/// @nodoc
class __$TenantPublicCopyWithImpl<$Res>
    implements _$TenantPublicCopyWith<$Res> {
  __$TenantPublicCopyWithImpl(this._self, this._then);

  final _TenantPublic _self;
  final $Res Function(_TenantPublic) _then;

/// Create a copy of TenantPublic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,Object? nameEn = freezed,Object? logoPath = freezed,Object? brandColor = freezed,Object? defaultLocale = null,}) {
  return _then(_TenantPublic(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,logoPath: freezed == logoPath ? _self.logoPath : logoPath // ignore: cast_nullable_to_non_nullable
as String?,brandColor: freezed == brandColor ? _self.brandColor : brandColor // ignore: cast_nullable_to_non_nullable
as String?,defaultLocale: null == defaultLocale ? _self.defaultLocale : defaultLocale // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$DeviceBinding {

 String get status; String get deviceId;
/// Create a copy of DeviceBinding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceBindingCopyWith<DeviceBinding> get copyWith => _$DeviceBindingCopyWithImpl<DeviceBinding>(this as DeviceBinding, _$identity);

  /// Serializes this DeviceBinding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceBinding&&(identical(other.status, status) || other.status == status)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,deviceId);

@override
String toString() {
  return 'DeviceBinding(status: $status, deviceId: $deviceId)';
}


}

/// @nodoc
abstract mixin class $DeviceBindingCopyWith<$Res>  {
  factory $DeviceBindingCopyWith(DeviceBinding value, $Res Function(DeviceBinding) _then) = _$DeviceBindingCopyWithImpl;
@useResult
$Res call({
 String status, String deviceId
});




}
/// @nodoc
class _$DeviceBindingCopyWithImpl<$Res>
    implements $DeviceBindingCopyWith<$Res> {
  _$DeviceBindingCopyWithImpl(this._self, this._then);

  final DeviceBinding _self;
  final $Res Function(DeviceBinding) _then;

/// Create a copy of DeviceBinding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? deviceId = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceBinding].
extension DeviceBindingPatterns on DeviceBinding {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceBinding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceBinding() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceBinding value)  $default,){
final _that = this;
switch (_that) {
case _DeviceBinding():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceBinding value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceBinding() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  String deviceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceBinding() when $default != null:
return $default(_that.status,_that.deviceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  String deviceId)  $default,) {final _that = this;
switch (_that) {
case _DeviceBinding():
return $default(_that.status,_that.deviceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  String deviceId)?  $default,) {final _that = this;
switch (_that) {
case _DeviceBinding() when $default != null:
return $default(_that.status,_that.deviceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DeviceBinding implements DeviceBinding {
  const _DeviceBinding({required this.status, required this.deviceId});
  factory _DeviceBinding.fromJson(Map<String, dynamic> json) => _$DeviceBindingFromJson(json);

@override final  String status;
@override final  String deviceId;

/// Create a copy of DeviceBinding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceBindingCopyWith<_DeviceBinding> get copyWith => __$DeviceBindingCopyWithImpl<_DeviceBinding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceBindingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceBinding&&(identical(other.status, status) || other.status == status)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,deviceId);

@override
String toString() {
  return 'DeviceBinding(status: $status, deviceId: $deviceId)';
}


}

/// @nodoc
abstract mixin class _$DeviceBindingCopyWith<$Res> implements $DeviceBindingCopyWith<$Res> {
  factory _$DeviceBindingCopyWith(_DeviceBinding value, $Res Function(_DeviceBinding) _then) = __$DeviceBindingCopyWithImpl;
@override @useResult
$Res call({
 String status, String deviceId
});




}
/// @nodoc
class __$DeviceBindingCopyWithImpl<$Res>
    implements _$DeviceBindingCopyWith<$Res> {
  __$DeviceBindingCopyWithImpl(this._self, this._then);

  final _DeviceBinding _self;
  final $Res Function(_DeviceBinding) _then;

/// Create a copy of DeviceBinding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? deviceId = null,}) {
  return _then(_DeviceBinding(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$JwtClaims {

 String? get tenantId; String? get employeeId; List<String> get roles; bool get platformAdmin;
/// Create a copy of JwtClaims
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JwtClaimsCopyWith<JwtClaims> get copyWith => _$JwtClaimsCopyWithImpl<JwtClaims>(this as JwtClaims, _$identity);

  /// Serializes this JwtClaims to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JwtClaims&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&const DeepCollectionEquality().equals(other.roles, roles)&&(identical(other.platformAdmin, platformAdmin) || other.platformAdmin == platformAdmin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tenantId,employeeId,const DeepCollectionEquality().hash(roles),platformAdmin);

@override
String toString() {
  return 'JwtClaims(tenantId: $tenantId, employeeId: $employeeId, roles: $roles, platformAdmin: $platformAdmin)';
}


}

/// @nodoc
abstract mixin class $JwtClaimsCopyWith<$Res>  {
  factory $JwtClaimsCopyWith(JwtClaims value, $Res Function(JwtClaims) _then) = _$JwtClaimsCopyWithImpl;
@useResult
$Res call({
 String? tenantId, String? employeeId, List<String> roles, bool platformAdmin
});




}
/// @nodoc
class _$JwtClaimsCopyWithImpl<$Res>
    implements $JwtClaimsCopyWith<$Res> {
  _$JwtClaimsCopyWithImpl(this._self, this._then);

  final JwtClaims _self;
  final $Res Function(JwtClaims) _then;

/// Create a copy of JwtClaims
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tenantId = freezed,Object? employeeId = freezed,Object? roles = null,Object? platformAdmin = null,}) {
  return _then(_self.copyWith(
tenantId: freezed == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String?,employeeId: freezed == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String?,roles: null == roles ? _self.roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,platformAdmin: null == platformAdmin ? _self.platformAdmin : platformAdmin // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [JwtClaims].
extension JwtClaimsPatterns on JwtClaims {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JwtClaims value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JwtClaims() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JwtClaims value)  $default,){
final _that = this;
switch (_that) {
case _JwtClaims():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JwtClaims value)?  $default,){
final _that = this;
switch (_that) {
case _JwtClaims() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? tenantId,  String? employeeId,  List<String> roles,  bool platformAdmin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JwtClaims() when $default != null:
return $default(_that.tenantId,_that.employeeId,_that.roles,_that.platformAdmin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? tenantId,  String? employeeId,  List<String> roles,  bool platformAdmin)  $default,) {final _that = this;
switch (_that) {
case _JwtClaims():
return $default(_that.tenantId,_that.employeeId,_that.roles,_that.platformAdmin);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? tenantId,  String? employeeId,  List<String> roles,  bool platformAdmin)?  $default,) {final _that = this;
switch (_that) {
case _JwtClaims() when $default != null:
return $default(_that.tenantId,_that.employeeId,_that.roles,_that.platformAdmin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JwtClaims extends JwtClaims {
  const _JwtClaims({this.tenantId, this.employeeId, final  List<String> roles = const <String>[], this.platformAdmin = false}): _roles = roles,super._();
  factory _JwtClaims.fromJson(Map<String, dynamic> json) => _$JwtClaimsFromJson(json);

@override final  String? tenantId;
@override final  String? employeeId;
 final  List<String> _roles;
@override@JsonKey() List<String> get roles {
  if (_roles is EqualUnmodifiableListView) return _roles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roles);
}

@override@JsonKey() final  bool platformAdmin;

/// Create a copy of JwtClaims
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JwtClaimsCopyWith<_JwtClaims> get copyWith => __$JwtClaimsCopyWithImpl<_JwtClaims>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JwtClaimsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JwtClaims&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&const DeepCollectionEquality().equals(other._roles, _roles)&&(identical(other.platformAdmin, platformAdmin) || other.platformAdmin == platformAdmin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tenantId,employeeId,const DeepCollectionEquality().hash(_roles),platformAdmin);

@override
String toString() {
  return 'JwtClaims(tenantId: $tenantId, employeeId: $employeeId, roles: $roles, platformAdmin: $platformAdmin)';
}


}

/// @nodoc
abstract mixin class _$JwtClaimsCopyWith<$Res> implements $JwtClaimsCopyWith<$Res> {
  factory _$JwtClaimsCopyWith(_JwtClaims value, $Res Function(_JwtClaims) _then) = __$JwtClaimsCopyWithImpl;
@override @useResult
$Res call({
 String? tenantId, String? employeeId, List<String> roles, bool platformAdmin
});




}
/// @nodoc
class __$JwtClaimsCopyWithImpl<$Res>
    implements _$JwtClaimsCopyWith<$Res> {
  __$JwtClaimsCopyWithImpl(this._self, this._then);

  final _JwtClaims _self;
  final $Res Function(_JwtClaims) _then;

/// Create a copy of JwtClaims
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tenantId = freezed,Object? employeeId = freezed,Object? roles = null,Object? platformAdmin = null,}) {
  return _then(_JwtClaims(
tenantId: freezed == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String?,employeeId: freezed == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String?,roles: null == roles ? _self._roles : roles // ignore: cast_nullable_to_non_nullable
as List<String>,platformAdmin: null == platformAdmin ? _self.platformAdmin : platformAdmin // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$TeamToday {

 DateTime get date;/// Keyed by day status (`present`, `late`, `leave`, `not_yet`, `weekend`, …); missing = 0.
 Map<String, int> get counts; List<TeamTodayRow> get people;
/// Create a copy of TeamToday
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamTodayCopyWith<TeamToday> get copyWith => _$TeamTodayCopyWithImpl<TeamToday>(this as TeamToday, _$identity);

  /// Serializes this TeamToday to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamToday&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other.counts, counts)&&const DeepCollectionEquality().equals(other.people, people));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,const DeepCollectionEquality().hash(counts),const DeepCollectionEquality().hash(people));

@override
String toString() {
  return 'TeamToday(date: $date, counts: $counts, people: $people)';
}


}

/// @nodoc
abstract mixin class $TeamTodayCopyWith<$Res>  {
  factory $TeamTodayCopyWith(TeamToday value, $Res Function(TeamToday) _then) = _$TeamTodayCopyWithImpl;
@useResult
$Res call({
 DateTime date, Map<String, int> counts, List<TeamTodayRow> people
});




}
/// @nodoc
class _$TeamTodayCopyWithImpl<$Res>
    implements $TeamTodayCopyWith<$Res> {
  _$TeamTodayCopyWithImpl(this._self, this._then);

  final TeamToday _self;
  final $Res Function(TeamToday) _then;

/// Create a copy of TeamToday
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? counts = null,Object? people = null,}) {
  return _then(_self.copyWith(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,people: null == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as List<TeamTodayRow>,
  ));
}

}


/// Adds pattern-matching-related methods to [TeamToday].
extension TeamTodayPatterns on TeamToday {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamToday value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamToday() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamToday value)  $default,){
final _that = this;
switch (_that) {
case _TeamToday():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamToday value)?  $default,){
final _that = this;
switch (_that) {
case _TeamToday() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime date,  Map<String, int> counts,  List<TeamTodayRow> people)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamToday() when $default != null:
return $default(_that.date,_that.counts,_that.people);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime date,  Map<String, int> counts,  List<TeamTodayRow> people)  $default,) {final _that = this;
switch (_that) {
case _TeamToday():
return $default(_that.date,_that.counts,_that.people);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime date,  Map<String, int> counts,  List<TeamTodayRow> people)?  $default,) {final _that = this;
switch (_that) {
case _TeamToday() when $default != null:
return $default(_that.date,_that.counts,_that.people);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamToday extends TeamToday {
  const _TeamToday({required this.date, final  Map<String, int> counts = const <String, int>{}, final  List<TeamTodayRow> people = const <TeamTodayRow>[]}): _counts = counts,_people = people,super._();
  factory _TeamToday.fromJson(Map<String, dynamic> json) => _$TeamTodayFromJson(json);

@override final  DateTime date;
/// Keyed by day status (`present`, `late`, `leave`, `not_yet`, `weekend`, …); missing = 0.
 final  Map<String, int> _counts;
/// Keyed by day status (`present`, `late`, `leave`, `not_yet`, `weekend`, …); missing = 0.
@override@JsonKey() Map<String, int> get counts {
  if (_counts is EqualUnmodifiableMapView) return _counts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_counts);
}

 final  List<TeamTodayRow> _people;
@override@JsonKey() List<TeamTodayRow> get people {
  if (_people is EqualUnmodifiableListView) return _people;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_people);
}


/// Create a copy of TeamToday
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamTodayCopyWith<_TeamToday> get copyWith => __$TeamTodayCopyWithImpl<_TeamToday>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamTodayToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamToday&&(identical(other.date, date) || other.date == date)&&const DeepCollectionEquality().equals(other._counts, _counts)&&const DeepCollectionEquality().equals(other._people, _people));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,date,const DeepCollectionEquality().hash(_counts),const DeepCollectionEquality().hash(_people));

@override
String toString() {
  return 'TeamToday(date: $date, counts: $counts, people: $people)';
}


}

/// @nodoc
abstract mixin class _$TeamTodayCopyWith<$Res> implements $TeamTodayCopyWith<$Res> {
  factory _$TeamTodayCopyWith(_TeamToday value, $Res Function(_TeamToday) _then) = __$TeamTodayCopyWithImpl;
@override @useResult
$Res call({
 DateTime date, Map<String, int> counts, List<TeamTodayRow> people
});




}
/// @nodoc
class __$TeamTodayCopyWithImpl<$Res>
    implements _$TeamTodayCopyWith<$Res> {
  __$TeamTodayCopyWithImpl(this._self, this._then);

  final _TeamToday _self;
  final $Res Function(_TeamToday) _then;

/// Create a copy of TeamToday
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? counts = null,Object? people = null,}) {
  return _then(_TeamToday(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,counts: null == counts ? _self._counts : counts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,people: null == people ? _self._people : people // ignore: cast_nullable_to_non_nullable
as List<TeamTodayRow>,
  ));
}


}


/// @nodoc
mixin _$TeamTodayRow {

 String get employeeId; String get fullNameAr; String? get fullNameEn; String? get avatarPath;@JsonKey(unknownEnumValue: DayStatus.notYet) DayStatus get status; DateTime? get firstIn; int get lateMinutes; String? get siteId; String? get siteNameAr; String? get siteNameEn; double? get distanceM; DateTime? get leaveUntil; String? get shiftStart;
/// Create a copy of TeamTodayRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamTodayRowCopyWith<TeamTodayRow> get copyWith => _$TeamTodayRowCopyWithImpl<TeamTodayRow>(this as TeamTodayRow, _$identity);

  /// Serializes this TeamTodayRow to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamTodayRow&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath)&&(identical(other.status, status) || other.status == status)&&(identical(other.firstIn, firstIn) || other.firstIn == firstIn)&&(identical(other.lateMinutes, lateMinutes) || other.lateMinutes == lateMinutes)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.siteNameAr, siteNameAr) || other.siteNameAr == siteNameAr)&&(identical(other.siteNameEn, siteNameEn) || other.siteNameEn == siteNameEn)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.leaveUntil, leaveUntil) || other.leaveUntil == leaveUntil)&&(identical(other.shiftStart, shiftStart) || other.shiftStart == shiftStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,employeeId,fullNameAr,fullNameEn,avatarPath,status,firstIn,lateMinutes,siteId,siteNameAr,siteNameEn,distanceM,leaveUntil,shiftStart);

@override
String toString() {
  return 'TeamTodayRow(employeeId: $employeeId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, avatarPath: $avatarPath, status: $status, firstIn: $firstIn, lateMinutes: $lateMinutes, siteId: $siteId, siteNameAr: $siteNameAr, siteNameEn: $siteNameEn, distanceM: $distanceM, leaveUntil: $leaveUntil, shiftStart: $shiftStart)';
}


}

/// @nodoc
abstract mixin class $TeamTodayRowCopyWith<$Res>  {
  factory $TeamTodayRowCopyWith(TeamTodayRow value, $Res Function(TeamTodayRow) _then) = _$TeamTodayRowCopyWithImpl;
@useResult
$Res call({
 String employeeId, String fullNameAr, String? fullNameEn, String? avatarPath,@JsonKey(unknownEnumValue: DayStatus.notYet) DayStatus status, DateTime? firstIn, int lateMinutes, String? siteId, String? siteNameAr, String? siteNameEn, double? distanceM, DateTime? leaveUntil, String? shiftStart
});




}
/// @nodoc
class _$TeamTodayRowCopyWithImpl<$Res>
    implements $TeamTodayRowCopyWith<$Res> {
  _$TeamTodayRowCopyWithImpl(this._self, this._then);

  final TeamTodayRow _self;
  final $Res Function(TeamTodayRow) _then;

/// Create a copy of TeamTodayRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? employeeId = null,Object? fullNameAr = null,Object? fullNameEn = freezed,Object? avatarPath = freezed,Object? status = null,Object? firstIn = freezed,Object? lateMinutes = null,Object? siteId = freezed,Object? siteNameAr = freezed,Object? siteNameEn = freezed,Object? distanceM = freezed,Object? leaveUntil = freezed,Object? shiftStart = freezed,}) {
  return _then(_self.copyWith(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DayStatus,firstIn: freezed == firstIn ? _self.firstIn : firstIn // ignore: cast_nullable_to_non_nullable
as DateTime?,lateMinutes: null == lateMinutes ? _self.lateMinutes : lateMinutes // ignore: cast_nullable_to_non_nullable
as int,siteId: freezed == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String?,siteNameAr: freezed == siteNameAr ? _self.siteNameAr : siteNameAr // ignore: cast_nullable_to_non_nullable
as String?,siteNameEn: freezed == siteNameEn ? _self.siteNameEn : siteNameEn // ignore: cast_nullable_to_non_nullable
as String?,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double?,leaveUntil: freezed == leaveUntil ? _self.leaveUntil : leaveUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,shiftStart: freezed == shiftStart ? _self.shiftStart : shiftStart // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TeamTodayRow].
extension TeamTodayRowPatterns on TeamTodayRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamTodayRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamTodayRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamTodayRow value)  $default,){
final _that = this;
switch (_that) {
case _TeamTodayRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamTodayRow value)?  $default,){
final _that = this;
switch (_that) {
case _TeamTodayRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String employeeId,  String fullNameAr,  String? fullNameEn,  String? avatarPath, @JsonKey(unknownEnumValue: DayStatus.notYet)  DayStatus status,  DateTime? firstIn,  int lateMinutes,  String? siteId,  String? siteNameAr,  String? siteNameEn,  double? distanceM,  DateTime? leaveUntil,  String? shiftStart)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamTodayRow() when $default != null:
return $default(_that.employeeId,_that.fullNameAr,_that.fullNameEn,_that.avatarPath,_that.status,_that.firstIn,_that.lateMinutes,_that.siteId,_that.siteNameAr,_that.siteNameEn,_that.distanceM,_that.leaveUntil,_that.shiftStart);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String employeeId,  String fullNameAr,  String? fullNameEn,  String? avatarPath, @JsonKey(unknownEnumValue: DayStatus.notYet)  DayStatus status,  DateTime? firstIn,  int lateMinutes,  String? siteId,  String? siteNameAr,  String? siteNameEn,  double? distanceM,  DateTime? leaveUntil,  String? shiftStart)  $default,) {final _that = this;
switch (_that) {
case _TeamTodayRow():
return $default(_that.employeeId,_that.fullNameAr,_that.fullNameEn,_that.avatarPath,_that.status,_that.firstIn,_that.lateMinutes,_that.siteId,_that.siteNameAr,_that.siteNameEn,_that.distanceM,_that.leaveUntil,_that.shiftStart);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String employeeId,  String fullNameAr,  String? fullNameEn,  String? avatarPath, @JsonKey(unknownEnumValue: DayStatus.notYet)  DayStatus status,  DateTime? firstIn,  int lateMinutes,  String? siteId,  String? siteNameAr,  String? siteNameEn,  double? distanceM,  DateTime? leaveUntil,  String? shiftStart)?  $default,) {final _that = this;
switch (_that) {
case _TeamTodayRow() when $default != null:
return $default(_that.employeeId,_that.fullNameAr,_that.fullNameEn,_that.avatarPath,_that.status,_that.firstIn,_that.lateMinutes,_that.siteId,_that.siteNameAr,_that.siteNameEn,_that.distanceM,_that.leaveUntil,_that.shiftStart);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamTodayRow implements TeamTodayRow {
  const _TeamTodayRow({required this.employeeId, required this.fullNameAr, this.fullNameEn, this.avatarPath, @JsonKey(unknownEnumValue: DayStatus.notYet) this.status = DayStatus.notYet, this.firstIn, this.lateMinutes = 0, this.siteId, this.siteNameAr, this.siteNameEn, this.distanceM, this.leaveUntil, this.shiftStart});
  factory _TeamTodayRow.fromJson(Map<String, dynamic> json) => _$TeamTodayRowFromJson(json);

@override final  String employeeId;
@override final  String fullNameAr;
@override final  String? fullNameEn;
@override final  String? avatarPath;
@override@JsonKey(unknownEnumValue: DayStatus.notYet) final  DayStatus status;
@override final  DateTime? firstIn;
@override@JsonKey() final  int lateMinutes;
@override final  String? siteId;
@override final  String? siteNameAr;
@override final  String? siteNameEn;
@override final  double? distanceM;
@override final  DateTime? leaveUntil;
@override final  String? shiftStart;

/// Create a copy of TeamTodayRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamTodayRowCopyWith<_TeamTodayRow> get copyWith => __$TeamTodayRowCopyWithImpl<_TeamTodayRow>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamTodayRowToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamTodayRow&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath)&&(identical(other.status, status) || other.status == status)&&(identical(other.firstIn, firstIn) || other.firstIn == firstIn)&&(identical(other.lateMinutes, lateMinutes) || other.lateMinutes == lateMinutes)&&(identical(other.siteId, siteId) || other.siteId == siteId)&&(identical(other.siteNameAr, siteNameAr) || other.siteNameAr == siteNameAr)&&(identical(other.siteNameEn, siteNameEn) || other.siteNameEn == siteNameEn)&&(identical(other.distanceM, distanceM) || other.distanceM == distanceM)&&(identical(other.leaveUntil, leaveUntil) || other.leaveUntil == leaveUntil)&&(identical(other.shiftStart, shiftStart) || other.shiftStart == shiftStart));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,employeeId,fullNameAr,fullNameEn,avatarPath,status,firstIn,lateMinutes,siteId,siteNameAr,siteNameEn,distanceM,leaveUntil,shiftStart);

@override
String toString() {
  return 'TeamTodayRow(employeeId: $employeeId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, avatarPath: $avatarPath, status: $status, firstIn: $firstIn, lateMinutes: $lateMinutes, siteId: $siteId, siteNameAr: $siteNameAr, siteNameEn: $siteNameEn, distanceM: $distanceM, leaveUntil: $leaveUntil, shiftStart: $shiftStart)';
}


}

/// @nodoc
abstract mixin class _$TeamTodayRowCopyWith<$Res> implements $TeamTodayRowCopyWith<$Res> {
  factory _$TeamTodayRowCopyWith(_TeamTodayRow value, $Res Function(_TeamTodayRow) _then) = __$TeamTodayRowCopyWithImpl;
@override @useResult
$Res call({
 String employeeId, String fullNameAr, String? fullNameEn, String? avatarPath,@JsonKey(unknownEnumValue: DayStatus.notYet) DayStatus status, DateTime? firstIn, int lateMinutes, String? siteId, String? siteNameAr, String? siteNameEn, double? distanceM, DateTime? leaveUntil, String? shiftStart
});




}
/// @nodoc
class __$TeamTodayRowCopyWithImpl<$Res>
    implements _$TeamTodayRowCopyWith<$Res> {
  __$TeamTodayRowCopyWithImpl(this._self, this._then);

  final _TeamTodayRow _self;
  final $Res Function(_TeamTodayRow) _then;

/// Create a copy of TeamTodayRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? employeeId = null,Object? fullNameAr = null,Object? fullNameEn = freezed,Object? avatarPath = freezed,Object? status = null,Object? firstIn = freezed,Object? lateMinutes = null,Object? siteId = freezed,Object? siteNameAr = freezed,Object? siteNameEn = freezed,Object? distanceM = freezed,Object? leaveUntil = freezed,Object? shiftStart = freezed,}) {
  return _then(_TeamTodayRow(
employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DayStatus,firstIn: freezed == firstIn ? _self.firstIn : firstIn // ignore: cast_nullable_to_non_nullable
as DateTime?,lateMinutes: null == lateMinutes ? _self.lateMinutes : lateMinutes // ignore: cast_nullable_to_non_nullable
as int,siteId: freezed == siteId ? _self.siteId : siteId // ignore: cast_nullable_to_non_nullable
as String?,siteNameAr: freezed == siteNameAr ? _self.siteNameAr : siteNameAr // ignore: cast_nullable_to_non_nullable
as String?,siteNameEn: freezed == siteNameEn ? _self.siteNameEn : siteNameEn // ignore: cast_nullable_to_non_nullable
as String?,distanceM: freezed == distanceM ? _self.distanceM : distanceM // ignore: cast_nullable_to_non_nullable
as double?,leaveUntil: freezed == leaveUntil ? _self.leaveUntil : leaveUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,shiftStart: freezed == shiftStart ? _self.shiftStart : shiftStart // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
