// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventDto _$EventDtoFromJson(Map<String, dynamic> json) => _EventDto(
  id: (json['id'] as num).toInt(),
  type: json['event_type'] as String,
  name: json['event_name'] as String?,
  description: json['event_description'] as String?,
  date: json['event_date'] as String?,
  isYearly: json['is_yearly'] as bool,
  nextDate: json['next_date'] as String?,
  participants: (json['participants'] as List<dynamic>)
      .map((e) => EventParticipantDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$EventDtoToJson(_EventDto instance) => <String, dynamic>{
  'id': instance.id,
  'event_type': instance.type,
  'event_name': instance.name,
  'event_description': instance.description,
  'event_date': instance.date,
  'is_yearly': instance.isYearly,
  'next_date': instance.nextDate,
  'participants': instance.participants,
};

_EventParticipantDto _$EventParticipantDtoFromJson(Map<String, dynamic> json) =>
    _EventParticipantDto(
      peopleId: (json['people_id'] as num).toInt(),
      nextDate: json['next_date'] as String?,
    );

Map<String, dynamic> _$EventParticipantDtoToJson(
  _EventParticipantDto instance,
) => <String, dynamic>{
  'people_id': instance.peopleId,
  'next_date': instance.nextDate,
};
