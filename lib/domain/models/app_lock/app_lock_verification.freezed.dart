// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_lock_verification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppLockVerification {

 AppLockVerificationStatus get status; int get remainingAttempts;/// The time to wait before the next attempt, when the user is blocked.
 Duration get retryAfter;
/// Create a copy of AppLockVerification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppLockVerificationCopyWith<AppLockVerification> get copyWith => _$AppLockVerificationCopyWithImpl<AppLockVerification>(this as AppLockVerification, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AppLockVerification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppLockVerification&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.remainingAttempts, _this.remainingAttempts) || other.remainingAttempts == _this.remainingAttempts)&&(identical(other.retryAfter, _this.retryAfter) || other.retryAfter == _this.retryAfter));
}


@override
int get hashCode {
  final _this = this as AppLockVerification;
  return Object.hash(runtimeType,_this.status,_this.remainingAttempts,_this.retryAfter);
}

@override
String toString() {
  final _this = this as AppLockVerification;
  return 'AppLockVerification(status: ${_this.status}, remainingAttempts: ${_this.remainingAttempts}, retryAfter: ${_this.retryAfter})';
}


}

/// @nodoc
abstract mixin class $AppLockVerificationCopyWith<$Res>  {
  factory $AppLockVerificationCopyWith(AppLockVerification value, $Res Function(AppLockVerification) _then) = _$AppLockVerificationCopyWithImpl;
@useResult
$Res call({
 AppLockVerificationStatus status, int remainingAttempts, Duration retryAfter
});




}
/// @nodoc
class _$AppLockVerificationCopyWithImpl<$Res>
    implements $AppLockVerificationCopyWith<$Res> {
  _$AppLockVerificationCopyWithImpl(this._self, this._then);

  final AppLockVerification _self;
  final $Res Function(AppLockVerification) _then;

/// Create a copy of AppLockVerification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? remainingAttempts = null,Object? retryAfter = null,}) {
  return _then(AppLockVerification(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppLockVerificationStatus,remainingAttempts: null == remainingAttempts ? _self.remainingAttempts : remainingAttempts // ignore: cast_nullable_to_non_nullable
as int,retryAfter: null == retryAfter ? _self.retryAfter : retryAfter // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [AppLockVerification].
extension AppLockVerificationPatterns on AppLockVerification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppLockVerification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppLockVerification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppLockVerification value)  $default,){
final _that = this;
switch (_that) {
case _AppLockVerification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppLockVerification value)?  $default,){
final _that = this;
switch (_that) {
case _AppLockVerification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AppLockVerificationStatus status,  int remainingAttempts,  Duration retryAfter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppLockVerification() when $default != null:
return $default(_that.status,_that.remainingAttempts,_that.retryAfter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AppLockVerificationStatus status,  int remainingAttempts,  Duration retryAfter)  $default,) {final _that = this;
switch (_that) {
case _AppLockVerification():
return $default(_that.status,_that.remainingAttempts,_that.retryAfter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AppLockVerificationStatus status,  int remainingAttempts,  Duration retryAfter)?  $default,) {final _that = this;
switch (_that) {
case _AppLockVerification() when $default != null:
return $default(_that.status,_that.remainingAttempts,_that.retryAfter);case _:
  return null;

}
}

}

/// @nodoc


class _AppLockVerification extends AppLockVerification {
  const _AppLockVerification({required this.status, required this.remainingAttempts, required this.retryAfter}): super._();
  

@override final  AppLockVerificationStatus status;
@override final  int remainingAttempts;
/// The time to wait before the next attempt, when the user is blocked.
@override final  Duration retryAfter;

/// Create a copy of AppLockVerification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppLockVerificationCopyWith<_AppLockVerification> get copyWith => __$AppLockVerificationCopyWithImpl<_AppLockVerification>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppLockVerification&&(identical(other.status, status) || other.status == status)&&(identical(other.remainingAttempts, remainingAttempts) || other.remainingAttempts == remainingAttempts)&&(identical(other.retryAfter, retryAfter) || other.retryAfter == retryAfter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,remainingAttempts,retryAfter);
}

@override
String toString() {
    return 'AppLockVerification(status: $status, remainingAttempts: $remainingAttempts, retryAfter: $retryAfter)';
}


}

/// @nodoc
abstract mixin class _$AppLockVerificationCopyWith<$Res> implements $AppLockVerificationCopyWith<$Res> {
  factory _$AppLockVerificationCopyWith(_AppLockVerification value, $Res Function(_AppLockVerification) _then) = __$AppLockVerificationCopyWithImpl;
@override @useResult
$Res call({
 AppLockVerificationStatus status, int remainingAttempts, Duration retryAfter
});




}
/// @nodoc
class __$AppLockVerificationCopyWithImpl<$Res>
    implements _$AppLockVerificationCopyWith<$Res> {
  __$AppLockVerificationCopyWithImpl(this._self, this._then);

  final _AppLockVerification _self;
  final $Res Function(_AppLockVerification) _then;

/// Create a copy of AppLockVerification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? remainingAttempts = null,Object? retryAfter = null,}) {
  return _then(_AppLockVerification(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AppLockVerificationStatus,remainingAttempts: null == remainingAttempts ? _self.remainingAttempts : remainingAttempts // ignore: cast_nullable_to_non_nullable
as int,retryAfter: null == retryAfter ? _self.retryAfter : retryAfter // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

// dart format on
