import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder_dto.freezed.dart';
part 'reminder_dto.g.dart';

/// A reminder, as sent by the API.
@freezed
abstract class ReminderDto with _$ReminderDto {
  const factory ReminderDto({
    @JsonKey(name: 'reminder_date') required String date,
    required String title,
    required String body,
    required String path,
  }) = _ReminderDto;

  factory ReminderDto.fromJson(Map<String, dynamic> json) =>
      _$ReminderDtoFromJson(json);
}
