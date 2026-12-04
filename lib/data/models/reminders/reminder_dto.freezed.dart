// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReminderDto {

@JsonKey(name: 'reminder_date') String get date; String get title; String get body; String get path;
/// Create a copy of ReminderDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReminderDtoCopyWith<ReminderDto> get copyWith => _$ReminderDtoCopyWithImpl<ReminderDto>(this as ReminderDto, _$identity);

  /// Serializes this ReminderDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReminderDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReminderDto&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.path, _this.path) || other.path == _this.path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReminderDto;
  return Object.hash(runtimeType,_this.date,_this.title,_this.body,_this.path);
}

@override
String toString() {
  final _this = this as ReminderDto;
  return 'ReminderDto(date: ${_this.date}, title: ${_this.title}, body: ${_this.body}, path: ${_this.path})';
}


}

/// @nodoc
abstract mixin class $ReminderDtoCopyWith<$Res>  {
  factory $ReminderDtoCopyWith(ReminderDto value, $Res Function(ReminderDto) _then) = _$ReminderDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'reminder_date') String date, String title, String body, String path
});




}
/// @nodoc
class _$ReminderDtoCopyWithImpl<$Res>
    implements $ReminderDtoCopyWith<$Res> {
  _$ReminderDtoCopyWithImpl(this._self, this._then);

  final ReminderDto _self;
  final $Res Function(ReminderDto) _then;

/// Create a copy of ReminderDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? title = null,Object? body = null,Object? path = null,}) {
  return _then(ReminderDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReminderDto].
extension ReminderDtoPatterns on ReminderDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReminderDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReminderDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReminderDto value)  $default,){
final _that = this;
switch (_that) {
case _ReminderDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReminderDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReminderDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'reminder_date')  String date,  String title,  String body,  String path)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReminderDto() when $default != null:
return $default(_that.date,_that.title,_that.body,_that.path);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'reminder_date')  String date,  String title,  String body,  String path)  $default,) {final _that = this;
switch (_that) {
case _ReminderDto():
return $default(_that.date,_that.title,_that.body,_that.path);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'reminder_date')  String date,  String title,  String body,  String path)?  $default,) {final _that = this;
switch (_that) {
case _ReminderDto() when $default != null:
return $default(_that.date,_that.title,_that.body,_that.path);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReminderDto implements ReminderDto {
  const _ReminderDto({@JsonKey(name: 'reminder_date') required this.date, required this.title, required this.body, required this.path});
  factory _ReminderDto.fromJson(Map<String, dynamic> json) => _$ReminderDtoFromJson(json);

@override@JsonKey(name: 'reminder_date') final  String date;
@override final  String title;
@override final  String body;
@override final  String path;

/// Create a copy of ReminderDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReminderDtoCopyWith<_ReminderDto> get copyWith => __$ReminderDtoCopyWithImpl<_ReminderDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReminderDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReminderDto&&(identical(other.date, date) || other.date == date)&&(identical(other.title, title) || other.title == title)&&(identical(other.body, body) || other.body == body)&&(identical(other.path, path) || other.path == path));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,title,body,path);
}

@override
String toString() {
    return 'ReminderDto(date: $date, title: $title, body: $body, path: $path)';
}


}

/// @nodoc
abstract mixin class _$ReminderDtoCopyWith<$Res> implements $ReminderDtoCopyWith<$Res> {
  factory _$ReminderDtoCopyWith(_ReminderDto value, $Res Function(_ReminderDto) _then) = __$ReminderDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'reminder_date') String date, String title, String body, String path
});




}
/// @nodoc
class __$ReminderDtoCopyWithImpl<$Res>
    implements _$ReminderDtoCopyWith<$Res> {
  __$ReminderDtoCopyWithImpl(this._self, this._then);

  final _ReminderDto _self;
  final $Res Function(_ReminderDto) _then;

/// Create a copy of ReminderDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? title = null,Object? body = null,Object? path = null,}) {
  return _then(_ReminderDto(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
