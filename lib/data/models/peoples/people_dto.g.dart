// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'people_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PeopleDto _$PeopleDtoFromJson(Map<String, dynamic> json) => _PeopleDto(
  id: (json['id'] as num).toInt(),
  firstName: json['first_name'] as String,
  lastName: json['last_name'] as String?,
  dateOfBirth: json['date_of_birth'] as String?,
  isBirthYearKnown: json['is_birth_year_known'] as bool,
  description: json['people_description'] as String?,
  interests: (json['interests'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  dislikes: (json['dislikes'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  userId: (json['user_id'] as num).toInt(),
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
);

Map<String, dynamic> _$PeopleDtoToJson(_PeopleDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'date_of_birth': instance.dateOfBirth,
      'is_birth_year_known': instance.isBirthYearKnown,
      'people_description': instance.description,
      'interests': instance.interests,
      'dislikes': instance.dislikes,
      'user_id': instance.userId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
