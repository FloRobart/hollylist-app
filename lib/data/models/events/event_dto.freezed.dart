// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventDto {

 int get id;@JsonKey(name: 'event_type') String get type;@JsonKey(name: 'event_name') String? get name;@JsonKey(name: 'event_description') String? get description;@JsonKey(name: 'event_date') String? get date;@JsonKey(name: 'is_yearly') bool get isYearly;@JsonKey(name: 'next_date') String? get nextDate; List<EventParticipantDto> get participants;
/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventDtoCopyWith<EventDto> get copyWith => _$EventDtoCopyWithImpl<EventDto>(this as EventDto, _$identity);

  /// Serializes this EventDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.isYearly, _this.isYearly) || other.isYearly == _this.isYearly)&&(identical(other.nextDate, _this.nextDate) || other.nextDate == _this.nextDate)&&const DeepCollectionEquality().equals(other.participants, _this.participants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventDto;
  return Object.hash(runtimeType,_this.id,_this.type,_this.name,_this.description,_this.date,_this.isYearly,_this.nextDate,const DeepCollectionEquality().hash(_this.participants));
}

@override
String toString() {
  final _this = this as EventDto;
  return 'EventDto(id: ${_this.id}, type: ${_this.type}, name: ${_this.name}, description: ${_this.description}, date: ${_this.date}, isYearly: ${_this.isYearly}, nextDate: ${_this.nextDate}, participants: ${_this.participants})';
}


}

/// @nodoc
abstract mixin class $EventDtoCopyWith<$Res>  {
  factory $EventDtoCopyWith(EventDto value, $Res Function(EventDto) _then) = _$EventDtoCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'event_type') String type,@JsonKey(name: 'event_name') String? name,@JsonKey(name: 'event_description') String? description,@JsonKey(name: 'event_date') String? date,@JsonKey(name: 'is_yearly') bool isYearly,@JsonKey(name: 'next_date') String? nextDate, List<EventParticipantDto> participants
});




}
/// @nodoc
class _$EventDtoCopyWithImpl<$Res>
    implements $EventDtoCopyWith<$Res> {
  _$EventDtoCopyWithImpl(this._self, this._then);

  final EventDto _self;
  final $Res Function(EventDto) _then;

/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? name = freezed,Object? description = freezed,Object? date = freezed,Object? isYearly = null,Object? nextDate = freezed,Object? participants = null,}) {
  return _then(EventDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,isYearly: null == isYearly ? _self.isYearly : isYearly // ignore: cast_nullable_to_non_nullable
as bool,nextDate: freezed == nextDate ? _self.nextDate : nextDate // ignore: cast_nullable_to_non_nullable
as String?,participants: null == participants ? _self.participants : participants // ignore: cast_nullable_to_non_nullable
as List<EventParticipantDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [EventDto].
extension EventDtoPatterns on EventDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventDto value)  $default,){
final _that = this;
switch (_that) {
case _EventDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventDto value)?  $default,){
final _that = this;
switch (_that) {
case _EventDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'event_type')  String type, @JsonKey(name: 'event_name')  String? name, @JsonKey(name: 'event_description')  String? description, @JsonKey(name: 'event_date')  String? date, @JsonKey(name: 'is_yearly')  bool isYearly, @JsonKey(name: 'next_date')  String? nextDate,  List<EventParticipantDto> participants)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventDto() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.description,_that.date,_that.isYearly,_that.nextDate,_that.participants);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'event_type')  String type, @JsonKey(name: 'event_name')  String? name, @JsonKey(name: 'event_description')  String? description, @JsonKey(name: 'event_date')  String? date, @JsonKey(name: 'is_yearly')  bool isYearly, @JsonKey(name: 'next_date')  String? nextDate,  List<EventParticipantDto> participants)  $default,) {final _that = this;
switch (_that) {
case _EventDto():
return $default(_that.id,_that.type,_that.name,_that.description,_that.date,_that.isYearly,_that.nextDate,_that.participants);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'event_type')  String type, @JsonKey(name: 'event_name')  String? name, @JsonKey(name: 'event_description')  String? description, @JsonKey(name: 'event_date')  String? date, @JsonKey(name: 'is_yearly')  bool isYearly, @JsonKey(name: 'next_date')  String? nextDate,  List<EventParticipantDto> participants)?  $default,) {final _that = this;
switch (_that) {
case _EventDto() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.description,_that.date,_that.isYearly,_that.nextDate,_that.participants);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventDto implements EventDto {
  const _EventDto({required this.id, @JsonKey(name: 'event_type') required this.type, @JsonKey(name: 'event_name') required this.name, @JsonKey(name: 'event_description') required this.description, @JsonKey(name: 'event_date') required this.date, @JsonKey(name: 'is_yearly') required this.isYearly, @JsonKey(name: 'next_date') required this.nextDate, required  List<EventParticipantDto> participants}): _participants = participants;
  factory _EventDto.fromJson(Map<String, dynamic> json) => _$EventDtoFromJson(json);

@override final  int id;
@override@JsonKey(name: 'event_type') final  String type;
@override@JsonKey(name: 'event_name') final  String? name;
@override@JsonKey(name: 'event_description') final  String? description;
@override@JsonKey(name: 'event_date') final  String? date;
@override@JsonKey(name: 'is_yearly') final  bool isYearly;
@override@JsonKey(name: 'next_date') final  String? nextDate;
 final  List<EventParticipantDto> _participants;
@override List<EventParticipantDto> get participants {
  if (_participants is EqualUnmodifiableListView) return _participants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_participants);
}


/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventDtoCopyWith<_EventDto> get copyWith => __$EventDtoCopyWithImpl<_EventDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventDto&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.date, date) || other.date == date)&&(identical(other.isYearly, isYearly) || other.isYearly == isYearly)&&(identical(other.nextDate, nextDate) || other.nextDate == nextDate)&&const DeepCollectionEquality().equals(other.participants, _participants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,name,description,date,isYearly,nextDate,const DeepCollectionEquality().hash(_participants));
}

@override
String toString() {
    return 'EventDto(id: $id, type: $type, name: $name, description: $description, date: $date, isYearly: $isYearly, nextDate: $nextDate, participants: $participants)';
}


}

/// @nodoc
abstract mixin class _$EventDtoCopyWith<$Res> implements $EventDtoCopyWith<$Res> {
  factory _$EventDtoCopyWith(_EventDto value, $Res Function(_EventDto) _then) = __$EventDtoCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'event_type') String type,@JsonKey(name: 'event_name') String? name,@JsonKey(name: 'event_description') String? description,@JsonKey(name: 'event_date') String? date,@JsonKey(name: 'is_yearly') bool isYearly,@JsonKey(name: 'next_date') String? nextDate, List<EventParticipantDto> participants
});




}
/// @nodoc
class __$EventDtoCopyWithImpl<$Res>
    implements _$EventDtoCopyWith<$Res> {
  __$EventDtoCopyWithImpl(this._self, this._then);

  final _EventDto _self;
  final $Res Function(_EventDto) _then;

/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? name = freezed,Object? description = freezed,Object? date = freezed,Object? isYearly = null,Object? nextDate = freezed,Object? participants = null,}) {
  return _then(_EventDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String?,isYearly: null == isYearly ? _self.isYearly : isYearly // ignore: cast_nullable_to_non_nullable
as bool,nextDate: freezed == nextDate ? _self.nextDate : nextDate // ignore: cast_nullable_to_non_nullable
as String?,participants: null == participants ? _self._participants : participants // ignore: cast_nullable_to_non_nullable
as List<EventParticipantDto>,
  ));
}


}


/// @nodoc
mixin _$EventParticipantDto {

@JsonKey(name: 'people_id') int get peopleId;@JsonKey(name: 'next_date') String? get nextDate;
/// Create a copy of EventParticipantDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventParticipantDtoCopyWith<EventParticipantDto> get copyWith => _$EventParticipantDtoCopyWithImpl<EventParticipantDto>(this as EventParticipantDto, _$identity);

  /// Serializes this EventParticipantDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventParticipantDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventParticipantDto&&(identical(other.peopleId, _this.peopleId) || other.peopleId == _this.peopleId)&&(identical(other.nextDate, _this.nextDate) || other.nextDate == _this.nextDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventParticipantDto;
  return Object.hash(runtimeType,_this.peopleId,_this.nextDate);
}

@override
String toString() {
  final _this = this as EventParticipantDto;
  return 'EventParticipantDto(peopleId: ${_this.peopleId}, nextDate: ${_this.nextDate})';
}


}

/// @nodoc
abstract mixin class $EventParticipantDtoCopyWith<$Res>  {
  factory $EventParticipantDtoCopyWith(EventParticipantDto value, $Res Function(EventParticipantDto) _then) = _$EventParticipantDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'people_id') int peopleId,@JsonKey(name: 'next_date') String? nextDate
});




}
/// @nodoc
class _$EventParticipantDtoCopyWithImpl<$Res>
    implements $EventParticipantDtoCopyWith<$Res> {
  _$EventParticipantDtoCopyWithImpl(this._self, this._then);

  final EventParticipantDto _self;
  final $Res Function(EventParticipantDto) _then;

/// Create a copy of EventParticipantDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? peopleId = null,Object? nextDate = freezed,}) {
  return _then(EventParticipantDto(
peopleId: null == peopleId ? _self.peopleId : peopleId // ignore: cast_nullable_to_non_nullable
as int,nextDate: freezed == nextDate ? _self.nextDate : nextDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [EventParticipantDto].
extension EventParticipantDtoPatterns on EventParticipantDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventParticipantDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventParticipantDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventParticipantDto value)  $default,){
final _that = this;
switch (_that) {
case _EventParticipantDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventParticipantDto value)?  $default,){
final _that = this;
switch (_that) {
case _EventParticipantDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'people_id')  int peopleId, @JsonKey(name: 'next_date')  String? nextDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventParticipantDto() when $default != null:
return $default(_that.peopleId,_that.nextDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'people_id')  int peopleId, @JsonKey(name: 'next_date')  String? nextDate)  $default,) {final _that = this;
switch (_that) {
case _EventParticipantDto():
return $default(_that.peopleId,_that.nextDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'people_id')  int peopleId, @JsonKey(name: 'next_date')  String? nextDate)?  $default,) {final _that = this;
switch (_that) {
case _EventParticipantDto() when $default != null:
return $default(_that.peopleId,_that.nextDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventParticipantDto implements EventParticipantDto {
  const _EventParticipantDto({@JsonKey(name: 'people_id') required this.peopleId, @JsonKey(name: 'next_date') required this.nextDate});
  factory _EventParticipantDto.fromJson(Map<String, dynamic> json) => _$EventParticipantDtoFromJson(json);

@override@JsonKey(name: 'people_id') final  int peopleId;
@override@JsonKey(name: 'next_date') final  String? nextDate;

/// Create a copy of EventParticipantDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventParticipantDtoCopyWith<_EventParticipantDto> get copyWith => __$EventParticipantDtoCopyWithImpl<_EventParticipantDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventParticipantDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventParticipantDto&&(identical(other.peopleId, peopleId) || other.peopleId == peopleId)&&(identical(other.nextDate, nextDate) || other.nextDate == nextDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,peopleId,nextDate);
}

@override
String toString() {
    return 'EventParticipantDto(peopleId: $peopleId, nextDate: $nextDate)';
}


}

/// @nodoc
abstract mixin class _$EventParticipantDtoCopyWith<$Res> implements $EventParticipantDtoCopyWith<$Res> {
  factory _$EventParticipantDtoCopyWith(_EventParticipantDto value, $Res Function(_EventParticipantDto) _then) = __$EventParticipantDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'people_id') int peopleId,@JsonKey(name: 'next_date') String? nextDate
});




}
/// @nodoc
class __$EventParticipantDtoCopyWithImpl<$Res>
    implements _$EventParticipantDtoCopyWith<$Res> {
  __$EventParticipantDtoCopyWithImpl(this._self, this._then);

  final _EventParticipantDto _self;
  final $Res Function(_EventParticipantDto) _then;

/// Create a copy of EventParticipantDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? peopleId = null,Object? nextDate = freezed,}) {
  return _then(_EventParticipantDto(
peopleId: null == peopleId ? _self.peopleId : peopleId // ignore: cast_nullable_to_non_nullable
as int,nextDate: freezed == nextDate ? _self.nextDate : nextDate // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
