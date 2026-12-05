// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_upsert.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WishlistUpsert {

 String? get name;/// Null for a wishlist for the whole year.
 WishlistOccasion? get occasion;
/// Create a copy of WishlistUpsert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistUpsertCopyWith<WishlistUpsert> get copyWith => _$WishlistUpsertCopyWithImpl<WishlistUpsert>(this as WishlistUpsert, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WishlistUpsert;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistUpsert&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.occasion, _this.occasion) || other.occasion == _this.occasion));
}


@override
int get hashCode {
  final _this = this as WishlistUpsert;
  return Object.hash(runtimeType,_this.name,_this.occasion);
}

@override
String toString() {
  final _this = this as WishlistUpsert;
  return 'WishlistUpsert(name: ${_this.name}, occasion: ${_this.occasion})';
}


}

/// @nodoc
abstract mixin class $WishlistUpsertCopyWith<$Res>  {
  factory $WishlistUpsertCopyWith(WishlistUpsert value, $Res Function(WishlistUpsert) _then) = _$WishlistUpsertCopyWithImpl;
@useResult
$Res call({
 String? name, WishlistOccasion? occasion
});


$WishlistOccasionCopyWith<$Res>? get occasion;

}
/// @nodoc
class _$WishlistUpsertCopyWithImpl<$Res>
    implements $WishlistUpsertCopyWith<$Res> {
  _$WishlistUpsertCopyWithImpl(this._self, this._then);

  final WishlistUpsert _self;
  final $Res Function(WishlistUpsert) _then;

/// Create a copy of WishlistUpsert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? occasion = freezed,}) {
  return _then(WishlistUpsert(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as WishlistOccasion?,
  ));
}
/// Create a copy of WishlistUpsert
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


/// Adds pattern-matching-related methods to [WishlistUpsert].
extension WishlistUpsertPatterns on WishlistUpsert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistUpsert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistUpsert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistUpsert value)  $default,){
final _that = this;
switch (_that) {
case _WishlistUpsert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistUpsert value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistUpsert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? name,  WishlistOccasion? occasion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistUpsert() when $default != null:
return $default(_that.name,_that.occasion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? name,  WishlistOccasion? occasion)  $default,) {final _that = this;
switch (_that) {
case _WishlistUpsert():
return $default(_that.name,_that.occasion);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? name,  WishlistOccasion? occasion)?  $default,) {final _that = this;
switch (_that) {
case _WishlistUpsert() when $default != null:
return $default(_that.name,_that.occasion);case _:
  return null;

}
}

}

/// @nodoc


class _WishlistUpsert extends WishlistUpsert {
  const _WishlistUpsert({required this.name, required this.occasion}): super._();
  

@override final  String? name;
/// Null for a wishlist for the whole year.
@override final  WishlistOccasion? occasion;

/// Create a copy of WishlistUpsert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistUpsertCopyWith<_WishlistUpsert> get copyWith => __$WishlistUpsertCopyWithImpl<_WishlistUpsert>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistUpsert&&(identical(other.name, name) || other.name == name)&&(identical(other.occasion, occasion) || other.occasion == occasion));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,occasion);
}

@override
String toString() {
    return 'WishlistUpsert(name: $name, occasion: $occasion)';
}


}

/// @nodoc
abstract mixin class _$WishlistUpsertCopyWith<$Res> implements $WishlistUpsertCopyWith<$Res> {
  factory _$WishlistUpsertCopyWith(_WishlistUpsert value, $Res Function(_WishlistUpsert) _then) = __$WishlistUpsertCopyWithImpl;
@override @useResult
$Res call({
 String? name, WishlistOccasion? occasion
});


@override $WishlistOccasionCopyWith<$Res>? get occasion;

}
/// @nodoc
class __$WishlistUpsertCopyWithImpl<$Res>
    implements _$WishlistUpsertCopyWith<$Res> {
  __$WishlistUpsertCopyWithImpl(this._self, this._then);

  final _WishlistUpsert _self;
  final $Res Function(_WishlistUpsert) _then;

/// Create a copy of WishlistUpsert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? occasion = freezed,}) {
  return _then(_WishlistUpsert(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,occasion: freezed == occasion ? _self.occasion : occasion // ignore: cast_nullable_to_non_nullable
as WishlistOccasion?,
  ));
}

/// Create a copy of WishlistUpsert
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
