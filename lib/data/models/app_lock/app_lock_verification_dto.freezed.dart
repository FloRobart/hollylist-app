// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_lock_verification_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppLockVerificationDto {

 String get status;@JsonKey(name: 'remaining_attempts') int get remainingAttempts;@JsonKey(name: 'retry_after_seconds') int get retryAfterSeconds;
/// Create a copy of AppLockVerificationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockVerificationDtoCopyWith<AppLockVerificationDto> get copyWith => _$AppLockVerificationDtoCopyWithImpl<AppLockVerificationDto>(this as AppLockVerificationDto, _$identity);

  /// Serializes this AppLockVerificationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppLockVerificationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockVerificationDto&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.remainingAttempts, _this.remainingAttempts) || other.remainingAttempts == _this.remainingAttempts)&&(identical(other.retryAfterSeconds, _this.retryAfterSeconds) || other.retryAfterSeconds == _this.retryAfterSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppLockVerificationDto;
  return Object.hash(runtimeType,_this.status,_this.remainingAttempts,_this.retryAfterSeconds);
}

@override
String toString() {
  final _this = this as AppLockVerificationDto;
  return 'AppLockVerificationDto(status: ${_this.status}, remainingAttempts: ${_this.remainingAttempts}, retryAfterSeconds: ${_this.retryAfterSeconds})';
}


}

/// @nodoc
abstract mixin class $AppLockVerificationDtoCopyWith<$Res>  {
  factory $AppLockVerificationDtoCopyWith(AppLockVerificationDto value, $Res Function(AppLockVerificationDto) _then) = _$AppLockVerificationDtoCopyWithImpl;
@useResult
$Res call({
 String status,@JsonKey(name: 'remaining_attempts') int remainingAttempts,@JsonKey(name: 'retry_after_seconds') int retryAfterSeconds
});




}
/// @nodoc
class _$AppLockVerificationDtoCopyWithImpl<$Res>
    implements $AppLockVerificationDtoCopyWith<$Res> {
  _$AppLockVerificationDtoCopyWithImpl(this._self, this._then);

  final AppLockVerificationDto _self;
  final $Res Function(AppLockVerificationDto) _then;

/// Create a copy of AppLockVerificationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? remainingAttempts = null,Object? retryAfterSeconds = null,}) {
  return _then(AppLockVerificationDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,remainingAttempts: null == remainingAttempts ? _self.remainingAttempts : remainingAttempts // ignore: cast_nullable_to_non_nullable
as int,retryAfterSeconds: null == retryAfterSeconds ? _self.retryAfterSeconds : retryAfterSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AppLockVerificationDto].
extension AppLockVerificationDtoPatterns on AppLockVerificationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppLockVerificationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppLockVerificationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppLockVerificationDto value)  $default,){
final _that = this;
switch (_that) {
case _AppLockVerificationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppLockVerificationDto value)?  $default,){
final _that = this;
switch (_that) {
case _AppLockVerificationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status, @JsonKey(name: 'remaining_attempts')  int remainingAttempts, @JsonKey(name: 'retry_after_seconds')  int retryAfterSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppLockVerificationDto() when $default != null:
return $default(_that.status,_that.remainingAttempts,_that.retryAfterSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status, @JsonKey(name: 'remaining_attempts')  int remainingAttempts, @JsonKey(name: 'retry_after_seconds')  int retryAfterSeconds)  $default,) {final _that = this;
switch (_that) {
case _AppLockVerificationDto():
return $default(_that.status,_that.remainingAttempts,_that.retryAfterSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status, @JsonKey(name: 'remaining_attempts')  int remainingAttempts, @JsonKey(name: 'retry_after_seconds')  int retryAfterSeconds)?  $default,) {final _that = this;
switch (_that) {
case _AppLockVerificationDto() when $default != null:
return $default(_that.status,_that.remainingAttempts,_that.retryAfterSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppLockVerificationDto implements AppLockVerificationDto {
  const _AppLockVerificationDto({required this.status, @JsonKey(name: 'remaining_attempts') required this.remainingAttempts, @JsonKey(name: 'retry_after_seconds') required this.retryAfterSeconds});
  factory _AppLockVerificationDto.fromJson(Map<String, dynamic> json) => _$AppLockVerificationDtoFromJson(json);

@override final  String status;
@override@JsonKey(name: 'remaining_attempts') final  int remainingAttempts;
@override@JsonKey(name: 'retry_after_seconds') final  int retryAfterSeconds;

/// Create a copy of AppLockVerificationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppLockVerificationDtoCopyWith<_AppLockVerificationDto> get copyWith => __$AppLockVerificationDtoCopyWithImpl<_AppLockVerificationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppLockVerificationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppLockVerificationDto&&(identical(other.status, status) || other.status == status)&&(identical(other.remainingAttempts, remainingAttempts) || other.remainingAttempts == remainingAttempts)&&(identical(other.retryAfterSeconds, retryAfterSeconds) || other.retryAfterSeconds == retryAfterSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,status,remainingAttempts,retryAfterSeconds);
}

@override
String toString() {
    return 'AppLockVerificationDto(status: $status, remainingAttempts: $remainingAttempts, retryAfterSeconds: $retryAfterSeconds)';
}


}

/// @nodoc
abstract mixin class _$AppLockVerificationDtoCopyWith<$Res> implements $AppLockVerificationDtoCopyWith<$Res> {
  factory _$AppLockVerificationDtoCopyWith(_AppLockVerificationDto value, $Res Function(_AppLockVerificationDto) _then) = __$AppLockVerificationDtoCopyWithImpl;
@override @useResult
$Res call({
 String status,@JsonKey(name: 'remaining_attempts') int remainingAttempts,@JsonKey(name: 'retry_after_seconds') int retryAfterSeconds
});




}
/// @nodoc
class __$AppLockVerificationDtoCopyWithImpl<$Res>
    implements _$AppLockVerificationDtoCopyWith<$Res> {
  __$AppLockVerificationDtoCopyWithImpl(this._self, this._then);

  final _AppLockVerificationDto _self;
  final $Res Function(_AppLockVerificationDto) _then;

/// Create a copy of AppLockVerificationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? remainingAttempts = null,Object? retryAfterSeconds = null,}) {
  return _then(_AppLockVerificationDto(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,remainingAttempts: null == remainingAttempts ? _self.remainingAttempts : remainingAttempts // ignore: cast_nullable_to_non_nullable
as int,retryAfterSeconds: null == retryAfterSeconds ? _self.retryAfterSeconds : retryAfterSeconds // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
