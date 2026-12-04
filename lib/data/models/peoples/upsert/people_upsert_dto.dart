import 'package:freezed_annotation/freezed_annotation.dart';

part 'people_upsert_dto.freezed.dart';
part 'people_upsert_dto.g.dart';

/// A person, as the API expects it to create it or to change it.
@freezed
abstract class PeopleUpsertDto with _$PeopleUpsertDto {
  const factory PeopleUpsertDto({
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String? lastName,
    @JsonKey(name: 'date_of_birth') required String? dateOfBirth,
    @JsonKey(name: 'is_birth_year_known') required bool isBirthYearKnown,
    @JsonKey(name: 'people_description') required String? description,
    required List<String> interests,
    required List<String> dislikes,
    @JsonKey(name: 'event_ids') required List<int> eventIds,
  }) = _PeopleUpsertDto;

  factory PeopleUpsertDto.fromJson(Map<String, dynamic> json) =>
      _$PeopleUpsertDtoFromJson(json);
}
