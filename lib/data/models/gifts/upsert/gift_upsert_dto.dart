import 'package:freezed_annotation/freezed_annotation.dart';

part 'gift_upsert_dto.freezed.dart';
part 'gift_upsert_dto.g.dart';

/// A gift, as the API expects it to create it or to change it.
@freezed
abstract class GiftUpsertDto with _$GiftUpsertDto {
  const factory GiftUpsertDto({
    @JsonKey(name: 'gift_name') required String name,
    @JsonKey(name: 'gift_description') required String? description,
    @JsonKey(name: 'gift_year') required int? year,
    required double price,
    required String? link,
    @JsonKey(name: 'is_purchased') required bool isPurchased,
    @JsonKey(name: 'purchase_date') required String? purchaseDate,
    @JsonKey(name: 'people_id') required int peopleId,
    @JsonKey(name: 'event_id') required int? eventId,
  }) = _GiftUpsertDto;

  factory GiftUpsertDto.fromJson(Map<String, dynamic> json) =>
      _$GiftUpsertDtoFromJson(json);
}
