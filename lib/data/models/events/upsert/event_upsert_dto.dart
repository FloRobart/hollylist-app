import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_upsert_dto.freezed.dart';
part 'event_upsert_dto.g.dart';

/// An event, as the API expects it to create it or to change it.
@freezed
abstract class EventUpsertDto with _$EventUpsertDto {
  const factory EventUpsertDto({
    @JsonKey(name: 'event_type') required String type,
    @JsonKey(name: 'event_name') required String? name,
    @JsonKey(name: 'event_description') required String? description,
    @JsonKey(name: 'event_date') required String? date,
    @JsonKey(name: 'is_yearly') required bool isYearly,
    @JsonKey(name: 'people_ids') required List<int> peopleIds,
  }) = _EventUpsertDto;

  factory EventUpsertDto.fromJson(Map<String, dynamic> json) =>
      _$EventUpsertDtoFromJson(json);
}
