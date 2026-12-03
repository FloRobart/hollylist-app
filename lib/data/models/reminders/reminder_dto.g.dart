// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reminder_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReminderDto _$ReminderDtoFromJson(Map<String, dynamic> json) => _ReminderDto(
  date: json['reminder_date'] as String,
  title: json['title'] as String,
  body: json['body'] as String,
  path: json['path'] as String,
);

Map<String, dynamic> _$ReminderDtoToJson(_ReminderDto instance) =>
    <String, dynamic>{
      'reminder_date': instance.date,
      'title': instance.title,
      'body': instance.body,
      'path': instance.path,
    };
