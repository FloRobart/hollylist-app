// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wish_upsert_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WishUpsertDto {

@JsonKey(name: 'wish_name') String get name;@JsonKey(name: 'wish_description') String? get description; double get price; String? get link;
/// Create a copy of WishUpsertDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishUpsertDtoCopyWith<WishUpsertDto> get copyWith => _$WishUpsertDtoCopyWithImpl<WishUpsertDto>(this as WishUpsertDto, _$identity);

  /// Serializes this WishUpsertDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WishUpsertDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishUpsertDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.link, _this.link) || other.link == _this.link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WishUpsertDto;
  return Object.hash(runtimeType,_this.name,_this.description,_this.price,_this.link);
}

@override
String toString() {
  final _this = this as WishUpsertDto;
  return 'WishUpsertDto(name: ${_this.name}, description: ${_this.description}, price: ${_this.price}, link: ${_this.link})';
}


}

/// @nodoc
abstract mixin class $WishUpsertDtoCopyWith<$Res>  {
  factory $WishUpsertDtoCopyWith(WishUpsertDto value, $Res Function(WishUpsertDto) _then) = _$WishUpsertDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'wish_name') String name,@JsonKey(name: 'wish_description') String? description, double price, String? link
});




}
/// @nodoc
class _$WishUpsertDtoCopyWithImpl<$Res>
    implements $WishUpsertDtoCopyWith<$Res> {
  _$WishUpsertDtoCopyWithImpl(this._self, this._then);

  final WishUpsertDto _self;
  final $Res Function(WishUpsertDto) _then;

/// Create a copy of WishUpsertDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = freezed,Object? price = null,Object? link = freezed,}) {
  return _then(WishUpsertDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WishUpsertDto].
extension WishUpsertDtoPatterns on WishUpsertDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishUpsertDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishUpsertDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishUpsertDto value)  $default,){
final _that = this;
switch (_that) {
case _WishUpsertDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishUpsertDto value)?  $default,){
final _that = this;
switch (_that) {
case _WishUpsertDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'wish_name')  String name, @JsonKey(name: 'wish_description')  String? description,  double price,  String? link)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishUpsertDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'wish_name')  String name, @JsonKey(name: 'wish_description')  String? description,  double price,  String? link)  $default,) {final _that = this;
switch (_that) {
case _WishUpsertDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'wish_name')  String name, @JsonKey(name: 'wish_description')  String? description,  double price,  String? link)?  $default,) {final _that = this;
switch (_that) {
case _WishUpsertDto() when $default != null:
return $default(_that.name,_that.description,_that.price,_that.link);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WishUpsertDto implements WishUpsertDto {
  const _WishUpsertDto({@JsonKey(name: 'wish_name') required this.name, @JsonKey(name: 'wish_description') required this.description, required this.price, required this.link});
  factory _WishUpsertDto.fromJson(Map<String, dynamic> json) => _$WishUpsertDtoFromJson(json);

@override@JsonKey(name: 'wish_name') final  String name;
@override@JsonKey(name: 'wish_description') final  String? description;
@override final  double price;
@override final  String? link;

/// Create a copy of WishUpsertDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishUpsertDtoCopyWith<_WishUpsertDto> get copyWith => __$WishUpsertDtoCopyWithImpl<_WishUpsertDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WishUpsertDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishUpsertDto&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.price, price) || other.price == price)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,price,link);
}

@override
String toString() {
    return 'WishUpsertDto(name: $name, description: $description, price: $price, link: $link)';
}


}

/// @nodoc
abstract mixin class _$WishUpsertDtoCopyWith<$Res> implements $WishUpsertDtoCopyWith<$Res> {
  factory _$WishUpsertDtoCopyWith(_WishUpsertDto value, $Res Function(_WishUpsertDto) _then) = __$WishUpsertDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'wish_name') String name,@JsonKey(name: 'wish_description') String? description, double price, String? link
});




}
/// @nodoc
class __$WishUpsertDtoCopyWithImpl<$Res>
    implements _$WishUpsertDtoCopyWith<$Res> {
  __$WishUpsertDtoCopyWithImpl(this._self, this._then);

  final _WishUpsertDto _self;
  final $Res Function(_WishUpsertDto) _then;

/// Create a copy of WishUpsertDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = freezed,Object? price = null,Object? link = freezed,}) {
  return _then(_WishUpsertDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
