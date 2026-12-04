// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wish_upsert.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WishUpsert {

 String get name; String? get description; double get price; String? get link;
/// Create a copy of WishUpsert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishUpsertCopyWith<WishUpsert> get copyWith => _$WishUpsertCopyWithImpl<WishUpsert>(this as WishUpsert, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WishUpsert;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishUpsert&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.link, _this.link) || other.link == _this.link));
}


@override
int get hashCode {
  final _this = this as WishUpsert;
  return Object.hash(runtimeType,_this.name,_this.description,_this.price,_this.link);
}

@override
String toString() {
  final _this = this as WishUpsert;
  return 'WishUpsert(name: ${_this.name}, description: ${_this.description}, price: ${_this.price}, link: ${_this.link})';
}


}

/// @nodoc
abstract mixin class $WishUpsertCopyWith<$Res>  {
  factory $WishUpsertCopyWith(WishUpsert value, $Res Function(WishUpsert) _then) = _$WishUpsertCopyWithImpl;
@useResult
$Res call({
 String name, String? description, double price, String? link
});




}
/// @nodoc
class _$WishUpsertCopyWithImpl<$Res>
    implements $WishUpsertCopyWith<$Res> {
  _$WishUpsertCopyWithImpl(this._self, this._then);

  final WishUpsert _self;
  final $Res Function(WishUpsert) _then;

/// Create a copy of WishUpsert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,Object? price = null,Object? link = freezed,}) {
  return _then(WishUpsert(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WishUpsert].
extension WishUpsertPatterns on WishUpsert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishUpsert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishUpsert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishUpsert value)  $default,){
final _that = this;
switch (_that) {
case _WishUpsert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishUpsert value)?  $default,){
final _that = this;
switch (_that) {
case _WishUpsert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? description,  double price,  String? link)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishUpsert() when $default != null:
return $default(_that.name,_that.description,_that.price,_that.link);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? description,  double price,  String? link)  $default,) {final _that = this;
switch (_that) {
case _WishUpsert():
return $default(_that.name,_that.description,_that.price,_that.link);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? description,  double price,  String? link)?  $default,) {final _that = this;
switch (_that) {
case _WishUpsert() when $default != null:
return $default(_that.name,_that.description,_that.price,_that.link);case _:
  return null;

}
}

}

/// @nodoc


class _WishUpsert implements WishUpsert {
  const _WishUpsert({required this.name, required this.description, required this.price, required this.link});
  

@override final  String name;
@override final  String? description;
@override final  double price;
@override final  String? link;

/// Create a copy of WishUpsert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishUpsertCopyWith<_WishUpsert> get copyWith => __$WishUpsertCopyWithImpl<_WishUpsert>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishUpsert&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.link, link) || other.link == link));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,description,price,link);
}

@override
String toString() {
    return 'WishUpsert(name: $name, description: $description, price: $price, link: $link)';
}


}

/// @nodoc
abstract mixin class _$WishUpsertCopyWith<$Res> implements $WishUpsertCopyWith<$Res> {
  factory _$WishUpsertCopyWith(_WishUpsert value, $Res Function(_WishUpsert) _then) = __$WishUpsertCopyWithImpl;
@override @useResult
$Res call({
 String name, String? description, double price, String? link
});




}
/// @nodoc
class __$WishUpsertCopyWithImpl<$Res>
    implements _$WishUpsertCopyWith<$Res> {
  __$WishUpsertCopyWithImpl(this._self, this._then);

  final _WishUpsert _self;
  final $Res Function(_WishUpsert) _then;

/// Create a copy of WishUpsert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? price = null,Object? link = freezed,}) {
  return _then(_WishUpsert(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
