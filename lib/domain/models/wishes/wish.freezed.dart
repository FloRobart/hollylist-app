// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wish.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Wish {

 int get id; String get name; String? get description; double get price; String? get link; int get wishlistId; DateTime get createdAt; DateTime get updatedAt;
/// Create a copy of Wish
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishCopyWith<Wish> get copyWith => _$WishCopyWithImpl<Wish>(this as Wish, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Wish;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Wish&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.link, _this.link) || other.link == _this.link)&&(identical(other.wishlistId, _this.wishlistId) || other.wishlistId == _this.wishlistId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as Wish;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.price,_this.link,_this.wishlistId,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as Wish;
  return 'Wish(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, price: ${_this.price}, link: ${_this.link}, wishlistId: ${_this.wishlistId}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $WishCopyWith<$Res>  {
  factory $WishCopyWith(Wish value, $Res Function(Wish) _then) = _$WishCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? description, double price, String? link, int wishlistId, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$WishCopyWithImpl<$Res>
    implements $WishCopyWith<$Res> {
  _$WishCopyWithImpl(this._self, this._then);

  final Wish _self;
  final $Res Function(Wish) _then;

/// Create a copy of Wish
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? price = null,Object? link = freezed,Object? wishlistId = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(Wish(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,wishlistId: null == wishlistId ? _self.wishlistId : wishlistId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Wish].
extension WishPatterns on Wish {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Wish value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Wish() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Wish value)  $default,){
final _that = this;
switch (_that) {
case _Wish():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Wish value)?  $default,){
final _that = this;
switch (_that) {
case _Wish() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? description,  double price,  String? link,  int wishlistId,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Wish() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.price,_that.link,_that.wishlistId,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? description,  double price,  String? link,  int wishlistId,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Wish():
return $default(_that.id,_that.name,_that.description,_that.price,_that.link,_that.wishlistId,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? description,  double price,  String? link,  int wishlistId,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Wish() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.price,_that.link,_that.wishlistId,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Wish implements Wish {
  const _Wish({required this.id, required this.name, required this.description, required this.price, required this.link, required this.wishlistId, required this.createdAt, required this.updatedAt});
  

@override final  int id;
@override final  String name;
@override final  String? description;
@override final  double price;
@override final  String? link;
@override final  int wishlistId;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;

/// Create a copy of Wish
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishCopyWith<_Wish> get copyWith => __$WishCopyWithImpl<_Wish>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Wish&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.link, link) || other.link == link)&&(identical(other.wishlistId, wishlistId) || other.wishlistId == wishlistId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,price,link,wishlistId,createdAt,updatedAt);
}

@override
String toString() {
    return 'Wish(id: $id, name: $name, description: $description, price: $price, link: $link, wishlistId: $wishlistId, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$WishCopyWith<$Res> implements $WishCopyWith<$Res> {
  factory _$WishCopyWith(_Wish value, $Res Function(_Wish) _then) = __$WishCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? description, double price, String? link, int wishlistId, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$WishCopyWithImpl<$Res>
    implements _$WishCopyWith<$Res> {
  __$WishCopyWithImpl(this._self, this._then);

  final _Wish _self;
  final $Res Function(_Wish) _then;

/// Create a copy of Wish
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? price = null,Object? link = freezed,Object? wishlistId = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_Wish(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,wishlistId: null == wishlistId ? _self.wishlistId : wishlistId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
