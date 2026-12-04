// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_upsert.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EventUpsert {

 EventType get type; String? get name; String? get description; DateTime? get date; bool get isYearly; List<int> get peopleIds;
/// Create a copy of EventUpsert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventUpsertCopyWith<EventUpsert> get copyWith => _$EventUpsertCopyWithImpl<EventUpsert>(this as EventUpsert, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventUpsert;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventUpsert&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.isYearly, _this.isYearly) || other.isYearly == _this.isYearly)&&const DeepCollectionEquality().equals(other.peopleIds, _this.peopleIds));
}


@override
int get hashCode {
  final _this = this as EventUpsert;
  return Object.hash(runtimeType,_this.type,_this.name,_this.description,_this.date,_this.isYearly,const DeepCollectionEquality().hash(_this.peopleIds));
}

@override
String toString() {
  final _this = this as EventUpsert;
  return 'EventUpsert(type: ${_this.type}, name: ${_this.name}, description: ${_this.description}, date: ${_this.date}, isYearly: ${_this.isYearly}, peopleIds: ${_this.peopleIds})';
}


}

/// @nodoc
abstract mixin class $EventUpsertCopyWith<$Res>  {
  factory $EventUpsertCopyWith(EventUpsert value, $Res Function(EventUpsert) _then) = _$EventUpsertCopyWithImpl;
@useResult
$Res call({
 EventType type, String? name, String? description, DateTime? date, bool isYearly, List<int> peopleIds
});




}
/// @nodoc
class _$EventUpsertCopyWithImpl<$Res>
    implements $EventUpsertCopyWith<$Res> {
  _$EventUpsertCopyWithImpl(this._self, this._then);

  final EventUpsert _self;
  final $Res Function(EventUpsert) _then;

/// Create a copy of EventUpsert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? name = freezed,Object? description = freezed,Object? date = freezed,Object? isYearly = null,Object? peopleIds = null,}) {
  return _then(EventUpsert(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EventType,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,isYearly: null == isYearly ? _self.isYearly : isYearly // ignore: cast_nullable_to_non_nullable
as bool,peopleIds: null == peopleIds ? _self.peopleIds : peopleIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [EventUpsert].
extension EventUpsertPatterns on EventUpsert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventUpsert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventUpsert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventUpsert value)  $default,){
final _that = this;
switch (_that) {
case _EventUpsert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventUpsert value)?  $default,){
final _that = this;
switch (_that) {
case _EventUpsert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EventType type,  String? name,  String? description,  DateTime? date,  bool isYearly,  List<int> peopleIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventUpsert() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EventType type,  String? name,  String? description,  DateTime? date,  bool isYearly,  List<int> peopleIds)  $default,) {final _that = this;
switch (_that) {
case _EventUpsert():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EventType type,  String? name,  String? description,  DateTime? date,  bool isYearly,  List<int> peopleIds)?  $default,) {final _that = this;
switch (_that) {
case _EventUpsert() when $default != null:
return $default(_that.type,_that.name,_that.description,_that.date,_that.isYearly,_that.peopleIds);case _:
  return null;

}
}

}

/// @nodoc


class _EventUpsert implements EventUpsert {
  const _EventUpsert({required this.type, required this.name, required this.description, required this.date, required this.isYearly, required  List<int> peopleIds}): _peopleIds = peopleIds;
  

@override final  EventType type;
@override final  String? name;
@override final  String? description;
@override final  DateTime? date;
@override final  bool isYearly;
 final  List<int> _peopleIds;
@override List<int> get peopleIds {
  if (_peopleIds is EqualUnmodifiableListView) return _peopleIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_peopleIds);
}


/// Create a copy of EventUpsert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventUpsertCopyWith<_EventUpsert> get copyWith => __$EventUpsertCopyWithImpl<_EventUpsert>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventUpsert&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.date, date) || other.date == date)&&(identical(other.isYearly, isYearly) || other.isYearly == isYearly)&&const DeepCollectionEquality().equals(other.peopleIds, _peopleIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,name,description,date,isYearly,const DeepCollectionEquality().hash(_peopleIds));
}

@override
String toString() {
    return 'EventUpsert(type: $type, name: $name, description: $description, date: $date, isYearly: $isYearly, peopleIds: $peopleIds)';
}


}

/// @nodoc
abstract mixin class _$EventUpsertCopyWith<$Res> implements $EventUpsertCopyWith<$Res> {
  factory _$EventUpsertCopyWith(_EventUpsert value, $Res Function(_EventUpsert) _then) = __$EventUpsertCopyWithImpl;
@override @useResult
$Res call({
 EventType type, String? name, String? description, DateTime? date, bool isYearly, List<int> peopleIds
});




}
/// @nodoc
class __$EventUpsertCopyWithImpl<$Res>
    implements _$EventUpsertCopyWith<$Res> {
  __$EventUpsertCopyWithImpl(this._self, this._then);

  final _EventUpsert _self;
  final $Res Function(_EventUpsert) _then;

/// Create a copy of EventUpsert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? name = freezed,Object? description = freezed,Object? date = freezed,Object? isYearly = null,Object? peopleIds = null,}) {
  return _then(_EventUpsert(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as EventType,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,isYearly: null == isYearly ? _self.isYearly : isYearly // ignore: cast_nullable_to_non_nullable
as bool,peopleIds: null == peopleIds ? _self._peopleIds : peopleIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
