import 'package:freezed_annotation/freezed_annotation.dart';

part 'wishlist_upsert_dto.freezed.dart';
part 'wishlist_upsert_dto.g.dart';

/// A wishlist, as the API expects it to create it or to change it.
@freezed
abstract class WishlistUpsertDto with _$WishlistUpsertDto {
  const factory WishlistUpsertDto({
    @JsonKey(name: 'wishlist_name') required String? name,
    @JsonKey(name: 'occasion_type') required String? occasionType,
    @JsonKey(name: 'occasion_year') required int? occasionYear,
    @JsonKey(name: 'occasion_date') required String? occasionDate,
  }) = _WishlistUpsertDto;

  factory WishlistUpsertDto.fromJson(Map<String, dynamic> json) =>
      _$WishlistUpsertDtoFromJson(json);
}
