// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_wish_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SharedWishDto {

 int get id;@JsonKey(name: 'wish_name') String get name;@JsonKey(name: 'wish_description') String? get description; double get price; String? get link;@JsonKey(name: 'is_reserved') bool get isReserved;@JsonKey(name: 'reserved_by') String? get reservedBy;
/// Create a copy of SharedWishDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedWishDtoCopyWith<SharedWishDto> get copyWith => _$SharedWishDtoCopyWithImpl<SharedWishDto>(this as SharedWishDto, _$identity);

  /// Serializes this SharedWishDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SharedWishDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedWishDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.link, _this.link) || other.link == _this.link)&&(identical(other.isReserved, _this.isReserved) || other.isReserved == _this.isReserved)&&(identical(other.reservedBy, _this.reservedBy) || other.reservedBy == _this.reservedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SharedWishDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.price,_this.link,_this.isReserved,_this.reservedBy);
}

@override
String toString() {
  final _this = this as SharedWishDto;
  return 'SharedWishDto(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, price: ${_this.price}, link: ${_this.link}, isReserved: ${_this.isReserved}, reservedBy: ${_this.reservedBy})';
}


}

/// @nodoc
abstract mixin class $SharedWishDtoCopyWith<$Res>  {
  factory $SharedWishDtoCopyWith(SharedWishDto value, $Res Function(SharedWishDto) _then) = _$SharedWishDtoCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'wish_name') String name,@JsonKey(name: 'wish_description') String? description, double price, String? link,@JsonKey(name: 'is_reserved') bool isReserved,@JsonKey(name: 'reserved_by') String? reservedBy
});




}
/// @nodoc
class _$SharedWishDtoCopyWithImpl<$Res>
    implements $SharedWishDtoCopyWith<$Res> {
  _$SharedWishDtoCopyWithImpl(this._self, this._then);

  final SharedWishDto _self;
  final $Res Function(SharedWishDto) _then;

/// Create a copy of SharedWishDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? price = null,Object? link = freezed,Object? isReserved = null,Object? reservedBy = freezed,}) {
  return _then(SharedWishDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,isReserved: null == isReserved ? _self.isReserved : isReserved // ignore: cast_nullable_to_non_nullable
as bool,reservedBy: freezed == reservedBy ? _self.reservedBy : reservedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedWishDto].
extension SharedWishDtoPatterns on SharedWishDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedWishDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedWishDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedWishDto value)  $default,){
final _that = this;
switch (_that) {
case _SharedWishDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedWishDto value)?  $default,){
final _that = this;
switch (_that) {
case _SharedWishDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'wish_name')  String name, @JsonKey(name: 'wish_description')  String? description,  double price,  String? link, @JsonKey(name: 'is_reserved')  bool isReserved, @JsonKey(name: 'reserved_by')  String? reservedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedWishDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.price,_that.link,_that.isReserved,_that.reservedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'wish_name')  String name, @JsonKey(name: 'wish_description')  String? description,  double price,  String? link, @JsonKey(name: 'is_reserved')  bool isReserved, @JsonKey(name: 'reserved_by')  String? reservedBy)  $default,) {final _that = this;
switch (_that) {
case _SharedWishDto():
return $default(_that.id,_that.name,_that.description,_that.price,_that.link,_that.isReserved,_that.reservedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'wish_name')  String name, @JsonKey(name: 'wish_description')  String? description,  double price,  String? link, @JsonKey(name: 'is_reserved')  bool isReserved, @JsonKey(name: 'reserved_by')  String? reservedBy)?  $default,) {final _that = this;
switch (_that) {
case _SharedWishDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.price,_that.link,_that.isReserved,_that.reservedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedWishDto implements SharedWishDto {
  const _SharedWishDto({required this.id, @JsonKey(name: 'wish_name') required this.name, @JsonKey(name: 'wish_description') required this.description, required this.price, required this.link, @JsonKey(name: 'is_reserved') required this.isReserved, @JsonKey(name: 'reserved_by') required this.reservedBy});
  factory _SharedWishDto.fromJson(Map<String, dynamic> json) => _$SharedWishDtoFromJson(json);

@override final  int id;
@override@JsonKey(name: 'wish_name') final  String name;
@override@JsonKey(name: 'wish_description') final  String? description;
@override final  double price;
@override final  String? link;
@override@JsonKey(name: 'is_reserved') final  bool isReserved;
@override@JsonKey(name: 'reserved_by') final  String? reservedBy;

/// Create a copy of SharedWishDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedWishDtoCopyWith<_SharedWishDto> get copyWith => __$SharedWishDtoCopyWithImpl<_SharedWishDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedWishDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedWishDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.link, link) || other.link == link)&&(identical(other.isReserved, isReserved) || other.isReserved == isReserved)&&(identical(other.reservedBy, reservedBy) || other.reservedBy == reservedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,price,link,isReserved,reservedBy);
}

@override
String toString() {
    return 'SharedWishDto(id: $id, name: $name, description: $description, price: $price, link: $link, isReserved: $isReserved, reservedBy: $reservedBy)';
}


}

/// @nodoc
abstract mixin class _$SharedWishDtoCopyWith<$Res> implements $SharedWishDtoCopyWith<$Res> {
  factory _$SharedWishDtoCopyWith(_SharedWishDto value, $Res Function(_SharedWishDto) _then) = __$SharedWishDtoCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'wish_name') String name,@JsonKey(name: 'wish_description') String? description, double price, String? link,@JsonKey(name: 'is_reserved') bool isReserved,@JsonKey(name: 'reserved_by') String? reservedBy
});




}
/// @nodoc
class __$SharedWishDtoCopyWithImpl<$Res>
    implements _$SharedWishDtoCopyWith<$Res> {
  __$SharedWishDtoCopyWithImpl(this._self, this._then);

  final _SharedWishDto _self;
  final $Res Function(_SharedWishDto) _then;

/// Create a copy of SharedWishDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? price = null,Object? link = freezed,Object? isReserved = null,Object? reservedBy = freezed,}) {
  return _then(_SharedWishDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,isReserved: null == isReserved ? _self.isReserved : isReserved // ignore: cast_nullable_to_non_nullable
as bool,reservedBy: freezed == reservedBy ? _self.reservedBy : reservedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
