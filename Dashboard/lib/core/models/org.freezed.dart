// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'org.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TenantBranding {

 String get id; String get code; String get name; String? get nameEn; String? get logoPath; String? get brandColor; String get defaultLocale;
/// Create a copy of TenantBranding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TenantBrandingCopyWith<TenantBranding> get copyWith => _$TenantBrandingCopyWithImpl<TenantBranding>(this as TenantBranding, _$identity);

  /// Serializes this TenantBranding to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TenantBranding&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.logoPath, logoPath) || other.logoPath == logoPath)&&(identical(other.brandColor, brandColor) || other.brandColor == brandColor)&&(identical(other.defaultLocale, defaultLocale) || other.defaultLocale == defaultLocale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,nameEn,logoPath,brandColor,defaultLocale);

@override
String toString() {
  return 'TenantBranding(id: $id, code: $code, name: $name, nameEn: $nameEn, logoPath: $logoPath, brandColor: $brandColor, defaultLocale: $defaultLocale)';
}


}

/// @nodoc
abstract mixin class $TenantBrandingCopyWith<$Res>  {
  factory $TenantBrandingCopyWith(TenantBranding value, $Res Function(TenantBranding) _then) = _$TenantBrandingCopyWithImpl;
@useResult
$Res call({
 String id, String code, String name, String? nameEn, String? logoPath, String? brandColor, String defaultLocale
});




}
/// @nodoc
class _$TenantBrandingCopyWithImpl<$Res>
    implements $TenantBrandingCopyWith<$Res> {
  _$TenantBrandingCopyWithImpl(this._self, this._then);

  final TenantBranding _self;
  final $Res Function(TenantBranding) _then;

/// Create a copy of TenantBranding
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


/// Adds pattern-matching-related methods to [TenantBranding].
extension TenantBrandingPatterns on TenantBranding {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TenantBranding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TenantBranding() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TenantBranding value)  $default,){
final _that = this;
switch (_that) {
case _TenantBranding():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TenantBranding value)?  $default,){
final _that = this;
switch (_that) {
case _TenantBranding() when $default != null:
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
case _TenantBranding() when $default != null:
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
case _TenantBranding():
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
case _TenantBranding() when $default != null:
return $default(_that.id,_that.code,_that.name,_that.nameEn,_that.logoPath,_that.brandColor,_that.defaultLocale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TenantBranding implements TenantBranding {
  const _TenantBranding({required this.id, required this.code, required this.name, this.nameEn, this.logoPath, this.brandColor, this.defaultLocale = 'ar'});
  factory _TenantBranding.fromJson(Map<String, dynamic> json) => _$TenantBrandingFromJson(json);

@override final  String id;
@override final  String code;
@override final  String name;
@override final  String? nameEn;
@override final  String? logoPath;
@override final  String? brandColor;
@override@JsonKey() final  String defaultLocale;

/// Create a copy of TenantBranding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TenantBrandingCopyWith<_TenantBranding> get copyWith => __$TenantBrandingCopyWithImpl<_TenantBranding>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TenantBrandingToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TenantBranding&&(identical(other.id, id) || other.id == id)&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.logoPath, logoPath) || other.logoPath == logoPath)&&(identical(other.brandColor, brandColor) || other.brandColor == brandColor)&&(identical(other.defaultLocale, defaultLocale) || other.defaultLocale == defaultLocale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,code,name,nameEn,logoPath,brandColor,defaultLocale);

@override
String toString() {
  return 'TenantBranding(id: $id, code: $code, name: $name, nameEn: $nameEn, logoPath: $logoPath, brandColor: $brandColor, defaultLocale: $defaultLocale)';
}


}

/// @nodoc
abstract mixin class _$TenantBrandingCopyWith<$Res> implements $TenantBrandingCopyWith<$Res> {
  factory _$TenantBrandingCopyWith(_TenantBranding value, $Res Function(_TenantBranding) _then) = __$TenantBrandingCopyWithImpl;
@override @useResult
$Res call({
 String id, String code, String name, String? nameEn, String? logoPath, String? brandColor, String defaultLocale
});




}
/// @nodoc
class __$TenantBrandingCopyWithImpl<$Res>
    implements _$TenantBrandingCopyWith<$Res> {
  __$TenantBrandingCopyWithImpl(this._self, this._then);

  final _TenantBranding _self;
  final $Res Function(_TenantBranding) _then;

/// Create a copy of TenantBranding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? code = null,Object? name = null,Object? nameEn = freezed,Object? logoPath = freezed,Object? brandColor = freezed,Object? defaultLocale = null,}) {
  return _then(_TenantBranding(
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
mixin _$Tenant {

 String get id; String get name; String? get nameEn; String get code; String get country; String get timezone; String get defaultLocale; List<int> get weekendDays; String? get logoPath; String? get brandColor;@JsonKey(unknownEnumValue: TenantStatus.active) TenantStatus get status; String? get planId; DateTime? get trialEndsAt; Map<String, dynamic> get settings;
/// Create a copy of Tenant
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TenantCopyWith<Tenant> get copyWith => _$TenantCopyWithImpl<Tenant>(this as Tenant, _$identity);

  /// Serializes this Tenant to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Tenant&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.code, code) || other.code == code)&&(identical(other.country, country) || other.country == country)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.defaultLocale, defaultLocale) || other.defaultLocale == defaultLocale)&&const DeepCollectionEquality().equals(other.weekendDays, weekendDays)&&(identical(other.logoPath, logoPath) || other.logoPath == logoPath)&&(identical(other.brandColor, brandColor) || other.brandColor == brandColor)&&(identical(other.status, status) || other.status == status)&&(identical(other.planId, planId) || other.planId == planId)&&(identical(other.trialEndsAt, trialEndsAt) || other.trialEndsAt == trialEndsAt)&&const DeepCollectionEquality().equals(other.settings, settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,nameEn,code,country,timezone,defaultLocale,const DeepCollectionEquality().hash(weekendDays),logoPath,brandColor,status,planId,trialEndsAt,const DeepCollectionEquality().hash(settings));

@override
String toString() {
  return 'Tenant(id: $id, name: $name, nameEn: $nameEn, code: $code, country: $country, timezone: $timezone, defaultLocale: $defaultLocale, weekendDays: $weekendDays, logoPath: $logoPath, brandColor: $brandColor, status: $status, planId: $planId, trialEndsAt: $trialEndsAt, settings: $settings)';
}


}

/// @nodoc
abstract mixin class $TenantCopyWith<$Res>  {
  factory $TenantCopyWith(Tenant value, $Res Function(Tenant) _then) = _$TenantCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? nameEn, String code, String country, String timezone, String defaultLocale, List<int> weekendDays, String? logoPath, String? brandColor,@JsonKey(unknownEnumValue: TenantStatus.active) TenantStatus status, String? planId, DateTime? trialEndsAt, Map<String, dynamic> settings
});




}
/// @nodoc
class _$TenantCopyWithImpl<$Res>
    implements $TenantCopyWith<$Res> {
  _$TenantCopyWithImpl(this._self, this._then);

  final Tenant _self;
  final $Res Function(Tenant) _then;

/// Create a copy of Tenant
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? nameEn = freezed,Object? code = null,Object? country = null,Object? timezone = null,Object? defaultLocale = null,Object? weekendDays = null,Object? logoPath = freezed,Object? brandColor = freezed,Object? status = null,Object? planId = freezed,Object? trialEndsAt = freezed,Object? settings = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,defaultLocale: null == defaultLocale ? _self.defaultLocale : defaultLocale // ignore: cast_nullable_to_non_nullable
as String,weekendDays: null == weekendDays ? _self.weekendDays : weekendDays // ignore: cast_nullable_to_non_nullable
as List<int>,logoPath: freezed == logoPath ? _self.logoPath : logoPath // ignore: cast_nullable_to_non_nullable
as String?,brandColor: freezed == brandColor ? _self.brandColor : brandColor // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TenantStatus,planId: freezed == planId ? _self.planId : planId // ignore: cast_nullable_to_non_nullable
as String?,trialEndsAt: freezed == trialEndsAt ? _self.trialEndsAt : trialEndsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [Tenant].
extension TenantPatterns on Tenant {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Tenant value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Tenant() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Tenant value)  $default,){
final _that = this;
switch (_that) {
case _Tenant():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Tenant value)?  $default,){
final _that = this;
switch (_that) {
case _Tenant() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? nameEn,  String code,  String country,  String timezone,  String defaultLocale,  List<int> weekendDays,  String? logoPath,  String? brandColor, @JsonKey(unknownEnumValue: TenantStatus.active)  TenantStatus status,  String? planId,  DateTime? trialEndsAt,  Map<String, dynamic> settings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Tenant() when $default != null:
return $default(_that.id,_that.name,_that.nameEn,_that.code,_that.country,_that.timezone,_that.defaultLocale,_that.weekendDays,_that.logoPath,_that.brandColor,_that.status,_that.planId,_that.trialEndsAt,_that.settings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? nameEn,  String code,  String country,  String timezone,  String defaultLocale,  List<int> weekendDays,  String? logoPath,  String? brandColor, @JsonKey(unknownEnumValue: TenantStatus.active)  TenantStatus status,  String? planId,  DateTime? trialEndsAt,  Map<String, dynamic> settings)  $default,) {final _that = this;
switch (_that) {
case _Tenant():
return $default(_that.id,_that.name,_that.nameEn,_that.code,_that.country,_that.timezone,_that.defaultLocale,_that.weekendDays,_that.logoPath,_that.brandColor,_that.status,_that.planId,_that.trialEndsAt,_that.settings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? nameEn,  String code,  String country,  String timezone,  String defaultLocale,  List<int> weekendDays,  String? logoPath,  String? brandColor, @JsonKey(unknownEnumValue: TenantStatus.active)  TenantStatus status,  String? planId,  DateTime? trialEndsAt,  Map<String, dynamic> settings)?  $default,) {final _that = this;
switch (_that) {
case _Tenant() when $default != null:
return $default(_that.id,_that.name,_that.nameEn,_that.code,_that.country,_that.timezone,_that.defaultLocale,_that.weekendDays,_that.logoPath,_that.brandColor,_that.status,_that.planId,_that.trialEndsAt,_that.settings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Tenant implements Tenant {
  const _Tenant({required this.id, required this.name, this.nameEn, required this.code, this.country = 'EG', this.timezone = 'Africa/Cairo', this.defaultLocale = 'ar', final  List<int> weekendDays = const <int>[5, 6], this.logoPath, this.brandColor, @JsonKey(unknownEnumValue: TenantStatus.active) this.status = TenantStatus.active, this.planId, this.trialEndsAt, final  Map<String, dynamic> settings = const <String, dynamic>{}}): _weekendDays = weekendDays,_settings = settings;
  factory _Tenant.fromJson(Map<String, dynamic> json) => _$TenantFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? nameEn;
@override final  String code;
@override@JsonKey() final  String country;
@override@JsonKey() final  String timezone;
@override@JsonKey() final  String defaultLocale;
 final  List<int> _weekendDays;
@override@JsonKey() List<int> get weekendDays {
  if (_weekendDays is EqualUnmodifiableListView) return _weekendDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weekendDays);
}

@override final  String? logoPath;
@override final  String? brandColor;
@override@JsonKey(unknownEnumValue: TenantStatus.active) final  TenantStatus status;
@override final  String? planId;
@override final  DateTime? trialEndsAt;
 final  Map<String, dynamic> _settings;
@override@JsonKey() Map<String, dynamic> get settings {
  if (_settings is EqualUnmodifiableMapView) return _settings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_settings);
}


/// Create a copy of Tenant
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TenantCopyWith<_Tenant> get copyWith => __$TenantCopyWithImpl<_Tenant>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TenantToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Tenant&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.code, code) || other.code == code)&&(identical(other.country, country) || other.country == country)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.defaultLocale, defaultLocale) || other.defaultLocale == defaultLocale)&&const DeepCollectionEquality().equals(other._weekendDays, _weekendDays)&&(identical(other.logoPath, logoPath) || other.logoPath == logoPath)&&(identical(other.brandColor, brandColor) || other.brandColor == brandColor)&&(identical(other.status, status) || other.status == status)&&(identical(other.planId, planId) || other.planId == planId)&&(identical(other.trialEndsAt, trialEndsAt) || other.trialEndsAt == trialEndsAt)&&const DeepCollectionEquality().equals(other._settings, _settings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,nameEn,code,country,timezone,defaultLocale,const DeepCollectionEquality().hash(_weekendDays),logoPath,brandColor,status,planId,trialEndsAt,const DeepCollectionEquality().hash(_settings));

@override
String toString() {
  return 'Tenant(id: $id, name: $name, nameEn: $nameEn, code: $code, country: $country, timezone: $timezone, defaultLocale: $defaultLocale, weekendDays: $weekendDays, logoPath: $logoPath, brandColor: $brandColor, status: $status, planId: $planId, trialEndsAt: $trialEndsAt, settings: $settings)';
}


}

/// @nodoc
abstract mixin class _$TenantCopyWith<$Res> implements $TenantCopyWith<$Res> {
  factory _$TenantCopyWith(_Tenant value, $Res Function(_Tenant) _then) = __$TenantCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? nameEn, String code, String country, String timezone, String defaultLocale, List<int> weekendDays, String? logoPath, String? brandColor,@JsonKey(unknownEnumValue: TenantStatus.active) TenantStatus status, String? planId, DateTime? trialEndsAt, Map<String, dynamic> settings
});




}
/// @nodoc
class __$TenantCopyWithImpl<$Res>
    implements _$TenantCopyWith<$Res> {
  __$TenantCopyWithImpl(this._self, this._then);

  final _Tenant _self;
  final $Res Function(_Tenant) _then;

/// Create a copy of Tenant
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? nameEn = freezed,Object? code = null,Object? country = null,Object? timezone = null,Object? defaultLocale = null,Object? weekendDays = null,Object? logoPath = freezed,Object? brandColor = freezed,Object? status = null,Object? planId = freezed,Object? trialEndsAt = freezed,Object? settings = null,}) {
  return _then(_Tenant(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,country: null == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,defaultLocale: null == defaultLocale ? _self.defaultLocale : defaultLocale // ignore: cast_nullable_to_non_nullable
as String,weekendDays: null == weekendDays ? _self._weekendDays : weekendDays // ignore: cast_nullable_to_non_nullable
as List<int>,logoPath: freezed == logoPath ? _self.logoPath : logoPath // ignore: cast_nullable_to_non_nullable
as String?,brandColor: freezed == brandColor ? _self.brandColor : brandColor // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TenantStatus,planId: freezed == planId ? _self.planId : planId // ignore: cast_nullable_to_non_nullable
as String?,trialEndsAt: freezed == trialEndsAt ? _self.trialEndsAt : trialEndsAt // ignore: cast_nullable_to_non_nullable
as DateTime?,settings: null == settings ? _self._settings : settings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$Branch {

 String get id; String get tenantId; String get nameAr; String? get nameEn; String? get address; bool get active;
/// Create a copy of Branch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BranchCopyWith<Branch> get copyWith => _$BranchCopyWithImpl<Branch>(this as Branch, _$identity);

  /// Serializes this Branch to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Branch&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.address, address) || other.address == address)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,nameAr,nameEn,address,active);

@override
String toString() {
  return 'Branch(id: $id, tenantId: $tenantId, nameAr: $nameAr, nameEn: $nameEn, address: $address, active: $active)';
}


}

/// @nodoc
abstract mixin class $BranchCopyWith<$Res>  {
  factory $BranchCopyWith(Branch value, $Res Function(Branch) _then) = _$BranchCopyWithImpl;
@useResult
$Res call({
 String id, String tenantId, String nameAr, String? nameEn, String? address, bool active
});




}
/// @nodoc
class _$BranchCopyWithImpl<$Res>
    implements $BranchCopyWith<$Res> {
  _$BranchCopyWithImpl(this._self, this._then);

  final Branch _self;
  final $Res Function(Branch) _then;

/// Create a copy of Branch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? nameAr = null,Object? nameEn = freezed,Object? address = freezed,Object? active = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Branch].
extension BranchPatterns on Branch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Branch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Branch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Branch value)  $default,){
final _that = this;
switch (_that) {
case _Branch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Branch value)?  $default,){
final _that = this;
switch (_that) {
case _Branch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tenantId,  String nameAr,  String? nameEn,  String? address,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Branch() when $default != null:
return $default(_that.id,_that.tenantId,_that.nameAr,_that.nameEn,_that.address,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tenantId,  String nameAr,  String? nameEn,  String? address,  bool active)  $default,) {final _that = this;
switch (_that) {
case _Branch():
return $default(_that.id,_that.tenantId,_that.nameAr,_that.nameEn,_that.address,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tenantId,  String nameAr,  String? nameEn,  String? address,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _Branch() when $default != null:
return $default(_that.id,_that.tenantId,_that.nameAr,_that.nameEn,_that.address,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Branch implements Branch {
  const _Branch({required this.id, required this.tenantId, required this.nameAr, this.nameEn, this.address, this.active = true});
  factory _Branch.fromJson(Map<String, dynamic> json) => _$BranchFromJson(json);

@override final  String id;
@override final  String tenantId;
@override final  String nameAr;
@override final  String? nameEn;
@override final  String? address;
@override@JsonKey() final  bool active;

/// Create a copy of Branch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BranchCopyWith<_Branch> get copyWith => __$BranchCopyWithImpl<_Branch>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BranchToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Branch&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.address, address) || other.address == address)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,nameAr,nameEn,address,active);

@override
String toString() {
  return 'Branch(id: $id, tenantId: $tenantId, nameAr: $nameAr, nameEn: $nameEn, address: $address, active: $active)';
}


}

/// @nodoc
abstract mixin class _$BranchCopyWith<$Res> implements $BranchCopyWith<$Res> {
  factory _$BranchCopyWith(_Branch value, $Res Function(_Branch) _then) = __$BranchCopyWithImpl;
@override @useResult
$Res call({
 String id, String tenantId, String nameAr, String? nameEn, String? address, bool active
});




}
/// @nodoc
class __$BranchCopyWithImpl<$Res>
    implements _$BranchCopyWith<$Res> {
  __$BranchCopyWithImpl(this._self, this._then);

  final _Branch _self;
  final $Res Function(_Branch) _then;

/// Create a copy of Branch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? nameAr = null,Object? nameEn = freezed,Object? address = freezed,Object? active = null,}) {
  return _then(_Branch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Department {

 String get id; String get tenantId; String get nameAr; String? get nameEn; int? get minPresence; bool get active;
/// Create a copy of Department
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DepartmentCopyWith<Department> get copyWith => _$DepartmentCopyWithImpl<Department>(this as Department, _$identity);

  /// Serializes this Department to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Department&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.minPresence, minPresence) || other.minPresence == minPresence)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,nameAr,nameEn,minPresence,active);

@override
String toString() {
  return 'Department(id: $id, tenantId: $tenantId, nameAr: $nameAr, nameEn: $nameEn, minPresence: $minPresence, active: $active)';
}


}

/// @nodoc
abstract mixin class $DepartmentCopyWith<$Res>  {
  factory $DepartmentCopyWith(Department value, $Res Function(Department) _then) = _$DepartmentCopyWithImpl;
@useResult
$Res call({
 String id, String tenantId, String nameAr, String? nameEn, int? minPresence, bool active
});




}
/// @nodoc
class _$DepartmentCopyWithImpl<$Res>
    implements $DepartmentCopyWith<$Res> {
  _$DepartmentCopyWithImpl(this._self, this._then);

  final Department _self;
  final $Res Function(Department) _then;

/// Create a copy of Department
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? nameAr = null,Object? nameEn = freezed,Object? minPresence = freezed,Object? active = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,minPresence: freezed == minPresence ? _self.minPresence : minPresence // ignore: cast_nullable_to_non_nullable
as int?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Department].
extension DepartmentPatterns on Department {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Department value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Department() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Department value)  $default,){
final _that = this;
switch (_that) {
case _Department():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Department value)?  $default,){
final _that = this;
switch (_that) {
case _Department() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tenantId,  String nameAr,  String? nameEn,  int? minPresence,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Department() when $default != null:
return $default(_that.id,_that.tenantId,_that.nameAr,_that.nameEn,_that.minPresence,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tenantId,  String nameAr,  String? nameEn,  int? minPresence,  bool active)  $default,) {final _that = this;
switch (_that) {
case _Department():
return $default(_that.id,_that.tenantId,_that.nameAr,_that.nameEn,_that.minPresence,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tenantId,  String nameAr,  String? nameEn,  int? minPresence,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _Department() when $default != null:
return $default(_that.id,_that.tenantId,_that.nameAr,_that.nameEn,_that.minPresence,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Department implements Department {
  const _Department({required this.id, required this.tenantId, required this.nameAr, this.nameEn, this.minPresence, this.active = true});
  factory _Department.fromJson(Map<String, dynamic> json) => _$DepartmentFromJson(json);

@override final  String id;
@override final  String tenantId;
@override final  String nameAr;
@override final  String? nameEn;
@override final  int? minPresence;
@override@JsonKey() final  bool active;

/// Create a copy of Department
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DepartmentCopyWith<_Department> get copyWith => __$DepartmentCopyWithImpl<_Department>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DepartmentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Department&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.minPresence, minPresence) || other.minPresence == minPresence)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,nameAr,nameEn,minPresence,active);

@override
String toString() {
  return 'Department(id: $id, tenantId: $tenantId, nameAr: $nameAr, nameEn: $nameEn, minPresence: $minPresence, active: $active)';
}


}

/// @nodoc
abstract mixin class _$DepartmentCopyWith<$Res> implements $DepartmentCopyWith<$Res> {
  factory _$DepartmentCopyWith(_Department value, $Res Function(_Department) _then) = __$DepartmentCopyWithImpl;
@override @useResult
$Res call({
 String id, String tenantId, String nameAr, String? nameEn, int? minPresence, bool active
});




}
/// @nodoc
class __$DepartmentCopyWithImpl<$Res>
    implements _$DepartmentCopyWith<$Res> {
  __$DepartmentCopyWithImpl(this._self, this._then);

  final _Department _self;
  final $Res Function(_Department) _then;

/// Create a copy of Department
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? nameAr = null,Object? nameEn = freezed,Object? minPresence = freezed,Object? active = null,}) {
  return _then(_Department(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,minPresence: freezed == minPresence ? _self.minPresence : minPresence // ignore: cast_nullable_to_non_nullable
as int?,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Shift {

 String get id; String get tenantId; String get nameAr; String? get nameEn; bool get flexible; String? get startTime;// "09:00:00"
 String? get endTime; bool? get crossesMidnight; int? get requiredMinutes; int? get graceMinutes; int get breakMinutes; List<int> get workDays; bool get active;
/// Create a copy of Shift
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShiftCopyWith<Shift> get copyWith => _$ShiftCopyWithImpl<Shift>(this as Shift, _$identity);

  /// Serializes this Shift to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Shift&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.flexible, flexible) || other.flexible == flexible)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.crossesMidnight, crossesMidnight) || other.crossesMidnight == crossesMidnight)&&(identical(other.requiredMinutes, requiredMinutes) || other.requiredMinutes == requiredMinutes)&&(identical(other.graceMinutes, graceMinutes) || other.graceMinutes == graceMinutes)&&(identical(other.breakMinutes, breakMinutes) || other.breakMinutes == breakMinutes)&&const DeepCollectionEquality().equals(other.workDays, workDays)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,nameAr,nameEn,flexible,startTime,endTime,crossesMidnight,requiredMinutes,graceMinutes,breakMinutes,const DeepCollectionEquality().hash(workDays),active);

@override
String toString() {
  return 'Shift(id: $id, tenantId: $tenantId, nameAr: $nameAr, nameEn: $nameEn, flexible: $flexible, startTime: $startTime, endTime: $endTime, crossesMidnight: $crossesMidnight, requiredMinutes: $requiredMinutes, graceMinutes: $graceMinutes, breakMinutes: $breakMinutes, workDays: $workDays, active: $active)';
}


}

/// @nodoc
abstract mixin class $ShiftCopyWith<$Res>  {
  factory $ShiftCopyWith(Shift value, $Res Function(Shift) _then) = _$ShiftCopyWithImpl;
@useResult
$Res call({
 String id, String tenantId, String nameAr, String? nameEn, bool flexible, String? startTime, String? endTime, bool? crossesMidnight, int? requiredMinutes, int? graceMinutes, int breakMinutes, List<int> workDays, bool active
});




}
/// @nodoc
class _$ShiftCopyWithImpl<$Res>
    implements $ShiftCopyWith<$Res> {
  _$ShiftCopyWithImpl(this._self, this._then);

  final Shift _self;
  final $Res Function(Shift) _then;

/// Create a copy of Shift
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? nameAr = null,Object? nameEn = freezed,Object? flexible = null,Object? startTime = freezed,Object? endTime = freezed,Object? crossesMidnight = freezed,Object? requiredMinutes = freezed,Object? graceMinutes = freezed,Object? breakMinutes = null,Object? workDays = null,Object? active = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,flexible: null == flexible ? _self.flexible : flexible // ignore: cast_nullable_to_non_nullable
as bool,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,crossesMidnight: freezed == crossesMidnight ? _self.crossesMidnight : crossesMidnight // ignore: cast_nullable_to_non_nullable
as bool?,requiredMinutes: freezed == requiredMinutes ? _self.requiredMinutes : requiredMinutes // ignore: cast_nullable_to_non_nullable
as int?,graceMinutes: freezed == graceMinutes ? _self.graceMinutes : graceMinutes // ignore: cast_nullable_to_non_nullable
as int?,breakMinutes: null == breakMinutes ? _self.breakMinutes : breakMinutes // ignore: cast_nullable_to_non_nullable
as int,workDays: null == workDays ? _self.workDays : workDays // ignore: cast_nullable_to_non_nullable
as List<int>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Shift].
extension ShiftPatterns on Shift {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Shift value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Shift() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Shift value)  $default,){
final _that = this;
switch (_that) {
case _Shift():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Shift value)?  $default,){
final _that = this;
switch (_that) {
case _Shift() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tenantId,  String nameAr,  String? nameEn,  bool flexible,  String? startTime,  String? endTime,  bool? crossesMidnight,  int? requiredMinutes,  int? graceMinutes,  int breakMinutes,  List<int> workDays,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Shift() when $default != null:
return $default(_that.id,_that.tenantId,_that.nameAr,_that.nameEn,_that.flexible,_that.startTime,_that.endTime,_that.crossesMidnight,_that.requiredMinutes,_that.graceMinutes,_that.breakMinutes,_that.workDays,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tenantId,  String nameAr,  String? nameEn,  bool flexible,  String? startTime,  String? endTime,  bool? crossesMidnight,  int? requiredMinutes,  int? graceMinutes,  int breakMinutes,  List<int> workDays,  bool active)  $default,) {final _that = this;
switch (_that) {
case _Shift():
return $default(_that.id,_that.tenantId,_that.nameAr,_that.nameEn,_that.flexible,_that.startTime,_that.endTime,_that.crossesMidnight,_that.requiredMinutes,_that.graceMinutes,_that.breakMinutes,_that.workDays,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tenantId,  String nameAr,  String? nameEn,  bool flexible,  String? startTime,  String? endTime,  bool? crossesMidnight,  int? requiredMinutes,  int? graceMinutes,  int breakMinutes,  List<int> workDays,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _Shift() when $default != null:
return $default(_that.id,_that.tenantId,_that.nameAr,_that.nameEn,_that.flexible,_that.startTime,_that.endTime,_that.crossesMidnight,_that.requiredMinutes,_that.graceMinutes,_that.breakMinutes,_that.workDays,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Shift implements Shift {
  const _Shift({required this.id, required this.tenantId, required this.nameAr, this.nameEn, this.flexible = false, this.startTime, this.endTime, this.crossesMidnight, this.requiredMinutes, this.graceMinutes, this.breakMinutes = 0, final  List<int> workDays = const <int>[0, 1, 2, 3, 4], this.active = true}): _workDays = workDays;
  factory _Shift.fromJson(Map<String, dynamic> json) => _$ShiftFromJson(json);

@override final  String id;
@override final  String tenantId;
@override final  String nameAr;
@override final  String? nameEn;
@override@JsonKey() final  bool flexible;
@override final  String? startTime;
// "09:00:00"
@override final  String? endTime;
@override final  bool? crossesMidnight;
@override final  int? requiredMinutes;
@override final  int? graceMinutes;
@override@JsonKey() final  int breakMinutes;
 final  List<int> _workDays;
@override@JsonKey() List<int> get workDays {
  if (_workDays is EqualUnmodifiableListView) return _workDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workDays);
}

@override@JsonKey() final  bool active;

/// Create a copy of Shift
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ShiftCopyWith<_Shift> get copyWith => __$ShiftCopyWithImpl<_Shift>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShiftToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Shift&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.flexible, flexible) || other.flexible == flexible)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.crossesMidnight, crossesMidnight) || other.crossesMidnight == crossesMidnight)&&(identical(other.requiredMinutes, requiredMinutes) || other.requiredMinutes == requiredMinutes)&&(identical(other.graceMinutes, graceMinutes) || other.graceMinutes == graceMinutes)&&(identical(other.breakMinutes, breakMinutes) || other.breakMinutes == breakMinutes)&&const DeepCollectionEquality().equals(other._workDays, _workDays)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,nameAr,nameEn,flexible,startTime,endTime,crossesMidnight,requiredMinutes,graceMinutes,breakMinutes,const DeepCollectionEquality().hash(_workDays),active);

@override
String toString() {
  return 'Shift(id: $id, tenantId: $tenantId, nameAr: $nameAr, nameEn: $nameEn, flexible: $flexible, startTime: $startTime, endTime: $endTime, crossesMidnight: $crossesMidnight, requiredMinutes: $requiredMinutes, graceMinutes: $graceMinutes, breakMinutes: $breakMinutes, workDays: $workDays, active: $active)';
}


}

/// @nodoc
abstract mixin class _$ShiftCopyWith<$Res> implements $ShiftCopyWith<$Res> {
  factory _$ShiftCopyWith(_Shift value, $Res Function(_Shift) _then) = __$ShiftCopyWithImpl;
@override @useResult
$Res call({
 String id, String tenantId, String nameAr, String? nameEn, bool flexible, String? startTime, String? endTime, bool? crossesMidnight, int? requiredMinutes, int? graceMinutes, int breakMinutes, List<int> workDays, bool active
});




}
/// @nodoc
class __$ShiftCopyWithImpl<$Res>
    implements _$ShiftCopyWith<$Res> {
  __$ShiftCopyWithImpl(this._self, this._then);

  final _Shift _self;
  final $Res Function(_Shift) _then;

/// Create a copy of Shift
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? nameAr = null,Object? nameEn = freezed,Object? flexible = null,Object? startTime = freezed,Object? endTime = freezed,Object? crossesMidnight = freezed,Object? requiredMinutes = freezed,Object? graceMinutes = freezed,Object? breakMinutes = null,Object? workDays = null,Object? active = null,}) {
  return _then(_Shift(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,flexible: null == flexible ? _self.flexible : flexible // ignore: cast_nullable_to_non_nullable
as bool,startTime: freezed == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String?,endTime: freezed == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as String?,crossesMidnight: freezed == crossesMidnight ? _self.crossesMidnight : crossesMidnight // ignore: cast_nullable_to_non_nullable
as bool?,requiredMinutes: freezed == requiredMinutes ? _self.requiredMinutes : requiredMinutes // ignore: cast_nullable_to_non_nullable
as int?,graceMinutes: freezed == graceMinutes ? _self.graceMinutes : graceMinutes // ignore: cast_nullable_to_non_nullable
as int?,breakMinutes: null == breakMinutes ? _self.breakMinutes : breakMinutes // ignore: cast_nullable_to_non_nullable
as int,workDays: null == workDays ? _self._workDays : workDays // ignore: cast_nullable_to_non_nullable
as List<int>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Site {

 String get id; String get tenantId; String? get branchId; String get nameAr; String? get nameEn;@JsonKey(unknownEnumValue: SiteKind.other) SiteKind get kind; double get lat; double get lng; int get radiusM; String? get address; String? get clientName; String? get projectId; List<CheckMethod> get allowedMethods; OutOfZonePolicy? get outOfZonePolicy; int? get accuracyLimitM; List<String> get wifiBssids; bool get active;
/// Create a copy of Site
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SiteCopyWith<Site> get copyWith => _$SiteCopyWithImpl<Site>(this as Site, _$identity);

  /// Serializes this Site to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Site&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.radiusM, radiusM) || other.radiusM == radiusM)&&(identical(other.address, address) || other.address == address)&&(identical(other.clientName, clientName) || other.clientName == clientName)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&const DeepCollectionEquality().equals(other.allowedMethods, allowedMethods)&&(identical(other.outOfZonePolicy, outOfZonePolicy) || other.outOfZonePolicy == outOfZonePolicy)&&(identical(other.accuracyLimitM, accuracyLimitM) || other.accuracyLimitM == accuracyLimitM)&&const DeepCollectionEquality().equals(other.wifiBssids, wifiBssids)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,branchId,nameAr,nameEn,kind,lat,lng,radiusM,address,clientName,projectId,const DeepCollectionEquality().hash(allowedMethods),outOfZonePolicy,accuracyLimitM,const DeepCollectionEquality().hash(wifiBssids),active);

@override
String toString() {
  return 'Site(id: $id, tenantId: $tenantId, branchId: $branchId, nameAr: $nameAr, nameEn: $nameEn, kind: $kind, lat: $lat, lng: $lng, radiusM: $radiusM, address: $address, clientName: $clientName, projectId: $projectId, allowedMethods: $allowedMethods, outOfZonePolicy: $outOfZonePolicy, accuracyLimitM: $accuracyLimitM, wifiBssids: $wifiBssids, active: $active)';
}


}

/// @nodoc
abstract mixin class $SiteCopyWith<$Res>  {
  factory $SiteCopyWith(Site value, $Res Function(Site) _then) = _$SiteCopyWithImpl;
@useResult
$Res call({
 String id, String tenantId, String? branchId, String nameAr, String? nameEn,@JsonKey(unknownEnumValue: SiteKind.other) SiteKind kind, double lat, double lng, int radiusM, String? address, String? clientName, String? projectId, List<CheckMethod> allowedMethods, OutOfZonePolicy? outOfZonePolicy, int? accuracyLimitM, List<String> wifiBssids, bool active
});




}
/// @nodoc
class _$SiteCopyWithImpl<$Res>
    implements $SiteCopyWith<$Res> {
  _$SiteCopyWithImpl(this._self, this._then);

  final Site _self;
  final $Res Function(Site) _then;

/// Create a copy of Site
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? branchId = freezed,Object? nameAr = null,Object? nameEn = freezed,Object? kind = null,Object? lat = null,Object? lng = null,Object? radiusM = null,Object? address = freezed,Object? clientName = freezed,Object? projectId = freezed,Object? allowedMethods = null,Object? outOfZonePolicy = freezed,Object? accuracyLimitM = freezed,Object? wifiBssids = null,Object? active = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String?,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SiteKind,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,radiusM: null == radiusM ? _self.radiusM : radiusM // ignore: cast_nullable_to_non_nullable
as int,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,projectId: freezed == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String?,allowedMethods: null == allowedMethods ? _self.allowedMethods : allowedMethods // ignore: cast_nullable_to_non_nullable
as List<CheckMethod>,outOfZonePolicy: freezed == outOfZonePolicy ? _self.outOfZonePolicy : outOfZonePolicy // ignore: cast_nullable_to_non_nullable
as OutOfZonePolicy?,accuracyLimitM: freezed == accuracyLimitM ? _self.accuracyLimitM : accuracyLimitM // ignore: cast_nullable_to_non_nullable
as int?,wifiBssids: null == wifiBssids ? _self.wifiBssids : wifiBssids // ignore: cast_nullable_to_non_nullable
as List<String>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Site].
extension SitePatterns on Site {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Site value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Site() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Site value)  $default,){
final _that = this;
switch (_that) {
case _Site():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Site value)?  $default,){
final _that = this;
switch (_that) {
case _Site() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tenantId,  String? branchId,  String nameAr,  String? nameEn, @JsonKey(unknownEnumValue: SiteKind.other)  SiteKind kind,  double lat,  double lng,  int radiusM,  String? address,  String? clientName,  String? projectId,  List<CheckMethod> allowedMethods,  OutOfZonePolicy? outOfZonePolicy,  int? accuracyLimitM,  List<String> wifiBssids,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Site() when $default != null:
return $default(_that.id,_that.tenantId,_that.branchId,_that.nameAr,_that.nameEn,_that.kind,_that.lat,_that.lng,_that.radiusM,_that.address,_that.clientName,_that.projectId,_that.allowedMethods,_that.outOfZonePolicy,_that.accuracyLimitM,_that.wifiBssids,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tenantId,  String? branchId,  String nameAr,  String? nameEn, @JsonKey(unknownEnumValue: SiteKind.other)  SiteKind kind,  double lat,  double lng,  int radiusM,  String? address,  String? clientName,  String? projectId,  List<CheckMethod> allowedMethods,  OutOfZonePolicy? outOfZonePolicy,  int? accuracyLimitM,  List<String> wifiBssids,  bool active)  $default,) {final _that = this;
switch (_that) {
case _Site():
return $default(_that.id,_that.tenantId,_that.branchId,_that.nameAr,_that.nameEn,_that.kind,_that.lat,_that.lng,_that.radiusM,_that.address,_that.clientName,_that.projectId,_that.allowedMethods,_that.outOfZonePolicy,_that.accuracyLimitM,_that.wifiBssids,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tenantId,  String? branchId,  String nameAr,  String? nameEn, @JsonKey(unknownEnumValue: SiteKind.other)  SiteKind kind,  double lat,  double lng,  int radiusM,  String? address,  String? clientName,  String? projectId,  List<CheckMethod> allowedMethods,  OutOfZonePolicy? outOfZonePolicy,  int? accuracyLimitM,  List<String> wifiBssids,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _Site() when $default != null:
return $default(_that.id,_that.tenantId,_that.branchId,_that.nameAr,_that.nameEn,_that.kind,_that.lat,_that.lng,_that.radiusM,_that.address,_that.clientName,_that.projectId,_that.allowedMethods,_that.outOfZonePolicy,_that.accuracyLimitM,_that.wifiBssids,_that.active);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Site implements Site {
  const _Site({required this.id, required this.tenantId, this.branchId, required this.nameAr, this.nameEn, @JsonKey(unknownEnumValue: SiteKind.other) this.kind = SiteKind.branch, required this.lat, required this.lng, this.radiusM = 100, this.address, this.clientName, this.projectId, final  List<CheckMethod> allowedMethods = const <CheckMethod>[CheckMethod.gps], this.outOfZonePolicy, this.accuracyLimitM, final  List<String> wifiBssids = const <String>[], this.active = true}): _allowedMethods = allowedMethods,_wifiBssids = wifiBssids;
  factory _Site.fromJson(Map<String, dynamic> json) => _$SiteFromJson(json);

@override final  String id;
@override final  String tenantId;
@override final  String? branchId;
@override final  String nameAr;
@override final  String? nameEn;
@override@JsonKey(unknownEnumValue: SiteKind.other) final  SiteKind kind;
@override final  double lat;
@override final  double lng;
@override@JsonKey() final  int radiusM;
@override final  String? address;
@override final  String? clientName;
@override final  String? projectId;
 final  List<CheckMethod> _allowedMethods;
@override@JsonKey() List<CheckMethod> get allowedMethods {
  if (_allowedMethods is EqualUnmodifiableListView) return _allowedMethods;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allowedMethods);
}

@override final  OutOfZonePolicy? outOfZonePolicy;
@override final  int? accuracyLimitM;
 final  List<String> _wifiBssids;
@override@JsonKey() List<String> get wifiBssids {
  if (_wifiBssids is EqualUnmodifiableListView) return _wifiBssids;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_wifiBssids);
}

@override@JsonKey() final  bool active;

/// Create a copy of Site
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SiteCopyWith<_Site> get copyWith => __$SiteCopyWithImpl<_Site>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SiteToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Site&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.radiusM, radiusM) || other.radiusM == radiusM)&&(identical(other.address, address) || other.address == address)&&(identical(other.clientName, clientName) || other.clientName == clientName)&&(identical(other.projectId, projectId) || other.projectId == projectId)&&const DeepCollectionEquality().equals(other._allowedMethods, _allowedMethods)&&(identical(other.outOfZonePolicy, outOfZonePolicy) || other.outOfZonePolicy == outOfZonePolicy)&&(identical(other.accuracyLimitM, accuracyLimitM) || other.accuracyLimitM == accuracyLimitM)&&const DeepCollectionEquality().equals(other._wifiBssids, _wifiBssids)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,branchId,nameAr,nameEn,kind,lat,lng,radiusM,address,clientName,projectId,const DeepCollectionEquality().hash(_allowedMethods),outOfZonePolicy,accuracyLimitM,const DeepCollectionEquality().hash(_wifiBssids),active);

@override
String toString() {
  return 'Site(id: $id, tenantId: $tenantId, branchId: $branchId, nameAr: $nameAr, nameEn: $nameEn, kind: $kind, lat: $lat, lng: $lng, radiusM: $radiusM, address: $address, clientName: $clientName, projectId: $projectId, allowedMethods: $allowedMethods, outOfZonePolicy: $outOfZonePolicy, accuracyLimitM: $accuracyLimitM, wifiBssids: $wifiBssids, active: $active)';
}


}

/// @nodoc
abstract mixin class _$SiteCopyWith<$Res> implements $SiteCopyWith<$Res> {
  factory _$SiteCopyWith(_Site value, $Res Function(_Site) _then) = __$SiteCopyWithImpl;
@override @useResult
$Res call({
 String id, String tenantId, String? branchId, String nameAr, String? nameEn,@JsonKey(unknownEnumValue: SiteKind.other) SiteKind kind, double lat, double lng, int radiusM, String? address, String? clientName, String? projectId, List<CheckMethod> allowedMethods, OutOfZonePolicy? outOfZonePolicy, int? accuracyLimitM, List<String> wifiBssids, bool active
});




}
/// @nodoc
class __$SiteCopyWithImpl<$Res>
    implements _$SiteCopyWith<$Res> {
  __$SiteCopyWithImpl(this._self, this._then);

  final _Site _self;
  final $Res Function(_Site) _then;

/// Create a copy of Site
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? branchId = freezed,Object? nameAr = null,Object? nameEn = freezed,Object? kind = null,Object? lat = null,Object? lng = null,Object? radiusM = null,Object? address = freezed,Object? clientName = freezed,Object? projectId = freezed,Object? allowedMethods = null,Object? outOfZonePolicy = freezed,Object? accuracyLimitM = freezed,Object? wifiBssids = null,Object? active = null,}) {
  return _then(_Site(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String?,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SiteKind,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,radiusM: null == radiusM ? _self.radiusM : radiusM // ignore: cast_nullable_to_non_nullable
as int,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,clientName: freezed == clientName ? _self.clientName : clientName // ignore: cast_nullable_to_non_nullable
as String?,projectId: freezed == projectId ? _self.projectId : projectId // ignore: cast_nullable_to_non_nullable
as String?,allowedMethods: null == allowedMethods ? _self._allowedMethods : allowedMethods // ignore: cast_nullable_to_non_nullable
as List<CheckMethod>,outOfZonePolicy: freezed == outOfZonePolicy ? _self.outOfZonePolicy : outOfZonePolicy // ignore: cast_nullable_to_non_nullable
as OutOfZonePolicy?,accuracyLimitM: freezed == accuracyLimitM ? _self.accuracyLimitM : accuracyLimitM // ignore: cast_nullable_to_non_nullable
as int?,wifiBssids: null == wifiBssids ? _self._wifiBssids : wifiBssids // ignore: cast_nullable_to_non_nullable
as List<String>,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Employee {

 String get id; String get tenantId; String? get userId; String? get employeeNo; String get fullNameAr; String? get fullNameEn; String? get email; String? get phone; String? get jobTitle; String? get departmentId; String? get branchId; String? get managerId;@JsonKey(unknownEnumValue: WorkType.office) WorkType get workType; Map<String, String>? get hybridSchedule; String? get shiftId; DateTime? get hiredAt;@JsonKey(unknownEnumValue: EmployeeStatus.active) EmployeeStatus get status; String? get avatarPath;
/// Create a copy of Employee
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmployeeCopyWith<Employee> get copyWith => _$EmployeeCopyWithImpl<Employee>(this as Employee, _$identity);

  /// Serializes this Employee to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Employee&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.employeeNo, employeeNo) || other.employeeNo == employeeNo)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.jobTitle, jobTitle) || other.jobTitle == jobTitle)&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.managerId, managerId) || other.managerId == managerId)&&(identical(other.workType, workType) || other.workType == workType)&&const DeepCollectionEquality().equals(other.hybridSchedule, hybridSchedule)&&(identical(other.shiftId, shiftId) || other.shiftId == shiftId)&&(identical(other.hiredAt, hiredAt) || other.hiredAt == hiredAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,userId,employeeNo,fullNameAr,fullNameEn,email,phone,jobTitle,departmentId,branchId,managerId,workType,const DeepCollectionEquality().hash(hybridSchedule),shiftId,hiredAt,status,avatarPath);

@override
String toString() {
  return 'Employee(id: $id, tenantId: $tenantId, userId: $userId, employeeNo: $employeeNo, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, email: $email, phone: $phone, jobTitle: $jobTitle, departmentId: $departmentId, branchId: $branchId, managerId: $managerId, workType: $workType, hybridSchedule: $hybridSchedule, shiftId: $shiftId, hiredAt: $hiredAt, status: $status, avatarPath: $avatarPath)';
}


}

/// @nodoc
abstract mixin class $EmployeeCopyWith<$Res>  {
  factory $EmployeeCopyWith(Employee value, $Res Function(Employee) _then) = _$EmployeeCopyWithImpl;
@useResult
$Res call({
 String id, String tenantId, String? userId, String? employeeNo, String fullNameAr, String? fullNameEn, String? email, String? phone, String? jobTitle, String? departmentId, String? branchId, String? managerId,@JsonKey(unknownEnumValue: WorkType.office) WorkType workType, Map<String, String>? hybridSchedule, String? shiftId, DateTime? hiredAt,@JsonKey(unknownEnumValue: EmployeeStatus.active) EmployeeStatus status, String? avatarPath
});




}
/// @nodoc
class _$EmployeeCopyWithImpl<$Res>
    implements $EmployeeCopyWith<$Res> {
  _$EmployeeCopyWithImpl(this._self, this._then);

  final Employee _self;
  final $Res Function(Employee) _then;

/// Create a copy of Employee
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? userId = freezed,Object? employeeNo = freezed,Object? fullNameAr = null,Object? fullNameEn = freezed,Object? email = freezed,Object? phone = freezed,Object? jobTitle = freezed,Object? departmentId = freezed,Object? branchId = freezed,Object? managerId = freezed,Object? workType = null,Object? hybridSchedule = freezed,Object? shiftId = freezed,Object? hiredAt = freezed,Object? status = null,Object? avatarPath = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,employeeNo: freezed == employeeNo ? _self.employeeNo : employeeNo // ignore: cast_nullable_to_non_nullable
as String?,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,jobTitle: freezed == jobTitle ? _self.jobTitle : jobTitle // ignore: cast_nullable_to_non_nullable
as String?,departmentId: freezed == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as String?,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String?,managerId: freezed == managerId ? _self.managerId : managerId // ignore: cast_nullable_to_non_nullable
as String?,workType: null == workType ? _self.workType : workType // ignore: cast_nullable_to_non_nullable
as WorkType,hybridSchedule: freezed == hybridSchedule ? _self.hybridSchedule : hybridSchedule // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,shiftId: freezed == shiftId ? _self.shiftId : shiftId // ignore: cast_nullable_to_non_nullable
as String?,hiredAt: freezed == hiredAt ? _self.hiredAt : hiredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EmployeeStatus,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Employee].
extension EmployeePatterns on Employee {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Employee value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Employee() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Employee value)  $default,){
final _that = this;
switch (_that) {
case _Employee():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Employee value)?  $default,){
final _that = this;
switch (_that) {
case _Employee() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tenantId,  String? userId,  String? employeeNo,  String fullNameAr,  String? fullNameEn,  String? email,  String? phone,  String? jobTitle,  String? departmentId,  String? branchId,  String? managerId, @JsonKey(unknownEnumValue: WorkType.office)  WorkType workType,  Map<String, String>? hybridSchedule,  String? shiftId,  DateTime? hiredAt, @JsonKey(unknownEnumValue: EmployeeStatus.active)  EmployeeStatus status,  String? avatarPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Employee() when $default != null:
return $default(_that.id,_that.tenantId,_that.userId,_that.employeeNo,_that.fullNameAr,_that.fullNameEn,_that.email,_that.phone,_that.jobTitle,_that.departmentId,_that.branchId,_that.managerId,_that.workType,_that.hybridSchedule,_that.shiftId,_that.hiredAt,_that.status,_that.avatarPath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tenantId,  String? userId,  String? employeeNo,  String fullNameAr,  String? fullNameEn,  String? email,  String? phone,  String? jobTitle,  String? departmentId,  String? branchId,  String? managerId, @JsonKey(unknownEnumValue: WorkType.office)  WorkType workType,  Map<String, String>? hybridSchedule,  String? shiftId,  DateTime? hiredAt, @JsonKey(unknownEnumValue: EmployeeStatus.active)  EmployeeStatus status,  String? avatarPath)  $default,) {final _that = this;
switch (_that) {
case _Employee():
return $default(_that.id,_that.tenantId,_that.userId,_that.employeeNo,_that.fullNameAr,_that.fullNameEn,_that.email,_that.phone,_that.jobTitle,_that.departmentId,_that.branchId,_that.managerId,_that.workType,_that.hybridSchedule,_that.shiftId,_that.hiredAt,_that.status,_that.avatarPath);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tenantId,  String? userId,  String? employeeNo,  String fullNameAr,  String? fullNameEn,  String? email,  String? phone,  String? jobTitle,  String? departmentId,  String? branchId,  String? managerId, @JsonKey(unknownEnumValue: WorkType.office)  WorkType workType,  Map<String, String>? hybridSchedule,  String? shiftId,  DateTime? hiredAt, @JsonKey(unknownEnumValue: EmployeeStatus.active)  EmployeeStatus status,  String? avatarPath)?  $default,) {final _that = this;
switch (_that) {
case _Employee() when $default != null:
return $default(_that.id,_that.tenantId,_that.userId,_that.employeeNo,_that.fullNameAr,_that.fullNameEn,_that.email,_that.phone,_that.jobTitle,_that.departmentId,_that.branchId,_that.managerId,_that.workType,_that.hybridSchedule,_that.shiftId,_that.hiredAt,_that.status,_that.avatarPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Employee implements Employee {
  const _Employee({required this.id, required this.tenantId, this.userId, this.employeeNo, required this.fullNameAr, this.fullNameEn, this.email, this.phone, this.jobTitle, this.departmentId, this.branchId, this.managerId, @JsonKey(unknownEnumValue: WorkType.office) this.workType = WorkType.office, final  Map<String, String>? hybridSchedule, this.shiftId, this.hiredAt, @JsonKey(unknownEnumValue: EmployeeStatus.active) this.status = EmployeeStatus.active, this.avatarPath}): _hybridSchedule = hybridSchedule;
  factory _Employee.fromJson(Map<String, dynamic> json) => _$EmployeeFromJson(json);

@override final  String id;
@override final  String tenantId;
@override final  String? userId;
@override final  String? employeeNo;
@override final  String fullNameAr;
@override final  String? fullNameEn;
@override final  String? email;
@override final  String? phone;
@override final  String? jobTitle;
@override final  String? departmentId;
@override final  String? branchId;
@override final  String? managerId;
@override@JsonKey(unknownEnumValue: WorkType.office) final  WorkType workType;
 final  Map<String, String>? _hybridSchedule;
@override Map<String, String>? get hybridSchedule {
  final value = _hybridSchedule;
  if (value == null) return null;
  if (_hybridSchedule is EqualUnmodifiableMapView) return _hybridSchedule;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  String? shiftId;
@override final  DateTime? hiredAt;
@override@JsonKey(unknownEnumValue: EmployeeStatus.active) final  EmployeeStatus status;
@override final  String? avatarPath;

/// Create a copy of Employee
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmployeeCopyWith<_Employee> get copyWith => __$EmployeeCopyWithImpl<_Employee>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmployeeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Employee&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.employeeNo, employeeNo) || other.employeeNo == employeeNo)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.email, email) || other.email == email)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.jobTitle, jobTitle) || other.jobTitle == jobTitle)&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.managerId, managerId) || other.managerId == managerId)&&(identical(other.workType, workType) || other.workType == workType)&&const DeepCollectionEquality().equals(other._hybridSchedule, _hybridSchedule)&&(identical(other.shiftId, shiftId) || other.shiftId == shiftId)&&(identical(other.hiredAt, hiredAt) || other.hiredAt == hiredAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,userId,employeeNo,fullNameAr,fullNameEn,email,phone,jobTitle,departmentId,branchId,managerId,workType,const DeepCollectionEquality().hash(_hybridSchedule),shiftId,hiredAt,status,avatarPath);

@override
String toString() {
  return 'Employee(id: $id, tenantId: $tenantId, userId: $userId, employeeNo: $employeeNo, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, email: $email, phone: $phone, jobTitle: $jobTitle, departmentId: $departmentId, branchId: $branchId, managerId: $managerId, workType: $workType, hybridSchedule: $hybridSchedule, shiftId: $shiftId, hiredAt: $hiredAt, status: $status, avatarPath: $avatarPath)';
}


}

/// @nodoc
abstract mixin class _$EmployeeCopyWith<$Res> implements $EmployeeCopyWith<$Res> {
  factory _$EmployeeCopyWith(_Employee value, $Res Function(_Employee) _then) = __$EmployeeCopyWithImpl;
@override @useResult
$Res call({
 String id, String tenantId, String? userId, String? employeeNo, String fullNameAr, String? fullNameEn, String? email, String? phone, String? jobTitle, String? departmentId, String? branchId, String? managerId,@JsonKey(unknownEnumValue: WorkType.office) WorkType workType, Map<String, String>? hybridSchedule, String? shiftId, DateTime? hiredAt,@JsonKey(unknownEnumValue: EmployeeStatus.active) EmployeeStatus status, String? avatarPath
});




}
/// @nodoc
class __$EmployeeCopyWithImpl<$Res>
    implements _$EmployeeCopyWith<$Res> {
  __$EmployeeCopyWithImpl(this._self, this._then);

  final _Employee _self;
  final $Res Function(_Employee) _then;

/// Create a copy of Employee
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? userId = freezed,Object? employeeNo = freezed,Object? fullNameAr = null,Object? fullNameEn = freezed,Object? email = freezed,Object? phone = freezed,Object? jobTitle = freezed,Object? departmentId = freezed,Object? branchId = freezed,Object? managerId = freezed,Object? workType = null,Object? hybridSchedule = freezed,Object? shiftId = freezed,Object? hiredAt = freezed,Object? status = null,Object? avatarPath = freezed,}) {
  return _then(_Employee(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,employeeNo: freezed == employeeNo ? _self.employeeNo : employeeNo // ignore: cast_nullable_to_non_nullable
as String?,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,jobTitle: freezed == jobTitle ? _self.jobTitle : jobTitle // ignore: cast_nullable_to_non_nullable
as String?,departmentId: freezed == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as String?,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String?,managerId: freezed == managerId ? _self.managerId : managerId // ignore: cast_nullable_to_non_nullable
as String?,workType: null == workType ? _self.workType : workType // ignore: cast_nullable_to_non_nullable
as WorkType,hybridSchedule: freezed == hybridSchedule ? _self._hybridSchedule : hybridSchedule // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,shiftId: freezed == shiftId ? _self.shiftId : shiftId // ignore: cast_nullable_to_non_nullable
as String?,hiredAt: freezed == hiredAt ? _self.hiredAt : hiredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EmployeeStatus,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DirectoryEntry {

 String get id; String get tenantId; String get fullNameAr; String? get fullNameEn; String? get jobTitle; String? get departmentId; String? get branchId; String? get managerId;@JsonKey(unknownEnumValue: WorkType.office) WorkType get workType; String? get avatarPath;@JsonKey(unknownEnumValue: EmployeeStatus.active) EmployeeStatus get status;
/// Create a copy of DirectoryEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DirectoryEntryCopyWith<DirectoryEntry> get copyWith => _$DirectoryEntryCopyWithImpl<DirectoryEntry>(this as DirectoryEntry, _$identity);

  /// Serializes this DirectoryEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DirectoryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.jobTitle, jobTitle) || other.jobTitle == jobTitle)&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.managerId, managerId) || other.managerId == managerId)&&(identical(other.workType, workType) || other.workType == workType)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,fullNameAr,fullNameEn,jobTitle,departmentId,branchId,managerId,workType,avatarPath,status);

@override
String toString() {
  return 'DirectoryEntry(id: $id, tenantId: $tenantId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, jobTitle: $jobTitle, departmentId: $departmentId, branchId: $branchId, managerId: $managerId, workType: $workType, avatarPath: $avatarPath, status: $status)';
}


}

/// @nodoc
abstract mixin class $DirectoryEntryCopyWith<$Res>  {
  factory $DirectoryEntryCopyWith(DirectoryEntry value, $Res Function(DirectoryEntry) _then) = _$DirectoryEntryCopyWithImpl;
@useResult
$Res call({
 String id, String tenantId, String fullNameAr, String? fullNameEn, String? jobTitle, String? departmentId, String? branchId, String? managerId,@JsonKey(unknownEnumValue: WorkType.office) WorkType workType, String? avatarPath,@JsonKey(unknownEnumValue: EmployeeStatus.active) EmployeeStatus status
});




}
/// @nodoc
class _$DirectoryEntryCopyWithImpl<$Res>
    implements $DirectoryEntryCopyWith<$Res> {
  _$DirectoryEntryCopyWithImpl(this._self, this._then);

  final DirectoryEntry _self;
  final $Res Function(DirectoryEntry) _then;

/// Create a copy of DirectoryEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? tenantId = null,Object? fullNameAr = null,Object? fullNameEn = freezed,Object? jobTitle = freezed,Object? departmentId = freezed,Object? branchId = freezed,Object? managerId = freezed,Object? workType = null,Object? avatarPath = freezed,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,jobTitle: freezed == jobTitle ? _self.jobTitle : jobTitle // ignore: cast_nullable_to_non_nullable
as String?,departmentId: freezed == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as String?,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String?,managerId: freezed == managerId ? _self.managerId : managerId // ignore: cast_nullable_to_non_nullable
as String?,workType: null == workType ? _self.workType : workType // ignore: cast_nullable_to_non_nullable
as WorkType,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EmployeeStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [DirectoryEntry].
extension DirectoryEntryPatterns on DirectoryEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DirectoryEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DirectoryEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DirectoryEntry value)  $default,){
final _that = this;
switch (_that) {
case _DirectoryEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DirectoryEntry value)?  $default,){
final _that = this;
switch (_that) {
case _DirectoryEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String tenantId,  String fullNameAr,  String? fullNameEn,  String? jobTitle,  String? departmentId,  String? branchId,  String? managerId, @JsonKey(unknownEnumValue: WorkType.office)  WorkType workType,  String? avatarPath, @JsonKey(unknownEnumValue: EmployeeStatus.active)  EmployeeStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DirectoryEntry() when $default != null:
return $default(_that.id,_that.tenantId,_that.fullNameAr,_that.fullNameEn,_that.jobTitle,_that.departmentId,_that.branchId,_that.managerId,_that.workType,_that.avatarPath,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String tenantId,  String fullNameAr,  String? fullNameEn,  String? jobTitle,  String? departmentId,  String? branchId,  String? managerId, @JsonKey(unknownEnumValue: WorkType.office)  WorkType workType,  String? avatarPath, @JsonKey(unknownEnumValue: EmployeeStatus.active)  EmployeeStatus status)  $default,) {final _that = this;
switch (_that) {
case _DirectoryEntry():
return $default(_that.id,_that.tenantId,_that.fullNameAr,_that.fullNameEn,_that.jobTitle,_that.departmentId,_that.branchId,_that.managerId,_that.workType,_that.avatarPath,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String tenantId,  String fullNameAr,  String? fullNameEn,  String? jobTitle,  String? departmentId,  String? branchId,  String? managerId, @JsonKey(unknownEnumValue: WorkType.office)  WorkType workType,  String? avatarPath, @JsonKey(unknownEnumValue: EmployeeStatus.active)  EmployeeStatus status)?  $default,) {final _that = this;
switch (_that) {
case _DirectoryEntry() when $default != null:
return $default(_that.id,_that.tenantId,_that.fullNameAr,_that.fullNameEn,_that.jobTitle,_that.departmentId,_that.branchId,_that.managerId,_that.workType,_that.avatarPath,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DirectoryEntry implements DirectoryEntry {
  const _DirectoryEntry({required this.id, required this.tenantId, required this.fullNameAr, this.fullNameEn, this.jobTitle, this.departmentId, this.branchId, this.managerId, @JsonKey(unknownEnumValue: WorkType.office) this.workType = WorkType.office, this.avatarPath, @JsonKey(unknownEnumValue: EmployeeStatus.active) this.status = EmployeeStatus.active});
  factory _DirectoryEntry.fromJson(Map<String, dynamic> json) => _$DirectoryEntryFromJson(json);

@override final  String id;
@override final  String tenantId;
@override final  String fullNameAr;
@override final  String? fullNameEn;
@override final  String? jobTitle;
@override final  String? departmentId;
@override final  String? branchId;
@override final  String? managerId;
@override@JsonKey(unknownEnumValue: WorkType.office) final  WorkType workType;
@override final  String? avatarPath;
@override@JsonKey(unknownEnumValue: EmployeeStatus.active) final  EmployeeStatus status;

/// Create a copy of DirectoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DirectoryEntryCopyWith<_DirectoryEntry> get copyWith => __$DirectoryEntryCopyWithImpl<_DirectoryEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DirectoryEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DirectoryEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.tenantId, tenantId) || other.tenantId == tenantId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.jobTitle, jobTitle) || other.jobTitle == jobTitle)&&(identical(other.departmentId, departmentId) || other.departmentId == departmentId)&&(identical(other.branchId, branchId) || other.branchId == branchId)&&(identical(other.managerId, managerId) || other.managerId == managerId)&&(identical(other.workType, workType) || other.workType == workType)&&(identical(other.avatarPath, avatarPath) || other.avatarPath == avatarPath)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,tenantId,fullNameAr,fullNameEn,jobTitle,departmentId,branchId,managerId,workType,avatarPath,status);

@override
String toString() {
  return 'DirectoryEntry(id: $id, tenantId: $tenantId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, jobTitle: $jobTitle, departmentId: $departmentId, branchId: $branchId, managerId: $managerId, workType: $workType, avatarPath: $avatarPath, status: $status)';
}


}

/// @nodoc
abstract mixin class _$DirectoryEntryCopyWith<$Res> implements $DirectoryEntryCopyWith<$Res> {
  factory _$DirectoryEntryCopyWith(_DirectoryEntry value, $Res Function(_DirectoryEntry) _then) = __$DirectoryEntryCopyWithImpl;
@override @useResult
$Res call({
 String id, String tenantId, String fullNameAr, String? fullNameEn, String? jobTitle, String? departmentId, String? branchId, String? managerId,@JsonKey(unknownEnumValue: WorkType.office) WorkType workType, String? avatarPath,@JsonKey(unknownEnumValue: EmployeeStatus.active) EmployeeStatus status
});




}
/// @nodoc
class __$DirectoryEntryCopyWithImpl<$Res>
    implements _$DirectoryEntryCopyWith<$Res> {
  __$DirectoryEntryCopyWithImpl(this._self, this._then);

  final _DirectoryEntry _self;
  final $Res Function(_DirectoryEntry) _then;

/// Create a copy of DirectoryEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? tenantId = null,Object? fullNameAr = null,Object? fullNameEn = freezed,Object? jobTitle = freezed,Object? departmentId = freezed,Object? branchId = freezed,Object? managerId = freezed,Object? workType = null,Object? avatarPath = freezed,Object? status = null,}) {
  return _then(_DirectoryEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,tenantId: null == tenantId ? _self.tenantId : tenantId // ignore: cast_nullable_to_non_nullable
as String,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: freezed == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String?,jobTitle: freezed == jobTitle ? _self.jobTitle : jobTitle // ignore: cast_nullable_to_non_nullable
as String?,departmentId: freezed == departmentId ? _self.departmentId : departmentId // ignore: cast_nullable_to_non_nullable
as String?,branchId: freezed == branchId ? _self.branchId : branchId // ignore: cast_nullable_to_non_nullable
as String?,managerId: freezed == managerId ? _self.managerId : managerId // ignore: cast_nullable_to_non_nullable
as String?,workType: null == workType ? _self.workType : workType // ignore: cast_nullable_to_non_nullable
as WorkType,avatarPath: freezed == avatarPath ? _self.avatarPath : avatarPath // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as EmployeeStatus,
  ));
}


}


/// @nodoc
mixin _$Device {

 String get id; String get employeeId; String get platform; String? get model; String? get osVersion;@JsonKey(unknownEnumValue: DeviceStatus.revoked) DeviceStatus get status; DateTime? get requestedAt; DateTime? get approvedAt; DateTime? get revokedAt;
/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceCopyWith<Device> get copyWith => _$DeviceCopyWithImpl<Device>(this as Device, _$identity);

  /// Serializes this Device to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Device&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.model, model) || other.model == model)&&(identical(other.osVersion, osVersion) || other.osVersion == osVersion)&&(identical(other.status, status) || other.status == status)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.approvedAt, approvedAt) || other.approvedAt == approvedAt)&&(identical(other.revokedAt, revokedAt) || other.revokedAt == revokedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,platform,model,osVersion,status,requestedAt,approvedAt,revokedAt);

@override
String toString() {
  return 'Device(id: $id, employeeId: $employeeId, platform: $platform, model: $model, osVersion: $osVersion, status: $status, requestedAt: $requestedAt, approvedAt: $approvedAt, revokedAt: $revokedAt)';
}


}

/// @nodoc
abstract mixin class $DeviceCopyWith<$Res>  {
  factory $DeviceCopyWith(Device value, $Res Function(Device) _then) = _$DeviceCopyWithImpl;
@useResult
$Res call({
 String id, String employeeId, String platform, String? model, String? osVersion,@JsonKey(unknownEnumValue: DeviceStatus.revoked) DeviceStatus status, DateTime? requestedAt, DateTime? approvedAt, DateTime? revokedAt
});




}
/// @nodoc
class _$DeviceCopyWithImpl<$Res>
    implements $DeviceCopyWith<$Res> {
  _$DeviceCopyWithImpl(this._self, this._then);

  final Device _self;
  final $Res Function(Device) _then;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? employeeId = null,Object? platform = null,Object? model = freezed,Object? osVersion = freezed,Object? status = null,Object? requestedAt = freezed,Object? approvedAt = freezed,Object? revokedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,osVersion: freezed == osVersion ? _self.osVersion : osVersion // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DeviceStatus,requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,revokedAt: freezed == revokedAt ? _self.revokedAt : revokedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Device].
extension DevicePatterns on Device {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Device value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Device() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Device value)  $default,){
final _that = this;
switch (_that) {
case _Device():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Device value)?  $default,){
final _that = this;
switch (_that) {
case _Device() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String employeeId,  String platform,  String? model,  String? osVersion, @JsonKey(unknownEnumValue: DeviceStatus.revoked)  DeviceStatus status,  DateTime? requestedAt,  DateTime? approvedAt,  DateTime? revokedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Device() when $default != null:
return $default(_that.id,_that.employeeId,_that.platform,_that.model,_that.osVersion,_that.status,_that.requestedAt,_that.approvedAt,_that.revokedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String employeeId,  String platform,  String? model,  String? osVersion, @JsonKey(unknownEnumValue: DeviceStatus.revoked)  DeviceStatus status,  DateTime? requestedAt,  DateTime? approvedAt,  DateTime? revokedAt)  $default,) {final _that = this;
switch (_that) {
case _Device():
return $default(_that.id,_that.employeeId,_that.platform,_that.model,_that.osVersion,_that.status,_that.requestedAt,_that.approvedAt,_that.revokedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String employeeId,  String platform,  String? model,  String? osVersion, @JsonKey(unknownEnumValue: DeviceStatus.revoked)  DeviceStatus status,  DateTime? requestedAt,  DateTime? approvedAt,  DateTime? revokedAt)?  $default,) {final _that = this;
switch (_that) {
case _Device() when $default != null:
return $default(_that.id,_that.employeeId,_that.platform,_that.model,_that.osVersion,_that.status,_that.requestedAt,_that.approvedAt,_that.revokedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Device implements Device {
  const _Device({required this.id, required this.employeeId, required this.platform, this.model, this.osVersion, @JsonKey(unknownEnumValue: DeviceStatus.revoked) required this.status, this.requestedAt, this.approvedAt, this.revokedAt});
  factory _Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);

@override final  String id;
@override final  String employeeId;
@override final  String platform;
@override final  String? model;
@override final  String? osVersion;
@override@JsonKey(unknownEnumValue: DeviceStatus.revoked) final  DeviceStatus status;
@override final  DateTime? requestedAt;
@override final  DateTime? approvedAt;
@override final  DateTime? revokedAt;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceCopyWith<_Device> get copyWith => __$DeviceCopyWithImpl<_Device>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DeviceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Device&&(identical(other.id, id) || other.id == id)&&(identical(other.employeeId, employeeId) || other.employeeId == employeeId)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.model, model) || other.model == model)&&(identical(other.osVersion, osVersion) || other.osVersion == osVersion)&&(identical(other.status, status) || other.status == status)&&(identical(other.requestedAt, requestedAt) || other.requestedAt == requestedAt)&&(identical(other.approvedAt, approvedAt) || other.approvedAt == approvedAt)&&(identical(other.revokedAt, revokedAt) || other.revokedAt == revokedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,employeeId,platform,model,osVersion,status,requestedAt,approvedAt,revokedAt);

@override
String toString() {
  return 'Device(id: $id, employeeId: $employeeId, platform: $platform, model: $model, osVersion: $osVersion, status: $status, requestedAt: $requestedAt, approvedAt: $approvedAt, revokedAt: $revokedAt)';
}


}

/// @nodoc
abstract mixin class _$DeviceCopyWith<$Res> implements $DeviceCopyWith<$Res> {
  factory _$DeviceCopyWith(_Device value, $Res Function(_Device) _then) = __$DeviceCopyWithImpl;
@override @useResult
$Res call({
 String id, String employeeId, String platform, String? model, String? osVersion,@JsonKey(unknownEnumValue: DeviceStatus.revoked) DeviceStatus status, DateTime? requestedAt, DateTime? approvedAt, DateTime? revokedAt
});




}
/// @nodoc
class __$DeviceCopyWithImpl<$Res>
    implements _$DeviceCopyWith<$Res> {
  __$DeviceCopyWithImpl(this._self, this._then);

  final _Device _self;
  final $Res Function(_Device) _then;

/// Create a copy of Device
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? employeeId = null,Object? platform = null,Object? model = freezed,Object? osVersion = freezed,Object? status = null,Object? requestedAt = freezed,Object? approvedAt = freezed,Object? revokedAt = freezed,}) {
  return _then(_Device(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,employeeId: null == employeeId ? _self.employeeId : employeeId // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,osVersion: freezed == osVersion ? _self.osVersion : osVersion // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DeviceStatus,requestedAt: freezed == requestedAt ? _self.requestedAt : requestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,approvedAt: freezed == approvedAt ? _self.approvedAt : approvedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,revokedAt: freezed == revokedAt ? _self.revokedAt : revokedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$UserRole {

 String get id; String get userId; String get role;
/// Create a copy of UserRole
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserRoleCopyWith<UserRole> get copyWith => _$UserRoleCopyWithImpl<UserRole>(this as UserRole, _$identity);

  /// Serializes this UserRole to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserRole&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,role);

@override
String toString() {
  return 'UserRole(id: $id, userId: $userId, role: $role)';
}


}

/// @nodoc
abstract mixin class $UserRoleCopyWith<$Res>  {
  factory $UserRoleCopyWith(UserRole value, $Res Function(UserRole) _then) = _$UserRoleCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String role
});




}
/// @nodoc
class _$UserRoleCopyWithImpl<$Res>
    implements $UserRoleCopyWith<$Res> {
  _$UserRoleCopyWithImpl(this._self, this._then);

  final UserRole _self;
  final $Res Function(UserRole) _then;

/// Create a copy of UserRole
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? role = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserRole].
extension UserRolePatterns on UserRole {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserRole value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserRole() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserRole value)  $default,){
final _that = this;
switch (_that) {
case _UserRole():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserRole value)?  $default,){
final _that = this;
switch (_that) {
case _UserRole() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserRole() when $default != null:
return $default(_that.id,_that.userId,_that.role);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String role)  $default,) {final _that = this;
switch (_that) {
case _UserRole():
return $default(_that.id,_that.userId,_that.role);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String role)?  $default,) {final _that = this;
switch (_that) {
case _UserRole() when $default != null:
return $default(_that.id,_that.userId,_that.role);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserRole implements UserRole {
  const _UserRole({required this.id, required this.userId, required this.role});
  factory _UserRole.fromJson(Map<String, dynamic> json) => _$UserRoleFromJson(json);

@override final  String id;
@override final  String userId;
@override final  String role;

/// Create a copy of UserRole
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserRoleCopyWith<_UserRole> get copyWith => __$UserRoleCopyWithImpl<_UserRole>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserRoleToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserRole&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,userId,role);

@override
String toString() {
  return 'UserRole(id: $id, userId: $userId, role: $role)';
}


}

/// @nodoc
abstract mixin class _$UserRoleCopyWith<$Res> implements $UserRoleCopyWith<$Res> {
  factory _$UserRoleCopyWith(_UserRole value, $Res Function(_UserRole) _then) = __$UserRoleCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String role
});




}
/// @nodoc
class __$UserRoleCopyWithImpl<$Res>
    implements _$UserRoleCopyWith<$Res> {
  __$UserRoleCopyWithImpl(this._self, this._then);

  final _UserRole _self;
  final $Res Function(_UserRole) _then;

/// Create a copy of UserRole
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? role = null,}) {
  return _then(_UserRole(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
