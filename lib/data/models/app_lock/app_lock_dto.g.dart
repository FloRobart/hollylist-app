// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_lock_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppLockDto _$AppLockDtoFromJson(Map<String, dynamic> json) => _AppLockDto(
  isCodeSet: json['is_code_set'] as bool,
  isWithoutCode: json['is_without_code'] as bool? ?? false,
);

Map<String, dynamic> _$AppLockDtoToJson(_AppLockDto instance) =>
    <String, dynamic>{
      'is_code_set': instance.isCodeSet,
      'is_without_code': instance.isWithoutCode,
    };
