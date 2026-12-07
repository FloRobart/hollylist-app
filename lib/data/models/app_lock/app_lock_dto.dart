import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_lock_dto.freezed.dart';
part 'app_lock_dto.g.dart';

/// The state of the lock, as sent by the API.
@freezed
abstract class AppLockDto with _$AppLockDto {
  const factory AppLockDto({
    @JsonKey(name: 'is_code_set') required bool isCodeSet,

    /// Missing from the answers of an API older than the choice to have no code.
    @JsonKey(name: 'is_without_code') @Default(false) bool isWithoutCode,
  }) = _AppLockDto;

  factory AppLockDto.fromJson(Map<String, dynamic> json) =>
      _$AppLockDtoFromJson(json);
}
