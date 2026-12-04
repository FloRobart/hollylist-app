import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_lock_verification_dto.freezed.dart';
part 'app_lock_verification_dto.g.dart';

/// The result of the check of a code, as sent by the API.
@freezed
abstract class AppLockVerificationDto with _$AppLockVerificationDto {
  const factory AppLockVerificationDto({
    required String status,
    @JsonKey(name: 'remaining_attempts') required int remainingAttempts,
    @JsonKey(name: 'retry_after_seconds') required int retryAfterSeconds,
  }) = _AppLockVerificationDto;

  factory AppLockVerificationDto.fromJson(Map<String, dynamic> json) =>
      _$AppLockVerificationDtoFromJson(json);
}
