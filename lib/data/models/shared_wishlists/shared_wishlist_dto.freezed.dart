// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shared_wishlist_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SharedWishlistDto {

@JsonKey(name: 'owner_name') String get ownerName;@JsonKey(name: 'wishlist_name') String? get wishlistName;@JsonKey(name: 'occasion_type') String? get occasionType;@JsonKey(name: 'occasion_year') int? get occasionYear;@JsonKey(name: 'occasion_date') String? get occasionDate; List<SharedWishDto> get wishes;
/// Create a copy of SharedWishlistDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SharedWishlistDtoCopyWith<SharedWishlistDto> get copyWith => _$SharedWishlistDtoCopyWithImpl<SharedWishlistDto>(this as SharedWishlistDto, _$identity);

  /// Serializes this SharedWishlistDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as SharedWishlistDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SharedWishlistDto&&(identical(other.ownerName, _this.ownerName) || other.ownerName == _this.ownerName)&&(identical(other.wishlistName, _this.wishlistName) || other.wishlistName == _this.wishlistName)&&(identical(other.occasionType, _this.occasionType) || other.occasionType == _this.occasionType)&&(identical(other.occasionYear, _this.occasionYear) || other.occasionYear == _this.occasionYear)&&(identical(other.occasionDate, _this.occasionDate) || other.occasionDate == _this.occasionDate)&&const DeepCollectionEquality().equals(other.wishes, _this.wishes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as SharedWishlistDto;
  return Object.hash(runtimeType,_this.ownerName,_this.wishlistName,_this.occasionType,_this.occasionYear,_this.occasionDate,const DeepCollectionEquality().hash(_this.wishes));
}

@override
String toString() {
  final _this = this as SharedWishlistDto;
  return 'SharedWishlistDto(ownerName: ${_this.ownerName}, wishlistName: ${_this.wishlistName}, occasionType: ${_this.occasionType}, occasionYear: ${_this.occasionYear}, occasionDate: ${_this.occasionDate}, wishes: ${_this.wishes})';
}


}

/// @nodoc
abstract mixin class $SharedWishlistDtoCopyWith<$Res>  {
  factory $SharedWishlistDtoCopyWith(SharedWishlistDto value, $Res Function(SharedWishlistDto) _then) = _$SharedWishlistDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'owner_name') String ownerName,@JsonKey(name: 'wishlist_name') String? wishlistName,@JsonKey(name: 'occasion_type') String? occasionType,@JsonKey(name: 'occasion_year') int? occasionYear,@JsonKey(name: 'occasion_date') String? occasionDate, List<SharedWishDto> wishes
});




}
/// @nodoc
class _$SharedWishlistDtoCopyWithImpl<$Res>
    implements $SharedWishlistDtoCopyWith<$Res> {
  _$SharedWishlistDtoCopyWithImpl(this._self, this._then);

  final SharedWishlistDto _self;
  final $Res Function(SharedWishlistDto) _then;

/// Create a copy of SharedWishlistDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ownerName = null,Object? wishlistName = freezed,Object? occasionType = freezed,Object? occasionYear = freezed,Object? occasionDate = freezed,Object? wishes = null,}) {
  return _then(SharedWishlistDto(
ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,wishlistName: freezed == wishlistName ? _self.wishlistName : wishlistName // ignore: cast_nullable_to_non_nullable
as String?,occasionType: freezed == occasionType ? _self.occasionType : occasionType // ignore: cast_nullable_to_non_nullable
as String?,occasionYear: freezed == occasionYear ? _self.occasionYear : occasionYear // ignore: cast_nullable_to_non_nullable
as int?,occasionDate: freezed == occasionDate ? _self.occasionDate : occasionDate // ignore: cast_nullable_to_non_nullable
as String?,wishes: null == wishes ? _self.wishes : wishes // ignore: cast_nullable_to_non_nullable
as List<SharedWishDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [SharedWishlistDto].
extension SharedWishlistDtoPatterns on SharedWishlistDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SharedWishlistDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SharedWishlistDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SharedWishlistDto value)  $default,){
final _that = this;
switch (_that) {
case _SharedWishlistDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SharedWishlistDto value)?  $default,){
final _that = this;
switch (_that) {
case _SharedWishlistDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'owner_name')  String ownerName, @JsonKey(name: 'wishlist_name')  String? wishlistName, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'occasion_year')  int? occasionYear, @JsonKey(name: 'occasion_date')  String? occasionDate,  List<SharedWishDto> wishes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SharedWishlistDto() when $default != null:
return $default(_that.ownerName,_that.wishlistName,_that.occasionType,_that.occasionYear,_that.occasionDate,_that.wishes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'owner_name')  String ownerName, @JsonKey(name: 'wishlist_name')  String? wishlistName, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'occasion_year')  int? occasionYear, @JsonKey(name: 'occasion_date')  String? occasionDate,  List<SharedWishDto> wishes)  $default,) {final _that = this;
switch (_that) {
case _SharedWishlistDto():
return $default(_that.ownerName,_that.wishlistName,_that.occasionType,_that.occasionYear,_that.occasionDate,_that.wishes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'owner_name')  String ownerName, @JsonKey(name: 'wishlist_name')  String? wishlistName, @JsonKey(name: 'occasion_type')  String? occasionType, @JsonKey(name: 'occasion_year')  int? occasionYear, @JsonKey(name: 'occasion_date')  String? occasionDate,  List<SharedWishDto> wishes)?  $default,) {final _that = this;
switch (_that) {
case _SharedWishlistDto() when $default != null:
return $default(_that.ownerName,_that.wishlistName,_that.occasionType,_that.occasionYear,_that.occasionDate,_that.wishes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SharedWishlistDto implements SharedWishlistDto {
  const _SharedWishlistDto({@JsonKey(name: 'owner_name') required this.ownerName, @JsonKey(name: 'wishlist_name') required this.wishlistName, @JsonKey(name: 'occasion_type') required this.occasionType, @JsonKey(name: 'occasion_year') required this.occasionYear, @JsonKey(name: 'occasion_date') required this.occasionDate, required  List<SharedWishDto> wishes}): _wishes = wishes;
  factory _SharedWishlistDto.fromJson(Map<String, dynamic> json) => _$SharedWishlistDtoFromJson(json);

@override@JsonKey(name: 'owner_name') final  String ownerName;
@override@JsonKey(name: 'wishlist_name') final  String? wishlistName;
@override@JsonKey(name: 'occasion_type') final  String? occasionType;
@override@JsonKey(name: 'occasion_year') final  int? occasionYear;
@override@JsonKey(name: 'occasion_date') final  String? occasionDate;
 final  List<SharedWishDto> _wishes;
@override List<SharedWishDto> get wishes {
  if (_wishes is EqualUnmodifiableListView) return _wishes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_wishes);
}


/// Create a copy of SharedWishlistDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SharedWishlistDtoCopyWith<_SharedWishlistDto> get copyWith => __$SharedWishlistDtoCopyWithImpl<_SharedWishlistDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SharedWishlistDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SharedWishlistDto&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.wishlistName, wishlistName) || other.wishlistName == wishlistName)&&(identical(other.occasionType, occasionType) || other.occasionType == occasionType)&&(identical(other.occasionYear, occasionYear) || other.occasionYear == occasionYear)&&(identical(other.occasionDate, occasionDate) || other.occasionDate == occasionDate)&&const DeepCollectionEquality().equals(other.wishes, _wishes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,ownerName,wishlistName,occasionType,occasionYear,occasionDate,const DeepCollectionEquality().hash(_wishes));
}

@override
String toString() {
    return 'SharedWishlistDto(ownerName: $ownerName, wishlistName: $wishlistName, occasionType: $occasionType, occasionYear: $occasionYear, occasionDate: $occasionDate, wishes: $wishes)';
}


}

/// @nodoc
abstract mixin class _$SharedWishlistDtoCopyWith<$Res> implements $SharedWishlistDtoCopyWith<$Res> {
  factory _$SharedWishlistDtoCopyWith(_SharedWishlistDto value, $Res Function(_SharedWishlistDto) _then) = __$SharedWishlistDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'owner_name') String ownerName,@JsonKey(name: 'wishlist_name') String? wishlistName,@JsonKey(name: 'occasion_type') String? occasionType,@JsonKey(name: 'occasion_year') int? occasionYear,@JsonKey(name: 'occasion_date') String? occasionDate, List<SharedWishDto> wishes
});




}
/// @nodoc
class __$SharedWishlistDtoCopyWithImpl<$Res>
    implements _$SharedWishlistDtoCopyWith<$Res> {
  __$SharedWishlistDtoCopyWithImpl(this._self, this._then);

  final _SharedWishlistDto _self;
  final $Res Function(_SharedWishlistDto) _then;

/// Create a copy of SharedWishlistDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ownerName = null,Object? wishlistName = freezed,Object? occasionType = freezed,Object? occasionYear = freezed,Object? occasionDate = freezed,Object? wishes = null,}) {
  return _then(_SharedWishlistDto(
ownerName: null == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String,wishlistName: freezed == wishlistName ? _self.wishlistName : wishlistName // ignore: cast_nullable_to_non_nullable
as String?,occasionType: freezed == occasionType ? _self.occasionType : occasionType // ignore: cast_nullable_to_non_nullable
as String?,occasionYear: freezed == occasionYear ? _self.occasionYear : occasionYear // ignore: cast_nullable_to_non_nullable
as int?,occasionDate: freezed == occasionDate ? _self.occasionDate : occasionDate // ignore: cast_nullable_to_non_nullable
as String?,wishes: null == wishes ? _self._wishes : wishes // ignore: cast_nullable_to_non_nullable
as List<SharedWishDto>,
  ));
}


}

// dart format on
