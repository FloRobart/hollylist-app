import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_dto.freezed.dart';
part 'event_dto.g.dart';

/// An event, as sent by the API.
@freezed
abstract class EventDto with _$EventDto {
  const factory EventDto({
    required int id,
    @JsonKey(name: 'event_type') required String type,
    @JsonKey(name: 'event_name') required String? name,
    @JsonKey(name: 'event_description') required String? description,
    @JsonKey(name: 'event_date') required String? date,
    @JsonKey(name: 'is_yearly') required bool isYearly,
    @JsonKey(name: 'next_date') required String? nextDate,
    required List<EventParticipantDto> participants,
  }) = _EventDto;

  factory EventDto.fromJson(Map<String, dynamic> json) =>
      _$EventDtoFromJson(json);
}

/// A person concerned by an event, as sent by the API.
@freezed
abstract class EventParticipantDto with _$EventParticipantDto {
  const factory EventParticipantDto({
    @JsonKey(name: 'people_id') required int peopleId,
    @JsonKey(name: 'next_date') required String? nextDate,
  }) = _EventParticipantDto;

  factory EventParticipantDto.fromJson(Map<String, dynamic> json) =>
      _$EventParticipantDtoFromJson(json);
}
