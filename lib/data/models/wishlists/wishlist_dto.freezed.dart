// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wishlist_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WishlistDto {

 int get id;@JsonKey(name: 'wishlist_name') String? get name;@JsonKey(name: 'occasion_type') String? get occasionType;@JsonKey(name: 'occasion_year') int? get occasionYear;@JsonKey(name: 'occasion_date') String? get occasionDate;@JsonKey(name: 'share_token') String? get shareToken;@JsonKey(name: 'share_expires_on') String? get shareExpiresOn;@JsonKey(name: 'user_id') int get userId;@JsonKey(name: 'created_at') String get createdAt;@JsonKey(name: 'updated_at') String get updatedAt;
/// Create a copy of WishlistDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WishlistDtoCopyWith<WishlistDto> get copyWith => _$WishlistDtoCopyWithImpl<WishlistDto>(this as WishlistDto, _$identity);

  /// Serializes this WishlistDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WishlistDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WishlistDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.occasionType, _this.occasionType) || other.occasionType == _this.occasionType)&&(identical(other.occasionYear, _this.occasionYear) || other.occasionYear == _this.occasionYear)&&(identical(other.occasionDate, _this.occasionDate) || other.occasionDate == _this.occasionDate)&&(identical(other.shareToken, _this.shareToken) || other.shareToken == _this.shareToken)&&(identical(other.shareExpiresOn, _this.shareExpiresOn) || other.shareExpiresOn == _this.shareExpiresOn)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WishlistDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.occasionType,_this.occasionYear,_this.occasionDate,_this.shareToken,_this.shareExpiresOn,_this.userId,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as WishlistDto;
  return 'WishlistDto(id: ${_this.id}, name: ${_this.name}, occasionType: ${_this.occasionType}, occasionYear: ${_this.occasionYear}, occasionDate: ${_this.occasionDate}, shareToken: ${_this.shareToken}, shareExpiresOn: ${_this.shareExpiresOn}, userId: ${_this.userId}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $WishlistDtoCopyWith<$Res>  {
  factory $WishlistDtoCopyWith(WishlistDto value, $Res Function(WishlistDto) _then) = _$WishlistDtoCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'wishlist_name') String? name,@JsonKey(name: 'occasion_type') String? occasionType,@JsonKey(name: 'occasion_year') int? occasionYear,@JsonKey(name: 'occasion_date') String? occasionDate,@JsonKey(name: 'share_token') String? shareToken,@JsonKey(name: 'share_expires_on') String? shareExpiresOn,@JsonKey(name: 'user_id') int userId,@JsonKey(name: 'created_at') String createdAt,@JsonKey(name: 'updated_at') String updatedAt
});




}
/// @nodoc
class _$WishlistDtoCopyWithImpl<$Res>
    implements $WishlistDtoCopyWith<$Res> {
  _$WishlistDtoCopyWithImpl(this._self, this._then);

  final WishlistDto _self;
  final $Res Function(WishlistDto) _then;

/// Create a copy of WishlistDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? occasionType = freezed,Object? occasionYear = freezed,Object? occasionDate = freezed,Object? shareToken = freezed,Object? shareExpiresOn = freezed,Object? userId = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(WishlistDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,occasionType: freezed == occasionType ? _self.occasionType : occasionType // ignore: cast_nullable_to_non_nullable
as String?,occasionYear: freezed == occasionYear ? _self.occasionYear : occasionYear // ignore: cast_nullable_to_non_nullable
as int?,occasionDate: freezed == occasionDate ? _self.occasionDate : occasionDate // ignore: cast_nullable_to_non_nullable
as String?,shareToken: freezed == shareToken ? _self.shareToken : shareToken // ignore: cast_nullable_to_non_nullable
as String?,shareExpiresOn: freezed == shareExpiresOn ? _self.shareExpiresOn : shareExpiresOn // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [WishlistDto].
extension WishlistDtoPatterns on WishlistDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WishlistDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WishlistDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WishlistDto value)  $default,){
final _that = this;
switch (_that) {
case _WishlistDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WishlistDto value)?  $default,){
final _that = this;
switch (_that) {
case _WishlistDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'wishlist_name')  String? name, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'occasion_year')  int? occasionYear, @JsonKey(name: 'occasion_date')  String? occasionDate, @JsonKey(name: 'share_token')  String? shareToken, @JsonKey(name: 'share_expires_on')  String? shareExpiresOn, @JsonKey(name: 'user_id')  int userId, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'updated_at')  String updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WishlistDto() when $default != null:
return $default(_that.id,_that.name,_that.occasionType,_that.occasionYear,_that.occasionDate,_that.shareToken,_that.shareExpiresOn,_that.userId,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'wishlist_name')  String? name, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'occasion_year')  int? occasionYear, @JsonKey(name: 'occasion_date')  String? occasionDate, @JsonKey(name: 'share_token')  String? shareToken, @JsonKey(name: 'share_expires_on')  String? shareExpiresOn, @JsonKey(name: 'user_id')  int userId, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'updated_at')  String updatedAt)  $default,) {final _that = this;
switch (_that) {
case _WishlistDto():
return $default(_that.id,_that.name,_that.occasionType,_that.occasionYear,_that.occasionDate,_that.shareToken,_that.shareExpiresOn,_that.userId,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'wishlist_name')  String? name, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'occasion_year')  int? occasionYear, @JsonKey(name: 'occasion_date')  String? occasionDate, @JsonKey(name: 'share_token')  String? shareToken, @JsonKey(name: 'share_expires_on')  String? shareExpiresOn, @JsonKey(name: 'user_id')  int userId, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'updated_at')  String updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _WishlistDto() when $default != null:
return $default(_that.id,_that.name,_that.occasionType,_that.occasionYear,_that.occasionDate,_that.shareToken,_that.shareExpiresOn,_that.userId,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WishlistDto implements WishlistDto {
  const _WishlistDto({required this.id, @JsonKey(name: 'wishlist_name') required this.name, @JsonKey(name: 'occasion_type') required this.occasionType, @JsonKey(name: 'occasion_year') required this.occasionYear, @JsonKey(name: 'occasion_date') required this.occasionDate, @JsonKey(name: 'share_token') required this.shareToken, @JsonKey(name: 'share_expires_on') required this.shareExpiresOn, @JsonKey(name: 'user_id') required this.userId, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt});
  factory _WishlistDto.fromJson(Map<String, dynamic> json) => _$WishlistDtoFromJson(json);

@override final  int id;
@override@JsonKey(name: 'wishlist_name') final  String? name;
@override@JsonKey(name: 'occasion_type') final  String? occasionType;
@override@JsonKey(name: 'occasion_year') final  int? occasionYear;
@override@JsonKey(name: 'occasion_date') final  String? occasionDate;
@override@JsonKey(name: 'share_token') final  String? shareToken;
@override@JsonKey(name: 'share_expires_on') final  String? shareExpiresOn;
@override@JsonKey(name: 'user_id') final  int userId;
@override@JsonKey(name: 'created_at') final  String createdAt;
@override@JsonKey(name: 'updated_at') final  String updatedAt;

/// Create a copy of WishlistDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WishlistDtoCopyWith<_WishlistDto> get copyWith => __$WishlistDtoCopyWithImpl<_WishlistDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WishlistDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WishlistDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.occasionType, occasionType) || other.occasionType == occasionType)&&(identical(other.occasionYear, occasionYear) || other.occasionYear == occasionYear)&&(identical(other.occasionDate, occasionDate) || other.occasionDate == occasionDate)&&(identical(other.shareToken, shareToken) || other.shareToken == shareToken)&&(identical(other.shareExpiresOn, shareExpiresOn) || other.shareExpiresOn == shareExpiresOn)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,occasionType,occasionYear,occasionDate,shareToken,shareExpiresOn,userId,createdAt,updatedAt);
}

@override
String toString() {
    return 'WishlistDto(id: $id, name: $name, occasionType: $occasionType, occasionYear: $occasionYear, occasionDate: $occasionDate, shareToken: $shareToken, shareExpiresOn: $shareExpiresOn, userId: $userId, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$WishlistDtoCopyWith<$Res> implements $WishlistDtoCopyWith<$Res> {
  factory _$WishlistDtoCopyWith(_WishlistDto value, $Res Function(_WishlistDto) _then) = __$WishlistDtoCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'wishlist_name') String? name,@JsonKey(name: 'occasion_type') String? occasionType,@JsonKey(name: 'occasion_year') int? occasionYear,@JsonKey(name: 'occasion_date') String? occasionDate,@JsonKey(name: 'share_token') String? shareToken,@JsonKey(name: 'share_expires_on') String? shareExpiresOn,@JsonKey(name: 'user_id') int userId,@JsonKey(name: 'created_at') String createdAt,@JsonKey(name: 'updated_at') String updatedAt
});




}
/// @nodoc
class __$WishlistDtoCopyWithImpl<$Res>
    implements _$WishlistDtoCopyWith<$Res> {
  __$WishlistDtoCopyWithImpl(this._self, this._then);

  final _WishlistDto _self;
  final $Res Function(_WishlistDto) _then;

/// Create a copy of WishlistDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? occasionType = freezed,Object? occasionYear = freezed,Object? occasionDate = freezed,Object? shareToken = freezed,Object? shareExpiresOn = freezed,Object? userId = null,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_WishlistDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,occasionType: freezed == occasionType ? _self.occasionType : occasionType // ignore: cast_nullable_to_non_nullable
as String?,occasionYear: freezed == occasionYear ? _self.occasionYear : occasionYear // ignore: cast_nullable_to_non_nullable
as int?,occasionDate: freezed == occasionDate ? _self.occasionDate : occasionDate // ignore: cast_nullable_to_non_nullable
as String?,shareToken: freezed == shareToken ? _self.shareToken : shareToken // ignore: cast_nullable_to_non_nullable
as String?,shareExpiresOn: freezed == shareExpiresOn ? _self.shareExpiresOn : shareExpiresOn // ignore: cast_nullable_to_non_nullable
as String?,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
