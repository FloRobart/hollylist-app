// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_share_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WishlistShareDto {

@JsonKey(name: 'wishlist_id') int get wishlistId;@JsonKey(name: 'share_token') String? get shareToken;@JsonKey(name: 'expires_on') String? get expiresOn;
/// Create a copy of WishlistShareDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistShareDtoCopyWith<WishlistShareDto> get copyWith => _$WishlistShareDtoCopyWithImpl<WishlistShareDto>(this as WishlistShareDto, _$identity);

  /// Serializes this WishlistShareDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WishlistShareDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistShareDto&&(identical(other.wishlistId, _this.wishlistId) || other.wishlistId == _this.wishlistId)&&(identical(other.shareToken, _this.shareToken) || other.shareToken == _this.shareToken)&&(identical(other.expiresOn, _this.expiresOn) || other.expiresOn == _this.expiresOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WishlistShareDto;
  return Object.hash(runtimeType,_this.wishlistId,_this.shareToken,_this.expiresOn);
}

@override
String toString() {
  final _this = this as WishlistShareDto;
  return 'WishlistShareDto(wishlistId: ${_this.wishlistId}, shareToken: ${_this.shareToken}, expiresOn: ${_this.expiresOn})';
}


}

/// @nodoc
abstract mixin class $WishlistShareDtoCopyWith<$Res>  {
  factory $WishlistShareDtoCopyWith(WishlistShareDto value, $Res Function(WishlistShareDto) _then) = _$WishlistShareDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'wishlist_id') int wishlistId,@JsonKey(name: 'share_token') String? shareToken,@JsonKey(name: 'expires_on') String? expiresOn
});




}
/// @nodoc
class _$WishlistShareDtoCopyWithImpl<$Res>
    implements $WishlistShareDtoCopyWith<$Res> {
  _$WishlistShareDtoCopyWithImpl(this._self, this._then);

  final WishlistShareDto _self;
  final $Res Function(WishlistShareDto) _then;

/// Create a copy of WishlistShareDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wishlistId = null,Object? shareToken = freezed,Object? expiresOn = freezed,}) {
  return _then(WishlistShareDto(
wishlistId: null == wishlistId ? _self.wishlistId : wishlistId // ignore: cast_nullable_to_non_nullable
as int,shareToken: freezed == shareToken ? _self.shareToken : shareToken // ignore: cast_nullable_to_non_nullable
as String?,expiresOn: freezed == expiresOn ? _self.expiresOn : expiresOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WishlistShareDto].
extension WishlistShareDtoPatterns on WishlistShareDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistShareDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistShareDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistShareDto value)  $default,){
final _that = this;
switch (_that) {
case _WishlistShareDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistShareDto value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistShareDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'wishlist_id')  int wishlistId, @JsonKey(name: 'share_token')  String? shareToken, @JsonKey(name: 'expires_on')  String? expiresOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistShareDto() when $default != null:
return $default(_that.wishlistId,_that.shareToken,_that.expiresOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'wishlist_id')  int wishlistId, @JsonKey(name: 'share_token')  String? shareToken, @JsonKey(name: 'expires_on')  String? expiresOn)  $default,) {final _that = this;
switch (_that) {
case _WishlistShareDto():
return $default(_that.wishlistId,_that.shareToken,_that.expiresOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'wishlist_id')  int wishlistId, @JsonKey(name: 'share_token')  String? shareToken, @JsonKey(name: 'expires_on')  String? expiresOn)?  $default,) {final _that = this;
switch (_that) {
case _WishlistShareDto() when $default != null:
return $default(_that.wishlistId,_that.shareToken,_that.expiresOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WishlistShareDto implements WishlistShareDto {
  const _WishlistShareDto({@JsonKey(name: 'wishlist_id') required this.wishlistId, @JsonKey(name: 'share_token') required this.shareToken, @JsonKey(name: 'expires_on') required this.expiresOn});
  factory _WishlistShareDto.fromJson(Map<String, dynamic> json) => _$WishlistShareDtoFromJson(json);

@override@JsonKey(name: 'wishlist_id') final  int wishlistId;
@override@JsonKey(name: 'share_token') final  String? shareToken;
@override@JsonKey(name: 'expires_on') final  String? expiresOn;

/// Create a copy of WishlistShareDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistShareDtoCopyWith<_WishlistShareDto> get copyWith => __$WishlistShareDtoCopyWithImpl<_WishlistShareDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WishlistShareDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistShareDto&&(identical(other.wishlistId, wishlistId) || other.wishlistId == wishlistId)&&(identical(other.shareToken, shareToken) || other.shareToken == shareToken)&&(identical(other.expiresOn, expiresOn) || other.expiresOn == expiresOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wishlistId,shareToken,expiresOn);
}

@override
String toString() {
    return 'WishlistShareDto(wishlistId: $wishlistId, shareToken: $shareToken, expiresOn: $expiresOn)';
}


}

/// @nodoc
abstract mixin class _$WishlistShareDtoCopyWith<$Res> implements $WishlistShareDtoCopyWith<$Res> {
  factory _$WishlistShareDtoCopyWith(_WishlistShareDto value, $Res Function(_WishlistShareDto) _then) = __$WishlistShareDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'wishlist_id') int wishlistId,@JsonKey(name: 'share_token') String? shareToken,@JsonKey(name: 'expires_on') String? expiresOn
});




}
/// @nodoc
class __$WishlistShareDtoCopyWithImpl<$Res>
    implements _$WishlistShareDtoCopyWith<$Res> {
  __$WishlistShareDtoCopyWithImpl(this._self, this._then);

  final _WishlistShareDto _self;
  final $Res Function(_WishlistShareDto) _then;

/// Create a copy of WishlistShareDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wishlistId = null,Object? shareToken = freezed,Object? expiresOn = freezed,}) {
  return _then(_WishlistShareDto(
wishlistId: null == wishlistId ? _self.wishlistId : wishlistId // ignore: cast_nullable_to_non_nullable
as int,shareToken: freezed == shareToken ? _self.shareToken : shareToken // ignore: cast_nullable_to_non_nullable
as String?,expiresOn: freezed == expiresOn ? _self.expiresOn : expiresOn // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
