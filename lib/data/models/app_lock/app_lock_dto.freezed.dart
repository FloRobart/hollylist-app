// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_lock_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppLockDto {

@JsonKey(name: 'is_code_set') bool get isCodeSet;/// Missing from the answers of an API older than the choice to have no code.
@JsonKey(name: 'is_without_code') bool get isWithoutCode;
/// Create a copy of AppLockDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockDtoCopyWith<AppLockDto> get copyWith => _$AppLockDtoCopyWithImpl<AppLockDto>(this as AppLockDto, _$identity);

  /// Serializes this AppLockDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppLockDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockDto&&(identical(other.isCodeSet, _this.isCodeSet) || other.isCodeSet == _this.isCodeSet)&&(identical(other.isWithoutCode, _this.isWithoutCode) || other.isWithoutCode == _this.isWithoutCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppLockDto;
  return Object.hash(runtimeType,_this.isCodeSet,_this.isWithoutCode);
}

@override
String toString() {
  final _this = this as AppLockDto;
  return 'AppLockDto(isCodeSet: ${_this.isCodeSet}, isWithoutCode: ${_this.isWithoutCode})';
}


}

/// @nodoc
abstract mixin class $AppLockDtoCopyWith<$Res>  {
  factory $AppLockDtoCopyWith(AppLockDto value, $Res Function(AppLockDto) _then) = _$AppLockDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'is_code_set') bool isCodeSet,@JsonKey(name: 'is_without_code') bool isWithoutCode
});




}
/// @nodoc
class _$AppLockDtoCopyWithImpl<$Res>
    implements $AppLockDtoCopyWith<$Res> {
  _$AppLockDtoCopyWithImpl(this._self, this._then);

  final AppLockDto _self;
  final $Res Function(AppLockDto) _then;

/// Create a copy of AppLockDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isCodeSet = null,Object? isWithoutCode = null,}) {
  return _then(AppLockDto(
isCodeSet: null == isCodeSet ? _self.isCodeSet : isCodeSet // ignore: cast_nullable_to_non_nullable
as bool,isWithoutCode: null == isWithoutCode ? _self.isWithoutCode : isWithoutCode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AppLockDto].
extension AppLockDtoPatterns on AppLockDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppLockDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppLockDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppLockDto value)  $default,){
final _that = this;
switch (_that) {
case _AppLockDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppLockDto value)?  $default,){
final _that = this;
switch (_that) {
case _AppLockDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_code_set')  bool isCodeSet, @JsonKey(name: 'is_without_code')  bool isWithoutCode)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppLockDto() when $default != null:
return $default(_that.isCodeSet,_that.isWithoutCode);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_code_set')  bool isCodeSet, @JsonKey(name: 'is_without_code')  bool isWithoutCode)  $default,) {final _that = this;
switch (_that) {
case _AppLockDto():
return $default(_that.isCodeSet,_that.isWithoutCode);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'is_code_set')  bool isCodeSet, @JsonKey(name: 'is_without_code')  bool isWithoutCode)?  $default,) {final _that = this;
switch (_that) {
case _AppLockDto() when $default != null:
return $default(_that.isCodeSet,_that.isWithoutCode);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppLockDto implements AppLockDto {
  const _AppLockDto({@JsonKey(name: 'is_code_set') required this.isCodeSet, @JsonKey(name: 'is_without_code') this.isWithoutCode = false});
  factory _AppLockDto.fromJson(Map<String, dynamic> json) => _$AppLockDtoFromJson(json);

@override@JsonKey(name: 'is_code_set') final  bool isCodeSet;
/// Missing from the answers of an API older than the choice to have no code.
@override@JsonKey(name: 'is_without_code') final  bool isWithoutCode;

/// Create a copy of AppLockDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppLockDtoCopyWith<_AppLockDto> get copyWith => __$AppLockDtoCopyWithImpl<_AppLockDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppLockDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppLockDto&&(identical(other.isCodeSet, isCodeSet) || other.isCodeSet == isCodeSet)&&(identical(other.isWithoutCode, isWithoutCode) || other.isWithoutCode == isWithoutCode));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,isCodeSet,isWithoutCode);
}

@override
String toString() {
    return 'AppLockDto(isCodeSet: $isCodeSet, isWithoutCode: $isWithoutCode)';
}


}

/// @nodoc
abstract mixin class _$AppLockDtoCopyWith<$Res> implements $AppLockDtoCopyWith<$Res> {
  factory _$AppLockDtoCopyWith(_AppLockDto value, $Res Function(_AppLockDto) _then) = __$AppLockDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'is_code_set') bool isCodeSet,@JsonKey(name: 'is_without_code') bool isWithoutCode
});




}
/// @nodoc
class __$AppLockDtoCopyWithImpl<$Res>
    implements _$AppLockDtoCopyWith<$Res> {
  __$AppLockDtoCopyWithImpl(this._self, this._then);

  final _AppLockDto _self;
  final $Res Function(_AppLockDto) _then;

/// Create a copy of AppLockDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isCodeSet = null,Object? isWithoutCode = null,}) {
  return _then(_AppLockDto(
isCodeSet: null == isCodeSet ? _self.isCodeSet : isCodeSet // ignore: cast_nullable_to_non_nullable
as bool,isWithoutCode: null == isWithoutCode ? _self.isWithoutCode : isWithoutCode // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
