import 'package:freezed_annotation/freezed_annotation.dart';

part 'wishlist_share.freezed.dart';

/// How a wishlist is shared with the relatives of the user.
@freezed
abstract class WishlistShare with _$WishlistShare {
  const factory WishlistShare({
    required int wishlistId,

    /// The token of the secret link, null if the wishlist is not shared.
    required String? token,

    /// The last day on which the link works, null if it never expires.
    required DateTime? expiresOn,
  }) = _WishlistShare;
}
