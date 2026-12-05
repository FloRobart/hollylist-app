import 'package:hollylist_app/data/models/wishlist_share/wishlist_share_dto.dart';
import 'package:hollylist_app/data/services/api/wishlist_share/wishlist_share_api_client.dart';

class WishlistShareRepositoryRemote {
  const WishlistShareRepositoryRemote({required this.wishlistShareApiClient});

  final WishlistShareApiClient wishlistShareApiClient;

  /// Creates a new link to a wishlist with the API.
  Future<WishlistShareDto> createShare(
    int wishlistId, {
    required String? expiresOn,
  }) async {
    final share = await wishlistShareApiClient.createShare(
      wishlistId,
      expiresOn: expiresOn,
    );
    return WishlistShareDto.fromJson(share);
  }

  /// Changes the last day of the link of a wishlist with the API.
  Future<WishlistShareDto> updateShareExpiry(
    int wishlistId, {
    required String? expiresOn,
  }) async {
    final share = await wishlistShareApiClient.updateShareExpiry(
      wishlistId,
      expiresOn: expiresOn,
    );
    return WishlistShareDto.fromJson(share);
  }

  /// Stops sharing a wishlist with the API.
  Future<void> deleteShare(int wishlistId) {
    return wishlistShareApiClient.deleteShare(wishlistId);
  }
}
