import 'package:hollylist_app/data/models/shared_wishlists/shared_wish_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_wishlist_dto.freezed.dart';
part 'shared_wishlist_dto.g.dart';

/// A shared wishlist, as the API sends it to the relatives.
@freezed
abstract class SharedWishlistDto with _$SharedWishlistDto {
  const factory SharedWishlistDto({
    @JsonKey(name: 'owner_name') required String ownerName,
    @JsonKey(name: 'wishlist_name') required String? wishlistName,
    @JsonKey(name: 'occasion_type') required String? occasionType,
    @JsonKey(name: 'occasion_year') required int? occasionYear,
    @JsonKey(name: 'occasion_date') required String? occasionDate,
    required List<SharedWishDto> wishes,
  }) = _SharedWishlistDto;

  factory SharedWishlistDto.fromJson(Map<String, dynamic> json) =>
      _$SharedWishlistDtoFromJson(json);
}
