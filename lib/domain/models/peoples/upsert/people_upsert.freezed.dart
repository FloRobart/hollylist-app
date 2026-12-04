// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'people_upsert.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PeopleUpsert {

 String get firstName; String? get lastName; DateTime? get dateOfBirth; bool get isBirthYearKnown; String? get description; List<String> get interests; List<String> get dislikes;/// The events that concern the person.
 List<int> get eventIds;
/// Create a copy of PeopleUpsert
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PeopleUpsertCopyWith<PeopleUpsert> get copyWith => _$PeopleUpsertCopyWithImpl<PeopleUpsert>(this as PeopleUpsert, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PeopleUpsert;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PeopleUpsert&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.dateOfBirth, _this.dateOfBirth) || other.dateOfBirth == _this.dateOfBirth)&&(identical(other.isBirthYearKnown, _this.isBirthYearKnown) || other.isBirthYearKnown == _this.isBirthYearKnown)&&(identical(other.description, _this.description) || other.description == _this.description)&&const DeepCollectionEquality().equals(other.interests, _this.interests)&&const DeepCollectionEquality().equals(other.dislikes, _this.dislikes)&&const DeepCollectionEquality().equals(other.eventIds, _this.eventIds));
}


@override
int get hashCode {
  final _this = this as PeopleUpsert;
  return Object.hash(runtimeType,_this.firstName,_this.lastName,_this.dateOfBirth,_this.isBirthYearKnown,_this.description,const DeepCollectionEquality().hash(_this.interests),const DeepCollectionEquality().hash(_this.dislikes),const DeepCollectionEquality().hash(_this.eventIds));
}

@override
String toString() {
  final _this = this as PeopleUpsert;
  return 'PeopleUpsert(firstName: ${_this.firstName}, lastName: ${_this.lastName}, dateOfBirth: ${_this.dateOfBirth}, isBirthYearKnown: ${_this.isBirthYearKnown}, description: ${_this.description}, interests: ${_this.interests}, dislikes: ${_this.dislikes}, eventIds: ${_this.eventIds})';
}


}

/// @nodoc
abstract mixin class $PeopleUpsertCopyWith<$Res>  {
  factory $PeopleUpsertCopyWith(PeopleUpsert value, $Res Function(PeopleUpsert) _then) = _$PeopleUpsertCopyWithImpl;
@useResult
$Res call({
 String firstName, String? lastName, DateTime? dateOfBirth, bool isBirthYearKnown, String? description, List<String> interests, List<String> dislikes, List<int> eventIds
});




}
/// @nodoc
class _$PeopleUpsertCopyWithImpl<$Res>
    implements $PeopleUpsertCopyWith<$Res> {
  _$PeopleUpsertCopyWithImpl(this._self, this._then);

  final PeopleUpsert _self;
  final $Res Function(PeopleUpsert) _then;

/// Create a copy of PeopleUpsert
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? firstName = null,Object? lastName = freezed,Object? dateOfBirth = freezed,Object? isBirthYearKnown = null,Object? description = freezed,Object? interests = null,Object? dislikes = null,Object? eventIds = null,}) {
  return _then(PeopleUpsert(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as DateTime?,isBirthYearKnown: null == isBirthYearKnown ? _self.isBirthYearKnown : isBirthYearKnown // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,interests: null == interests ? _self.interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,dislikes: null == dislikes ? _self.dislikes : dislikes // ignore: cast_nullable_to_non_nullable
as List<String>,eventIds: null == eventIds ? _self.eventIds : eventIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [PeopleUpsert].
extension PeopleUpsertPatterns on PeopleUpsert {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PeopleUpsert value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PeopleUpsert() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PeopleUpsert value)  $default,){
final _that = this;
switch (_that) {
case _PeopleUpsert():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PeopleUpsert value)?  $default,){
final _that = this;
switch (_that) {
case _PeopleUpsert() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String firstName,  String? lastName,  DateTime? dateOfBirth,  bool isBirthYearKnown,  String? description,  List<String> interests,  List<String> dislikes,  List<int> eventIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PeopleUpsert() when $default != null:
return $default(_that.firstName,_that.lastName,_that.dateOfBirth,_that.isBirthYearKnown,_that.description,_that.interests,_that.dislikes,_that.eventIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String firstName,  String? lastName,  DateTime? dateOfBirth,  bool isBirthYearKnown,  String? description,  List<String> interests,  List<String> dislikes,  List<int> eventIds)  $default,) {final _that = this;
switch (_that) {
case _PeopleUpsert():
return $default(_that.firstName,_that.lastName,_that.dateOfBirth,_that.isBirthYearKnown,_that.description,_that.interests,_that.dislikes,_that.eventIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String firstName,  String? lastName,  DateTime? dateOfBirth,  bool isBirthYearKnown,  String? description,  List<String> interests,  List<String> dislikes,  List<int> eventIds)?  $default,) {final _that = this;
switch (_that) {
case _PeopleUpsert() when $default != null:
return $default(_that.firstName,_that.lastName,_that.dateOfBirth,_that.isBirthYearKnown,_that.description,_that.interests,_that.dislikes,_that.eventIds);case _:
  return null;

}
}

}

/// @nodoc


class _PeopleUpsert implements PeopleUpsert {
  const _PeopleUpsert({required this.firstName, required this.lastName, required this.dateOfBirth, required this.isBirthYearKnown, required this.description, required  List<String> interests, required  List<String> dislikes, required  List<int> eventIds}): _interests = interests,_dislikes = dislikes,_eventIds = eventIds;
  

@override final  String firstName;
@override final  String? lastName;
@override final  DateTime? dateOfBirth;
@override final  bool isBirthYearKnown;
@override final  String? description;
 final  List<String> _interests;
@override List<String> get interests {
  if (_interests is EqualUnmodifiableListView) return _interests;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_interests);
}

 final  List<String> _dislikes;
@override List<String> get dislikes {
  if (_dislikes is EqualUnmodifiableListView) return _dislikes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_dislikes);
}

/// The events that concern the person.
 final  List<int> _eventIds;
/// The events that concern the person.
@override List<int> get eventIds {
  if (_eventIds is EqualUnmodifiableListView) return _eventIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_eventIds);
}


/// Create a copy of PeopleUpsert
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PeopleUpsertCopyWith<_PeopleUpsert> get copyWith => __$PeopleUpsertCopyWithImpl<_PeopleUpsert>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PeopleUpsert&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.dateOfBirth, dateOfBirth) || other.dateOfBirth == dateOfBirth)&&(identical(other.isBirthYearKnown, isBirthYearKnown) || other.isBirthYearKnown == isBirthYearKnown)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.interests, _interests)&&const DeepCollectionEquality().equals(other.dislikes, _dislikes)&&const DeepCollectionEquality().equals(other.eventIds, _eventIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,firstName,lastName,dateOfBirth,isBirthYearKnown,description,const DeepCollectionEquality().hash(_interests),const DeepCollectionEquality().hash(_dislikes),const DeepCollectionEquality().hash(_eventIds));
}

@override
String toString() {
    return 'PeopleUpsert(firstName: $firstName, lastName: $lastName, dateOfBirth: $dateOfBirth, isBirthYearKnown: $isBirthYearKnown, description: $description, interests: $interests, dislikes: $dislikes, eventIds: $eventIds)';
}


}

/// @nodoc
abstract mixin class _$PeopleUpsertCopyWith<$Res> implements $PeopleUpsertCopyWith<$Res> {
  factory _$PeopleUpsertCopyWith(_PeopleUpsert value, $Res Function(_PeopleUpsert) _then) = __$PeopleUpsertCopyWithImpl;
@override @useResult
$Res call({
 String firstName, String? lastName, DateTime? dateOfBirth, bool isBirthYearKnown, String? description, List<String> interests, List<String> dislikes, List<int> eventIds
});




}
/// @nodoc
class __$PeopleUpsertCopyWithImpl<$Res>
    implements _$PeopleUpsertCopyWith<$Res> {
  __$PeopleUpsertCopyWithImpl(this._self, this._then);

  final _PeopleUpsert _self;
  final $Res Function(_PeopleUpsert) _then;

/// Create a copy of PeopleUpsert
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? firstName = null,Object? lastName = freezed,Object? dateOfBirth = freezed,Object? isBirthYearKnown = null,Object? description = freezed,Object? interests = null,Object? dislikes = null,Object? eventIds = null,}) {
  return _then(_PeopleUpsert(
firstName: null == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,dateOfBirth: freezed == dateOfBirth ? _self.dateOfBirth : dateOfBirth // ignore: cast_nullable_to_non_nullable
as DateTime?,isBirthYearKnown: null == isBirthYearKnown ? _self.isBirthYearKnown : isBirthYearKnown // ignore: cast_nullable_to_non_nullable
as bool,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,interests: null == interests ? _self._interests : interests // ignore: cast_nullable_to_non_nullable
as List<String>,dislikes: null == dislikes ? _self._dislikes : dislikes // ignore: cast_nullable_to_non_nullable
as List<String>,eventIds: null == eventIds ? _self._eventIds : eventIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
