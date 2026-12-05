// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_share.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WishlistShare {

 int get wishlistId;/// The token of the secret link, null if the wishlist is not shared.
 String? get token;/// The last day on which the link works, null if it never expires.
 DateTime? get expiresOn;
/// Create a copy of WishlistShare
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistShareCopyWith<WishlistShare> get copyWith => _$WishlistShareCopyWithImpl<WishlistShare>(this as WishlistShare, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WishlistShare;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistShare&&(identical(other.wishlistId, _this.wishlistId) || other.wishlistId == _this.wishlistId)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.expiresOn, _this.expiresOn) || other.expiresOn == _this.expiresOn));
}


@override
int get hashCode {
  final _this = this as WishlistShare;
  return Object.hash(runtimeType,_this.wishlistId,_this.token,_this.expiresOn);
}

@override
String toString() {
  final _this = this as WishlistShare;
  return 'WishlistShare(wishlistId: ${_this.wishlistId}, token: ${_this.token}, expiresOn: ${_this.expiresOn})';
}


}

/// @nodoc
abstract mixin class $WishlistShareCopyWith<$Res>  {
  factory $WishlistShareCopyWith(WishlistShare value, $Res Function(WishlistShare) _then) = _$WishlistShareCopyWithImpl;
@useResult
$Res call({
 int wishlistId, String? token, DateTime? expiresOn
});




}
/// @nodoc
class _$WishlistShareCopyWithImpl<$Res>
    implements $WishlistShareCopyWith<$Res> {
  _$WishlistShareCopyWithImpl(this._self, this._then);

  final WishlistShare _self;
  final $Res Function(WishlistShare) _then;

/// Create a copy of WishlistShare
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wishlistId = null,Object? token = freezed,Object? expiresOn = freezed,}) {
  return _then(WishlistShare(
wishlistId: null == wishlistId ? _self.wishlistId : wishlistId // ignore: cast_nullable_to_non_nullable
as int,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,expiresOn: freezed == expiresOn ? _self.expiresOn : expiresOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WishlistShare].
extension WishlistSharePatterns on WishlistShare {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistShare value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistShare() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistShare value)  $default,){
final _that = this;
switch (_that) {
case _WishlistShare():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistShare value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistShare() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int wishlistId,  String? token,  DateTime? expiresOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistShare() when $default != null:
return $default(_that.wishlistId,_that.token,_that.expiresOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int wishlistId,  String? token,  DateTime? expiresOn)  $default,) {final _that = this;
switch (_that) {
case _WishlistShare():
return $default(_that.wishlistId,_that.token,_that.expiresOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int wishlistId,  String? token,  DateTime? expiresOn)?  $default,) {final _that = this;
switch (_that) {
case _WishlistShare() when $default != null:
return $default(_that.wishlistId,_that.token,_that.expiresOn);case _:
  return null;

}
}

}

/// @nodoc


class _WishlistShare implements WishlistShare {
  const _WishlistShare({required this.wishlistId, required this.token, required this.expiresOn});
  

@override final  int wishlistId;
/// The token of the secret link, null if the wishlist is not shared.
@override final  String? token;
/// The last day on which the link works, null if it never expires.
@override final  DateTime? expiresOn;

/// Create a copy of WishlistShare
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistShareCopyWith<_WishlistShare> get copyWith => __$WishlistShareCopyWithImpl<_WishlistShare>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistShare&&(identical(other.wishlistId, wishlistId) || other.wishlistId == wishlistId)&&(identical(other.token, token) || other.token == token)&&(identical(other.expiresOn, expiresOn) || other.expiresOn == expiresOn));
}


@override
int get hashCode {
    return Object.hash(runtimeType,wishlistId,token,expiresOn);
}

@override
String toString() {
    return 'WishlistShare(wishlistId: $wishlistId, token: $token, expiresOn: $expiresOn)';
}


}

/// @nodoc
abstract mixin class _$WishlistShareCopyWith<$Res> implements $WishlistShareCopyWith<$Res> {
  factory _$WishlistShareCopyWith(_WishlistShare value, $Res Function(_WishlistShare) _then) = __$WishlistShareCopyWithImpl;
@override @useResult
$Res call({
 int wishlistId, String? token, DateTime? expiresOn
});




}
/// @nodoc
class __$WishlistShareCopyWithImpl<$Res>
    implements _$WishlistShareCopyWith<$Res> {
  __$WishlistShareCopyWithImpl(this._self, this._then);

  final _WishlistShare _self;
  final $Res Function(_WishlistShare) _then;

/// Create a copy of WishlistShare
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wishlistId = null,Object? token = freezed,Object? expiresOn = freezed,}) {
  return _then(_WishlistShare(
wishlistId: null == wishlistId ? _self.wishlistId : wishlistId // ignore: cast_nullable_to_non_nullable
as int,token: freezed == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String?,expiresOn: freezed == expiresOn ? _self.expiresOn : expiresOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
