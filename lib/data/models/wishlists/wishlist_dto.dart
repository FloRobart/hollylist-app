import 'package:freezed_annotation/freezed_annotation.dart';

part 'wishlist_dto.freezed.dart';
part 'wishlist_dto.g.dart';

/// A wishlist of the user, with the secret link that shares it, as sent by the API.
@freezed
abstract class WishlistDto with _$WishlistDto {
  const factory WishlistDto({
    required int id,
    @JsonKey(name: 'wishlist_name') required String? name,
    @JsonKey(name: 'occasion_type') required String? occasionType,
    @JsonKey(name: 'occasion_year') required int? occasionYear,
    @JsonKey(name: 'occasion_date') required String? occasionDate,
    @JsonKey(name: 'share_token') required String? shareToken,
    @JsonKey(name: 'share_expires_on') required String? shareExpiresOn,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'updated_at') required String updatedAt,
  }) = _WishlistDto;

  factory WishlistDto.fromJson(Map<String, dynamic> json) =>
      _$WishlistDtoFromJson(json);
}
