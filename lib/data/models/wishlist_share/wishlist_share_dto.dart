import 'package:freezed_annotation/freezed_annotation.dart';

part 'wishlist_share_dto.freezed.dart';
part 'wishlist_share_dto.g.dart';

/// How a wishlist is shared, as sent by the API after a change of its link.
@freezed
abstract class WishlistShareDto with _$WishlistShareDto {
  const factory WishlistShareDto({
    @JsonKey(name: 'wishlist_id') required int wishlistId,
    @JsonKey(name: 'share_token') required String? shareToken,
    @JsonKey(name: 'expires_on') required String? expiresOn,
  }) = _WishlistShareDto;

  factory WishlistShareDto.fromJson(Map<String, dynamic> json) =>
      _$WishlistShareDtoFromJson(json);
}
