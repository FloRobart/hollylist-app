// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_occasion.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WishlistOccasion {

 EventType get type; int get year;/// Computed by the API for Christmas, Easter..., chosen by the user for the others.
/// Null while nobody knows it.
 DateTime? get date;
/// Create a copy of WishlistOccasion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistOccasionCopyWith<WishlistOccasion> get copyWith => _$WishlistOccasionCopyWithImpl<WishlistOccasion>(this as WishlistOccasion, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WishlistOccasion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistOccasion&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.date, _this.date) || other.date == _this.date));
}


@override
int get hashCode {
  final _this = this as WishlistOccasion;
  return Object.hash(runtimeType,_this.type,_this.year,_this.date);
}

@override
String toString() {
  final _this = this as WishlistOccasion;
  return 'WishlistOccasion(type: ${_this.type}, year: ${_this.year}, date: ${_this.date})';
}


}

/// @nodoc
abstract mixin class $WishlistOccasionCopyWith<$Res>  {
  factory $WishlistOccasionCopyWith(WishlistOccasion value, $Res Function(WishlistOccasion) _then) = _$WishlistOccasionCopyWithImpl;
@useResult
$Res call({
 EventType type, int year, DateTime? date
});




}
/// @nodoc
class _$WishlistOccasionCopyWithImpl<$Res>
    implements $WishlistOccasionCopyWith<$Res> {
  _$WishlistOccasionCopyWithImpl(this._self, this._then);

  final WishlistOccasion _self;
  final $Res Function(WishlistOccasion) _then;

/// Create a copy of WishlistOccasion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? year = null,Object? date = freezed,}) {
  return _then(WishlistOccasion(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EventType,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [WishlistOccasion].
extension WishlistOccasionPatterns on WishlistOccasion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistOccasion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistOccasion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistOccasion value)  $default,){
final _that = this;
switch (_that) {
case _WishlistOccasion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistOccasion value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistOccasion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EventType type,  int year,  DateTime? date)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistOccasion() when $default != null:
return $default(_that.type,_that.year,_that.date);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EventType type,  int year,  DateTime? date)  $default,) {final _that = this;
switch (_that) {
case _WishlistOccasion():
return $default(_that.type,_that.year,_that.date);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EventType type,  int year,  DateTime? date)?  $default,) {final _that = this;
switch (_that) {
case _WishlistOccasion() when $default != null:
return $default(_that.type,_that.year,_that.date);case _:
  return null;

}
}

}

/// @nodoc


class _WishlistOccasion extends WishlistOccasion {
  const _WishlistOccasion({required this.type, required this.year, required this.date}): super._();
  

@override final  EventType type;
@override final  int year;
/// Computed by the API for Christmas, Easter..., chosen by the user for the others.
/// Null while nobody knows it.
@override final  DateTime? date;

/// Create a copy of WishlistOccasion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistOccasionCopyWith<_WishlistOccasion> get copyWith => __$WishlistOccasionCopyWithImpl<_WishlistOccasion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistOccasion&&(identical(other.type, type) || other.type == type)&&(identical(other.year, year) || other.year == year)&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,year,date);
}

@override
String toString() {
    return 'WishlistOccasion(type: $type, year: $year, date: $date)';
}


}

/// @nodoc
abstract mixin class _$WishlistOccasionCopyWith<$Res> implements $WishlistOccasionCopyWith<$Res> {
  factory _$WishlistOccasionCopyWith(_WishlistOccasion value, $Res Function(_WishlistOccasion) _then) = __$WishlistOccasionCopyWithImpl;
@override @useResult
$Res call({
 EventType type, int year, DateTime? date
});




}
/// @nodoc
class __$WishlistOccasionCopyWithImpl<$Res>
    implements _$WishlistOccasionCopyWith<$Res> {
  __$WishlistOccasionCopyWithImpl(this._self, this._then);

  final _WishlistOccasion _self;
  final $Res Function(_WishlistOccasion) _then;

/// Create a copy of WishlistOccasion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? year = null,Object? date = freezed,}) {
  return _then(_WishlistOccasion(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EventType,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
