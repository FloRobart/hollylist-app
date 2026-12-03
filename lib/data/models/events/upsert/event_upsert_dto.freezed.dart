// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_upsert_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventUpsertDto {

@JsonKey(name: 'event_type') String get type;@JsonKey(name: 'event_name') String? get name;@JsonKey(name: 'event_description') String? get description;@JsonKey(name: 'event_date') String? get date;@JsonKey(name: 'is_yearly') bool get isYearly;@JsonKey(name: 'people_ids') List<int> get peopleIds;
/// Create a copy of EventUpsertDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventUpsertDtoCopyWith<EventUpsertDto> get copyWith => _$EventUpsertDtoCopyWithImpl<EventUpsertDto>(this as EventUpsertDto, _$identity);

  /// Serializes this EventUpsertDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventUpsertDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventUpsertDto&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.isYearly, _this.isYearly) || other.isYearly == _this.isYearly)&&const DeepCollectionEquality().equals(other.peopleIds, _this.peopleIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventUpsertDto;
  return Object.hash(runtimeType,_this.type,_this.name,_this.description,_this.date,_this.isYearly,const DeepCollectionEquality().hash(_this.peopleIds));
}

@override
String toString() {
  final _this = this as EventUpsertDto;
  return 'EventUpsertDto(type: ${_this.type}, name: ${_this.name}, description: ${_this.description}, date: ${_this.date}, isYearly: ${_this.isYearly}, peopleIds: ${_this.peopleIds})';
}


}

/// @nodoc
abstract mixin class $EventUpsertDtoCopyWith<$Res>  {
  factory $EventUpsertDtoCopyWith(EventUpsertDto value, $Res Function(EventUpsertDto) _then) = _$EventUpsertDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'event_type') String type,@JsonKey(name: 'event_name') String? name,@JsonKey(name: 'event_description') String? description,@JsonKey(name: 'event_date') String? date,@JsonKey(name: 'is_yearly') bool isYearly,@JsonKey(name: 'people_ids') List<int> peopleIds
});




}
/// @nodoc
class _$EventUpsertDtoCopyWithImpl<$Res>
    implements $EventUpsertDtoCopyWith<$Res> {
  _$EventUpsertDtoCopyWithImpl(this._self, this._then);

  final EventUpsertDto _self;
  final $Res Function(EventUpsertDto) _then;

/// Create a copy of EventUpsertDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? name = freezed,Object? description = freezed,Object? date = freezed,Object? isYearly = null,Object? peopleIds = null,}) {
  return _then(EventUpsertDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,isYearly: null == isYearly ? _self.isYearly : isYearly // ignore: cast_nullable_to_non_nullable
as bool,peopleIds: null == peopleIds ? _self.peopleIds : peopleIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [EventUpsertDto].
extension EventUpsertDtoPatterns on EventUpsertDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventUpsertDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventUpsertDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventUpsertDto value)  $default,){
final _that = this;
switch (_that) {
case _EventUpsertDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventUpsertDto value)?  $default,){
final _that = this;
switch (_that) {
case _EventUpsertDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'event_type')  String type, @JsonKey(name: 'event_name')  String? name, @JsonKey(name: 'event_description')  String? description, @JsonKey(name: 'event_date')  String? date, @JsonKey(name: 'is_yearly')  bool isYearly, @JsonKey(name: 'people_ids')  List<int> peopleIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventUpsertDto() when $default != null:
return $default(_that.type,_that.name,_that.description,_that.date,_that.isYearly,_that.peopleIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'event_type')  String type, @JsonKey(name: 'event_name')  String? name, @JsonKey(name: 'event_description')  String? description, @JsonKey(name: 'event_date')  String? date, @JsonKey(name: 'is_yearly')  bool isYearly, @JsonKey(name: 'people_ids')  List<int> peopleIds)  $default,) {final _that = this;
switch (_that) {
case _EventUpsertDto():
return $default(_that.type,_that.name,_that.description,_that.date,_that.isYearly,_that.peopleIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'event_type')  String type, @JsonKey(name: 'event_name')  String? name, @JsonKey(name: 'event_description')  String? description, @JsonKey(name: 'event_date')  String? date, @JsonKey(name: 'is_yearly')  bool isYearly, @JsonKey(name: 'people_ids')  List<int> peopleIds)?  $default,) {final _that = this;
switch (_that) {
case _EventUpsertDto() when $default != null:
return $default(_that.type,_that.name,_that.description,_that.date,_that.isYearly,_that.peopleIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventUpsertDto implements EventUpsertDto {
  const _EventUpsertDto({@JsonKey(name: 'event_type') required this.type, @JsonKey(name: 'event_name') required this.name, @JsonKey(name: 'event_description') required this.description, @JsonKey(name: 'event_date') required this.date, @JsonKey(name: 'is_yearly') required this.isYearly, @JsonKey(name: 'people_ids') required  List<int> peopleIds}): _peopleIds = peopleIds;
  factory _EventUpsertDto.fromJson(Map<String, dynamic> json) => _$EventUpsertDtoFromJson(json);

@override@JsonKey(name: 'event_type') final  String type;
@override@JsonKey(name: 'event_name') final  String? name;
@override@JsonKey(name: 'event_description') final  String? description;
@override@JsonKey(name: 'event_date') final  String? date;
@override@JsonKey(name: 'is_yearly') final  bool isYearly;
 final  List<int> _peopleIds;
@override@JsonKey(name: 'people_ids') List<int> get peopleIds {
  if (_peopleIds is EqualUnmodifiableListView) return _peopleIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_peopleIds);
}


/// Create a copy of EventUpsertDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventUpsertDtoCopyWith<_EventUpsertDto> get copyWith => __$EventUpsertDtoCopyWithImpl<_EventUpsertDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventUpsertDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventUpsertDto&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.date, date) || other.date == date)&&(identical(other.isYearly, isYearly) || other.isYearly == isYearly)&&const DeepCollectionEquality().equals(other.peopleIds, _peopleIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,name,description,date,isYearly,const DeepCollectionEquality().hash(_peopleIds));
}

@override
String toString() {
    return 'EventUpsertDto(type: $type, name: $name, description: $description, date: $date, isYearly: $isYearly, peopleIds: $peopleIds)';
}


}

/// @nodoc
abstract mixin class _$EventUpsertDtoCopyWith<$Res> implements $EventUpsertDtoCopyWith<$Res> {
  factory _$EventUpsertDtoCopyWith(_EventUpsertDto value, $Res Function(_EventUpsertDto) _then) = __$EventUpsertDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'event_type') String type,@JsonKey(name: 'event_name') String? name,@JsonKey(name: 'event_description') String? description,@JsonKey(name: 'event_date') String? date,@JsonKey(name: 'is_yearly') bool isYearly,@JsonKey(name: 'people_ids') List<int> peopleIds
});




}
/// @nodoc
class __$EventUpsertDtoCopyWithImpl<$Res>
    implements _$EventUpsertDtoCopyWith<$Res> {
  __$EventUpsertDtoCopyWithImpl(this._self, this._then);

  final _EventUpsertDto _self;
  final $Res Function(_EventUpsertDto) _then;

/// Create a copy of EventUpsertDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? name = freezed,Object? description = freezed,Object? date = freezed,Object? isYearly = null,Object? peopleIds = null,}) {
  return _then(_EventUpsertDto(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,isYearly: null == isYearly ? _self.isYearly : isYearly // ignore: cast_nullable_to_non_nullable
as bool,peopleIds: null == peopleIds ? _self._peopleIds : peopleIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
