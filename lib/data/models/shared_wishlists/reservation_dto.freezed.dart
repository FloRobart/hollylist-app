// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservation_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReservationDto {

 SharedWishDto get wish;/// The only way to cancel the reservation: the API cannot give it again.
@JsonKey(name: 'reservation_key') String get reservationKey;
/// Create a copy of ReservationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReservationDtoCopyWith<ReservationDto> get copyWith => _$ReservationDtoCopyWithImpl<ReservationDto>(this as ReservationDto, _$identity);

  /// Serializes this ReservationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReservationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReservationDto&&(identical(other.wish, _this.wish) || other.wish == _this.wish)&&(identical(other.reservationKey, _this.reservationKey) || other.reservationKey == _this.reservationKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReservationDto;
  return Object.hash(runtimeType,_this.wish,_this.reservationKey);
}

@override
String toString() {
  final _this = this as ReservationDto;
  return 'ReservationDto(wish: ${_this.wish}, reservationKey: ${_this.reservationKey})';
}


}

/// @nodoc
abstract mixin class $ReservationDtoCopyWith<$Res>  {
  factory $ReservationDtoCopyWith(ReservationDto value, $Res Function(ReservationDto) _then) = _$ReservationDtoCopyWithImpl;
@useResult
$Res call({
 SharedWishDto wish,@JsonKey(name: 'reservation_key') String reservationKey
});


$SharedWishDtoCopyWith<$Res> get wish;

}
/// @nodoc
class _$ReservationDtoCopyWithImpl<$Res>
    implements $ReservationDtoCopyWith<$Res> {
  _$ReservationDtoCopyWithImpl(this._self, this._then);

  final ReservationDto _self;
  final $Res Function(ReservationDto) _then;

/// Create a copy of ReservationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wish = null,Object? reservationKey = null,}) {
  return _then(ReservationDto(
wish: null == wish ? _self.wish : wish // ignore: cast_nullable_to_non_nullable
as SharedWishDto,reservationKey: null == reservationKey ? _self.reservationKey : reservationKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of ReservationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SharedWishDtoCopyWith<$Res> get wish {
  
  return $SharedWishDtoCopyWith<$Res>(_self.wish, (value) {
    return _then(_self.copyWith(wish: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReservationDto].
extension ReservationDtoPatterns on ReservationDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReservationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReservationDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReservationDto value)  $default,){
final _that = this;
switch (_that) {
case _ReservationDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReservationDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReservationDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SharedWishDto wish, @JsonKey(name: 'reservation_key')  String reservationKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReservationDto() when $default != null:
return $default(_that.wish,_that.reservationKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SharedWishDto wish, @JsonKey(name: 'reservation_key')  String reservationKey)  $default,) {final _that = this;
switch (_that) {
case _ReservationDto():
return $default(_that.wish,_that.reservationKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SharedWishDto wish, @JsonKey(name: 'reservation_key')  String reservationKey)?  $default,) {final _that = this;
switch (_that) {
case _ReservationDto() when $default != null:
return $default(_that.wish,_that.reservationKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReservationDto implements ReservationDto {
  const _ReservationDto({required this.wish, @JsonKey(name: 'reservation_key') required this.reservationKey});
  factory _ReservationDto.fromJson(Map<String, dynamic> json) => _$ReservationDtoFromJson(json);

@override final  SharedWishDto wish;
/// The only way to cancel the reservation: the API cannot give it again.
@override@JsonKey(name: 'reservation_key') final  String reservationKey;

/// Create a copy of ReservationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReservationDtoCopyWith<_ReservationDto> get copyWith => __$ReservationDtoCopyWithImpl<_ReservationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReservationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReservationDto&&(identical(other.wish, wish) || other.wish == wish)&&(identical(other.reservationKey, reservationKey) || other.reservationKey == reservationKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,wish,reservationKey);
}

@override
String toString() {
    return 'ReservationDto(wish: $wish, reservationKey: $reservationKey)';
}


}

/// @nodoc
abstract mixin class _$ReservationDtoCopyWith<$Res> implements $ReservationDtoCopyWith<$Res> {
  factory _$ReservationDtoCopyWith(_ReservationDto value, $Res Function(_ReservationDto) _then) = __$ReservationDtoCopyWithImpl;
@override @useResult
$Res call({
 SharedWishDto wish,@JsonKey(name: 'reservation_key') String reservationKey
});


@override $SharedWishDtoCopyWith<$Res> get wish;

}
/// @nodoc
class __$ReservationDtoCopyWithImpl<$Res>
    implements _$ReservationDtoCopyWith<$Res> {
  __$ReservationDtoCopyWithImpl(this._self, this._then);

  final _ReservationDto _self;
  final $Res Function(_ReservationDto) _then;

/// Create a copy of ReservationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wish = null,Object? reservationKey = null,}) {
  return _then(_ReservationDto(
wish: null == wish ? _self.wish : wish // ignore: cast_nullable_to_non_nullable
as SharedWishDto,reservationKey: null == reservationKey ? _self.reservationKey : reservationKey // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of ReservationDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SharedWishDtoCopyWith<$Res> get wish {
  
  return $SharedWishDtoCopyWith<$Res>(_self.wish, (value) {
    return _then(_self.copyWith(wish: value));
  });
}
}

// dart format on
