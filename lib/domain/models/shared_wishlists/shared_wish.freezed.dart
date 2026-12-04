// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_wish.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SharedWish {

 int get id; String get name; String? get description; double get price; String? get link;/// Whether a relative has reserved the wish, to give it.
 bool get isReserved;/// The name the relative gave when it reserved the wish, if any.
 String? get reservedBy;/// Whether the reservation was made from this device: only this one can cancel it.
 bool get isReservedByMe;
/// Create a copy of SharedWish
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedWishCopyWith<SharedWish> get copyWith => _$SharedWishCopyWithImpl<SharedWish>(this as SharedWish, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SharedWish;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedWish&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.link, _this.link) || other.link == _this.link)&&(identical(other.isReserved, _this.isReserved) || other.isReserved == _this.isReserved)&&(identical(other.reservedBy, _this.reservedBy) || other.reservedBy == _this.reservedBy)&&(identical(other.isReservedByMe, _this.isReservedByMe) || other.isReservedByMe == _this.isReservedByMe));
}


@override
int get hashCode {
  final _this = this as SharedWish;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.price,_this.link,_this.isReserved,_this.reservedBy,_this.isReservedByMe);
}

@override
String toString() {
  final _this = this as SharedWish;
  return 'SharedWish(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, price: ${_this.price}, link: ${_this.link}, isReserved: ${_this.isReserved}, reservedBy: ${_this.reservedBy}, isReservedByMe: ${_this.isReservedByMe})';
}


}

/// @nodoc
abstract mixin class $SharedWishCopyWith<$Res>  {
  factory $SharedWishCopyWith(SharedWish value, $Res Function(SharedWish) _then) = _$SharedWishCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? description, double price, String? link, bool isReserved, String? reservedBy, bool isReservedByMe
});




}
/// @nodoc
class _$SharedWishCopyWithImpl<$Res>
    implements $SharedWishCopyWith<$Res> {
  _$SharedWishCopyWithImpl(this._self, this._then);

  final SharedWish _self;
  final $Res Function(SharedWish) _then;

/// Create a copy of SharedWish
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? price = null,Object? link = freezed,Object? isReserved = null,Object? reservedBy = freezed,Object? isReservedByMe = null,}) {
  return _then(SharedWish(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,isReserved: null == isReserved ? _self.isReserved : isReserved // ignore: cast_nullable_to_non_nullable
as bool,reservedBy: freezed == reservedBy ? _self.reservedBy : reservedBy // ignore: cast_nullable_to_non_nullable
as String?,isReservedByMe: null == isReservedByMe ? _self.isReservedByMe : isReservedByMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedWish].
extension SharedWishPatterns on SharedWish {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedWish value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedWish() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedWish value)  $default,){
final _that = this;
switch (_that) {
case _SharedWish():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedWish value)?  $default,){
final _that = this;
switch (_that) {
case _SharedWish() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? description,  double price,  String? link,  bool isReserved,  String? reservedBy,  bool isReservedByMe)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedWish() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.price,_that.link,_that.isReserved,_that.reservedBy,_that.isReservedByMe);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? description,  double price,  String? link,  bool isReserved,  String? reservedBy,  bool isReservedByMe)  $default,) {final _that = this;
switch (_that) {
case _SharedWish():
return $default(_that.id,_that.name,_that.description,_that.price,_that.link,_that.isReserved,_that.reservedBy,_that.isReservedByMe);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? description,  double price,  String? link,  bool isReserved,  String? reservedBy,  bool isReservedByMe)?  $default,) {final _that = this;
switch (_that) {
case _SharedWish() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.price,_that.link,_that.isReserved,_that.reservedBy,_that.isReservedByMe);case _:
  return null;

}
}

}

/// @nodoc


class _SharedWish implements SharedWish {
  const _SharedWish({required this.id, required this.name, required this.description, required this.price, required this.link, required this.isReserved, required this.reservedBy, required this.isReservedByMe});
  

@override final  int id;
@override final  String name;
@override final  String? description;
@override final  double price;
@override final  String? link;
/// Whether a relative has reserved the wish, to give it.
@override final  bool isReserved;
/// The name the relative gave when it reserved the wish, if any.
@override final  String? reservedBy;
/// Whether the reservation was made from this device: only this one can cancel it.
@override final  bool isReservedByMe;

/// Create a copy of SharedWish
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedWishCopyWith<_SharedWish> get copyWith => __$SharedWishCopyWithImpl<_SharedWish>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedWish&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.link, link) || other.link == link)&&(identical(other.isReserved, isReserved) || other.isReserved == isReserved)&&(identical(other.reservedBy, reservedBy) || other.reservedBy == reservedBy)&&(identical(other.isReservedByMe, isReservedByMe) || other.isReservedByMe == isReservedByMe));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,price,link,isReserved,reservedBy,isReservedByMe);
}

@override
String toString() {
    return 'SharedWish(id: $id, name: $name, description: $description, price: $price, link: $link, isReserved: $isReserved, reservedBy: $reservedBy, isReservedByMe: $isReservedByMe)';
}


}

/// @nodoc
abstract mixin class _$SharedWishCopyWith<$Res> implements $SharedWishCopyWith<$Res> {
  factory _$SharedWishCopyWith(_SharedWish value, $Res Function(_SharedWish) _then) = __$SharedWishCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? description, double price, String? link, bool isReserved, String? reservedBy, bool isReservedByMe
});




}
/// @nodoc
class __$SharedWishCopyWithImpl<$Res>
    implements _$SharedWishCopyWith<$Res> {
  __$SharedWishCopyWithImpl(this._self, this._then);

  final _SharedWish _self;
  final $Res Function(_SharedWish) _then;

/// Create a copy of SharedWish
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? price = null,Object? link = freezed,Object? isReserved = null,Object? reservedBy = freezed,Object? isReservedByMe = null,}) {
  return _then(_SharedWish(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,isReserved: null == isReserved ? _self.isReserved : isReserved // ignore: cast_nullable_to_non_nullable
as bool,reservedBy: freezed == reservedBy ? _self.reservedBy : reservedBy // ignore: cast_nullable_to_non_nullable
as String?,isReservedByMe: null == isReservedByMe ? _self.isReservedByMe : isReservedByMe // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
