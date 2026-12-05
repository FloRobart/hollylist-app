// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_wishlist.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SharedWishlist {

/// The pseudo of the owner, when it created the link.
 String get ownerName;/// The name the owner gave to the wishlist, if any.
 String? get wishlistName;/// Null for a wishlist for the whole year.
 WishlistOccasion? get occasion; List<SharedWish> get wishes;
/// Create a copy of SharedWishlist
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedWishlistCopyWith<SharedWishlist> get copyWith => _$SharedWishlistCopyWithImpl<SharedWishlist>(this as SharedWishlist, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SharedWishlist;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedWishlist&&(identical(other.ownerName, _this.ownerName) || other.ownerName == _this.ownerName)&&(identical(other.wishlistName, _this.wishlistName) || other.wishlistName == _this.wishlistName)&&(identical(other.occasion, _this.occasion) || other.occasion == _this.occasion)&&const DeepCollectionEquality().equals(other.wishes, _this.wishes));
}


@override
int get hashCode {
  final _this = this as SharedWishlist;
  return Object.hash(runtimeType,_this.ownerName,_this.wishlistName,_this.occasion,const DeepCollectionEquality().hash(_this.wishes));
}

@override
String toString() {
  final _this = this as SharedWishlist;
  return 'SharedWishlist(ownerName: ${_this.ownerName}, wishlistName: ${_this.wishlistName}, occasion: ${_this.occasion}, wishes: ${_this.wishes})';
}


}

/// @nodoc
abstract mixin class $SharedWishlistCopyWith<$Res>  {
  factory $SharedWishlistCopyWith(SharedWishlist value, $Res Function(SharedWishlist) _then) = _$SharedWishlistCopyWithImpl;
@useResult
$Res call({
 String ownerName, String? wishlistName, WishlistOccasion? occasion, List<SharedWish> wishes
});


$WishlistOccasionCopyWith<$Res>? get occasion;

}
/// @nodoc
class _$SharedWishlistCopyWithImpl<$Res>
    implements $SharedWishlistCopyWith<$Res> {
  _$SharedWishlistCopyWithImpl(this._self, this._then);

  final SharedWishlist _self;
  final $Res Function(SharedWishlist) _then;

/// Create a copy of SharedWishlist
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ownerName = null,Object? wishlistName = freezed,Object? occasion = freezed,Object? wishes = null,}) {
  return _then(SharedWishlist(
ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,wishlistName: freezed == wishlistName ? _self.wishlistName : wishlistName // ignore: cast_nullable_to_non_nullable
as String?,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as WishlistOccasion?,wishes: null == wishes ? _self.wishes : wishes // ignore: cast_nullable_to_non_nullable
as List<SharedWish>,
  ));
}
/// Create a copy of SharedWishlist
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


/// Adds pattern-matching-related methods to [SharedWishlist].
extension SharedWishlistPatterns on SharedWishlist {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedWishlist value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedWishlist() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedWishlist value)  $default,){
final _that = this;
switch (_that) {
case _SharedWishlist():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedWishlist value)?  $default,){
final _that = this;
switch (_that) {
case _SharedWishlist() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String ownerName,  String? wishlistName,  WishlistOccasion? occasion,  List<SharedWish> wishes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedWishlist() when $default != null:
return $default(_that.ownerName,_that.wishlistName,_that.occasion,_that.wishes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String ownerName,  String? wishlistName,  WishlistOccasion? occasion,  List<SharedWish> wishes)  $default,) {final _that = this;
switch (_that) {
case _SharedWishlist():
return $default(_that.ownerName,_that.wishlistName,_that.occasion,_that.wishes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String ownerName,  String? wishlistName,  WishlistOccasion? occasion,  List<SharedWish> wishes)?  $default,) {final _that = this;
switch (_that) {
case _SharedWishlist() when $default != null:
return $default(_that.ownerName,_that.wishlistName,_that.occasion,_that.wishes);case _:
  return null;

}
}

}

/// @nodoc


class _SharedWishlist extends SharedWishlist {
  const _SharedWishlist({required this.ownerName, required this.wishlistName, required this.occasion, required  List<SharedWish> wishes}): _wishes = wishes,super._();
  

/// The pseudo of the owner, when it created the link.
@override final  String ownerName;
/// The name the owner gave to the wishlist, if any.
@override final  String? wishlistName;
/// Null for a wishlist for the whole year.
@override final  WishlistOccasion? occasion;
 final  List<SharedWish> _wishes;
@override List<SharedWish> get wishes {
  if (_wishes is EqualUnmodifiableListView) return _wishes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_wishes);
}


/// Create a copy of SharedWishlist
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedWishlistCopyWith<_SharedWishlist> get copyWith => __$SharedWishlistCopyWithImpl<_SharedWishlist>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedWishlist&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.wishlistName, wishlistName) || other.wishlistName == wishlistName)&&(identical(other.occasion, occasion) || other.occasion == occasion)&&const DeepCollectionEquality().equals(other.wishes, _wishes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ownerName,wishlistName,occasion,const DeepCollectionEquality().hash(_wishes));
}

@override
String toString() {
    return 'SharedWishlist(ownerName: $ownerName, wishlistName: $wishlistName, occasion: $occasion, wishes: $wishes)';
}


}

/// @nodoc
abstract mixin class _$SharedWishlistCopyWith<$Res> implements $SharedWishlistCopyWith<$Res> {
  factory _$SharedWishlistCopyWith(_SharedWishlist value, $Res Function(_SharedWishlist) _then) = __$SharedWishlistCopyWithImpl;
@override @useResult
$Res call({
 String ownerName, String? wishlistName, WishlistOccasion? occasion, List<SharedWish> wishes
});


@override $WishlistOccasionCopyWith<$Res>? get occasion;

}
/// @nodoc
class __$SharedWishlistCopyWithImpl<$Res>
    implements _$SharedWishlistCopyWith<$Res> {
  __$SharedWishlistCopyWithImpl(this._self, this._then);

  final _SharedWishlist _self;
  final $Res Function(_SharedWishlist) _then;

/// Create a copy of SharedWishlist
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ownerName = null,Object? wishlistName = freezed,Object? occasion = freezed,Object? wishes = null,}) {
  return _then(_SharedWishlist(
ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,wishlistName: freezed == wishlistName ? _self.wishlistName : wishlistName // ignore: cast_nullable_to_non_nullable
as String?,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as WishlistOccasion?,wishes: null == wishes ? _self._wishes : wishes // ignore: cast_nullable_to_non_nullable
as List<SharedWish>,
  ));
}

/// Create a copy of SharedWishlist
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
