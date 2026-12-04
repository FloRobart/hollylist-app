import 'package:freezed_annotation/freezed_annotation.dart';

part 'gift_dto.freezed.dart';
part 'gift_dto.g.dart';

/// A gift, as sent by the API.
@freezed
abstract class GiftDto with _$GiftDto {
  const factory GiftDto({
    required int id,
    @JsonKey(name: 'gift_name') required String name,
    @JsonKey(name: 'gift_description') required String? description,
    @JsonKey(name: 'gift_year') required int? year,
    required double price,
    required String? link,
    @JsonKey(name: 'is_purchased') required bool isPurchased,
    @JsonKey(name: 'purchase_date') required String? purchaseDate,
    @JsonKey(name: 'people_id') required int peopleId,
    @JsonKey(name: 'event_id') required int? eventId,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'updated_at') required String updatedAt,
  }) = _GiftDto;

  factory GiftDto.fromJson(Map<String, dynamic> json) =>
      _$GiftDtoFromJson(json);
}
