// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_upsert_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventUpsertDto _$EventUpsertDtoFromJson(Map<String, dynamic> json) =>
    _EventUpsertDto(
      type: json['event_type'] as String,
      name: json['event_name'] as String?,
      description: json['event_description'] as String?,
      date: json['event_date'] as String?,
      isYearly: json['is_yearly'] as bool,
      peopleIds: (json['people_ids'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$EventUpsertDtoToJson(_EventUpsertDto instance) =>
    <String, dynamic>{
      'event_type': instance.type,
      'event_name': instance.name,
      'event_description': instance.description,
      'event_date': instance.date,
      'is_yearly': instance.isYearly,
      'people_ids': instance.peopleIds,
    };
