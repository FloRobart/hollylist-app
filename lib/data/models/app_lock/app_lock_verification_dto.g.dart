// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_lock_verification_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppLockVerificationDto _$AppLockVerificationDtoFromJson(
  Map<String, dynamic> json,
) => _AppLockVerificationDto(
  status: json['status'] as String,
  remainingAttempts: (json['remaining_attempts'] as num).toInt(),
  retryAfterSeconds: (json['retry_after_seconds'] as num).toInt(),
);

Map<String, dynamic> _$AppLockVerificationDtoToJson(
  _AppLockVerificationDto instance,
) => <String, dynamic>{
  'status': instance.status,
  'remaining_attempts': instance.remainingAttempts,
  'retry_after_seconds': instance.retryAfterSeconds,
};
