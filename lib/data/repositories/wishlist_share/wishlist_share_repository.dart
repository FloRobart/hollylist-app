import 'package:hollylist_app/data/repositories/wishlist_share/wishlist_share_repository_remote.dart';
import 'package:hollylist_app/data/services/api/wishlist_share/wishlist_share_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishlistShareRepository].
final wishlistShareRepositoryProvider = Provider<WishlistShareRepository>((
  ref,
) {
  return WishlistShareRepositoryRemote(
    wishlistShareApiClient: ref.read(wishlistShareApiClientProvider),
  );
});

/// Repository interface for the secret link that shares the wishlist of the user.
abstract class WishlistShareRepository {
  /// The token of the link, or null if the wishlist is not shared.
  Future<String?> getShareToken();

  /// Creates a new link, which replaces the former one. Returns the token of the new link.
  Future<String> createShareToken();

  /// Stops sharing the wishlist.
  Future<void> deleteShare();
}
