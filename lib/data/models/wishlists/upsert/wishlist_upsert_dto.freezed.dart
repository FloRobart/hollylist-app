// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_upsert_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WishlistUpsertDto {

@JsonKey(name: 'wishlist_name') String? get name;@JsonKey(name: 'occasion_type') String? get occasionType;@JsonKey(name: 'occasion_year') int? get occasionYear;@JsonKey(name: 'occasion_date') String? get occasionDate;
/// Create a copy of WishlistUpsertDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistUpsertDtoCopyWith<WishlistUpsertDto> get copyWith => _$WishlistUpsertDtoCopyWithImpl<WishlistUpsertDto>(this as WishlistUpsertDto, _$identity);

  /// Serializes this WishlistUpsertDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WishlistUpsertDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistUpsertDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.occasionType, _this.occasionType) || other.occasionType == _this.occasionType)&&(identical(other.occasionYear, _this.occasionYear) || other.occasionYear == _this.occasionYear)&&(identical(other.occasionDate, _this.occasionDate) || other.occasionDate == _this.occasionDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WishlistUpsertDto;
  return Object.hash(runtimeType,_this.name,_this.occasionType,_this.occasionYear,_this.occasionDate);
}

@override
String toString() {
  final _this = this as WishlistUpsertDto;
  return 'WishlistUpsertDto(name: ${_this.name}, occasionType: ${_this.occasionType}, occasionYear: ${_this.occasionYear}, occasionDate: ${_this.occasionDate})';
}


}

/// @nodoc
abstract mixin class $WishlistUpsertDtoCopyWith<$Res>  {
  factory $WishlistUpsertDtoCopyWith(WishlistUpsertDto value, $Res Function(WishlistUpsertDto) _then) = _$WishlistUpsertDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'wishlist_name') String? name,@JsonKey(name: 'occasion_type') String? occasionType,@JsonKey(name: 'occasion_year') int? occasionYear,@JsonKey(name: 'occasion_date') String? occasionDate
});




}
/// @nodoc
class _$WishlistUpsertDtoCopyWithImpl<$Res>
    implements $WishlistUpsertDtoCopyWith<$Res> {
  _$WishlistUpsertDtoCopyWithImpl(this._self, this._then);

  final WishlistUpsertDto _self;
  final $Res Function(WishlistUpsertDto) _then;

/// Create a copy of WishlistUpsertDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? occasionType = freezed,Object? occasionYear = freezed,Object? occasionDate = freezed,}) {
  return _then(WishlistUpsertDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,occasionType: freezed == occasionType ? _self.occasionType : occasionType // ignore: cast_nullable_to_non_nullable
as String?,occasionYear: freezed == occasionYear ? _self.occasionYear : occasionYear // ignore: cast_nullable_to_non_nullable
as int?,occasionDate: freezed == occasionDate ? _self.occasionDate : occasionDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [WishlistUpsertDto].
extension WishlistUpsertDtoPatterns on WishlistUpsertDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistUpsertDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistUpsertDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistUpsertDto value)  $default,){
final _that = this;
switch (_that) {
case _WishlistUpsertDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistUpsertDto value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistUpsertDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'wishlist_name')  String? name, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'occasion_year')  int? occasionYear, @JsonKey(name: 'occasion_date')  String? occasionDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistUpsertDto() when $default != null:
return $default(_that.name,_that.occasionType,_that.occasionYear,_that.occasionDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'wishlist_name')  String? name, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'occasion_year')  int? occasionYear, @JsonKey(name: 'occasion_date')  String? occasionDate)  $default,) {final _that = this;
switch (_that) {
case _WishlistUpsertDto():
return $default(_that.name,_that.occasionType,_that.occasionYear,_that.occasionDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'wishlist_name')  String? name, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'occasion_year')  int? occasionYear, @JsonKey(name: 'occasion_date')  String? occasionDate)?  $default,) {final _that = this;
switch (_that) {
case _WishlistUpsertDto() when $default != null:
return $default(_that.name,_that.occasionType,_that.occasionYear,_that.occasionDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WishlistUpsertDto implements WishlistUpsertDto {
  const _WishlistUpsertDto({@JsonKey(name: 'wishlist_name') required this.name, @JsonKey(name: 'occasion_type') required this.occasionType, @JsonKey(name: 'occasion_year') required this.occasionYear, @JsonKey(name: 'occasion_date') required this.occasionDate});
  factory _WishlistUpsertDto.fromJson(Map<String, dynamic> json) => _$WishlistUpsertDtoFromJson(json);

@override@JsonKey(name: 'wishlist_name') final  String? name;
@override@JsonKey(name: 'occasion_type') final  String? occasionType;
@override@JsonKey(name: 'occasion_year') final  int? occasionYear;
@override@JsonKey(name: 'occasion_date') final  String? occasionDate;

/// Create a copy of WishlistUpsertDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistUpsertDtoCopyWith<_WishlistUpsertDto> get copyWith => __$WishlistUpsertDtoCopyWithImpl<_WishlistUpsertDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WishlistUpsertDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistUpsertDto&&(identical(other.name, name) || other.name == name)&&(identical(other.occasionType, occasionType) || other.occasionType == occasionType)&&(identical(other.occasionYear, occasionYear) || other.occasionYear == occasionYear)&&(identical(other.occasionDate, occasionDate) || other.occasionDate == occasionDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,occasionType,occasionYear,occasionDate);
}

@override
String toString() {
    return 'WishlistUpsertDto(name: $name, occasionType: $occasionType, occasionYear: $occasionYear, occasionDate: $occasionDate)';
}


}

/// @nodoc
abstract mixin class _$WishlistUpsertDtoCopyWith<$Res> implements $WishlistUpsertDtoCopyWith<$Res> {
  factory _$WishlistUpsertDtoCopyWith(_WishlistUpsertDto value, $Res Function(_WishlistUpsertDto) _then) = __$WishlistUpsertDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'wishlist_name') String? name,@JsonKey(name: 'occasion_type') String? occasionType,@JsonKey(name: 'occasion_year') int? occasionYear,@JsonKey(name: 'occasion_date') String? occasionDate
});




}
/// @nodoc
class __$WishlistUpsertDtoCopyWithImpl<$Res>
    implements _$WishlistUpsertDtoCopyWith<$Res> {
  __$WishlistUpsertDtoCopyWithImpl(this._self, this._then);

  final _WishlistUpsertDto _self;
  final $Res Function(_WishlistUpsertDto) _then;

/// Create a copy of WishlistUpsertDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? occasionType = freezed,Object? occasionYear = freezed,Object? occasionDate = freezed,}) {
  return _then(_WishlistUpsertDto(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,occasionType: freezed == occasionType ? _self.occasionType : occasionType // ignore: cast_nullable_to_non_nullable
as String?,occasionYear: freezed == occasionYear ? _self.occasionYear : occasionYear // ignore: cast_nullable_to_non_nullable
as int?,occasionDate: freezed == occasionDate ? _self.occasionDate : occasionDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
