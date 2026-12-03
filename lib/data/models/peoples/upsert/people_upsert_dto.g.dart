// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'people_upsert_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PeopleUpsertDto _$PeopleUpsertDtoFromJson(Map<String, dynamic> json) =>
    _PeopleUpsertDto(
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
      eventIds: (json['event_ids'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$PeopleUpsertDtoToJson(_PeopleUpsertDto instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'date_of_birth': instance.dateOfBirth,
      'is_birth_year_known': instance.isBirthYearKnown,
      'people_description': instance.description,
      'interests': instance.interests,
      'dislikes': instance.dislikes,
      'event_ids': instance.eventIds,
    };
