// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Wishlist {

 int get id; String? get name;/// Null for a wishlist for the whole year.
 WishlistOccasion? get occasion;/// The token of the secret link, null if the wishlist is not shared.
 String? get shareToken;/// The last day on which the link works, null if it never expires.
 DateTime? get shareExpiresOn;
/// Create a copy of Wishlist
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistCopyWith<Wishlist> get copyWith => _$WishlistCopyWithImpl<Wishlist>(this as Wishlist, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Wishlist;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Wishlist&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.occasion, _this.occasion) || other.occasion == _this.occasion)&&(identical(other.shareToken, _this.shareToken) || other.shareToken == _this.shareToken)&&(identical(other.shareExpiresOn, _this.shareExpiresOn) || other.shareExpiresOn == _this.shareExpiresOn));
}


@override
int get hashCode {
  final _this = this as Wishlist;
  return Object.hash(runtimeType,_this.id,_this.name,_this.occasion,_this.shareToken,_this.shareExpiresOn);
}

@override
String toString() {
  final _this = this as Wishlist;
  return 'Wishlist(id: ${_this.id}, name: ${_this.name}, occasion: ${_this.occasion}, shareToken: ${_this.shareToken}, shareExpiresOn: ${_this.shareExpiresOn})';
}


}

/// @nodoc
abstract mixin class $WishlistCopyWith<$Res>  {
  factory $WishlistCopyWith(Wishlist value, $Res Function(Wishlist) _then) = _$WishlistCopyWithImpl;
@useResult
$Res call({
 int id, String? name, WishlistOccasion? occasion, String? shareToken, DateTime? shareExpiresOn
});


$WishlistOccasionCopyWith<$Res>? get occasion;

}
/// @nodoc
class _$WishlistCopyWithImpl<$Res>
    implements $WishlistCopyWith<$Res> {
  _$WishlistCopyWithImpl(this._self, this._then);

  final Wishlist _self;
  final $Res Function(Wishlist) _then;

/// Create a copy of Wishlist
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? occasion = freezed,Object? shareToken = freezed,Object? shareExpiresOn = freezed,}) {
  return _then(Wishlist(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as WishlistOccasion?,shareToken: freezed == shareToken ? _self.shareToken : shareToken // ignore: cast_nullable_to_non_nullable
as String?,shareExpiresOn: freezed == shareExpiresOn ? _self.shareExpiresOn : shareExpiresOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Wishlist
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WishlistOccasionCopyWith<$Res>? get occasion {
    if (_self.occasion == null) {
    return null;
  }

  return $WishlistOccasionCopyWith<$Res>(_self.occasion!, (value) {
    return _then(_self.copyWith(occasion: value));
  });
}
}


/// Adds pattern-matching-related methods to [Wishlist].
extension WishlistPatterns on Wishlist {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Wishlist value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Wishlist() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Wishlist value)  $default,){
final _that = this;
switch (_that) {
case _Wishlist():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Wishlist value)?  $default,){
final _that = this;
switch (_that) {
case _Wishlist() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String? name,  WishlistOccasion? occasion,  String? shareToken,  DateTime? shareExpiresOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Wishlist() when $default != null:
return $default(_that.id,_that.name,_that.occasion,_that.shareToken,_that.shareExpiresOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String? name,  WishlistOccasion? occasion,  String? shareToken,  DateTime? shareExpiresOn)  $default,) {final _that = this;
switch (_that) {
case _Wishlist():
return $default(_that.id,_that.name,_that.occasion,_that.shareToken,_that.shareExpiresOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String? name,  WishlistOccasion? occasion,  String? shareToken,  DateTime? shareExpiresOn)?  $default,) {final _that = this;
switch (_that) {
case _Wishlist() when $default != null:
return $default(_that.id,_that.name,_that.occasion,_that.shareToken,_that.shareExpiresOn);case _:
  return null;

}
}

}

/// @nodoc


class _Wishlist extends Wishlist {
  const _Wishlist({required this.id, required this.name, required this.occasion, required this.shareToken, required this.shareExpiresOn}): super._();
  

@override final  int id;
@override final  String? name;
/// Null for a wishlist for the whole year.
@override final  WishlistOccasion? occasion;
/// The token of the secret link, null if the wishlist is not shared.
@override final  String? shareToken;
/// The last day on which the link works, null if it never expires.
@override final  DateTime? shareExpiresOn;

/// Create a copy of Wishlist
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistCopyWith<_Wishlist> get copyWith => __$WishlistCopyWithImpl<_Wishlist>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Wishlist&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.occasion, occasion) || other.occasion == occasion)&&(identical(other.shareToken, shareToken) || other.shareToken == shareToken)&&(identical(other.shareExpiresOn, shareExpiresOn) || other.shareExpiresOn == shareExpiresOn));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,occasion,shareToken,shareExpiresOn);
}

@override
String toString() {
    return 'Wishlist(id: $id, name: $name, occasion: $occasion, shareToken: $shareToken, shareExpiresOn: $shareExpiresOn)';
}


}

/// @nodoc
abstract mixin class _$WishlistCopyWith<$Res> implements $WishlistCopyWith<$Res> {
  factory _$WishlistCopyWith(_Wishlist value, $Res Function(_Wishlist) _then) = __$WishlistCopyWithImpl;
@override @useResult
$Res call({
 int id, String? name, WishlistOccasion? occasion, String? shareToken, DateTime? shareExpiresOn
});


@override $WishlistOccasionCopyWith<$Res>? get occasion;

}
/// @nodoc
class __$WishlistCopyWithImpl<$Res>
    implements _$WishlistCopyWith<$Res> {
  __$WishlistCopyWithImpl(this._self, this._then);

  final _Wishlist _self;
  final $Res Function(_Wishlist) _then;

/// Create a copy of Wishlist
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? occasion = freezed,Object? shareToken = freezed,Object? shareExpiresOn = freezed,}) {
  return _then(_Wishlist(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as WishlistOccasion?,shareToken: freezed == shareToken ? _self.shareToken : shareToken // ignore: cast_nullable_to_non_nullable
as String?,shareExpiresOn: freezed == shareExpiresOn ? _self.shareExpiresOn : shareExpiresOn // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Wishlist
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WishlistOccasionCopyWith<$Res>? get occasion {
    if (_self.occasion == null) {
    return null;
  }

  return $WishlistOccasionCopyWith<$Res>(_self.occasion!, (value) {
    return _then(_self.copyWith(occasion: value));
  });
}
}

// dart format on
