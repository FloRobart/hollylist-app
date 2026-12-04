import 'package:hollylist_app/data/repositories/wishlist_share/wishlist_share_repository.dart';
import 'package:hollylist_app/data/services/api/wishlist_share/wishlist_share_api_client.dart';

/// The secret link only lives on the server: the token needs no conversion.
class WishlistShareRepositoryRemote implements WishlistShareRepository {
  const WishlistShareRepositoryRemote({required this.wishlistShareApiClient});

  final WishlistShareApiClient wishlistShareApiClient;

  @override
  Future<String?> getShareToken() {
    return wishlistShareApiClient.getShareToken();
  }

  @override
  Future<String> createShareToken() {
    return wishlistShareApiClient.createShareToken();
  }

  @override
  Future<void> deleteShare() {
    return wishlistShareApiClient.deleteShare();
  }
}
