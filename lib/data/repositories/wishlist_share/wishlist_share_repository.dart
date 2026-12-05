import 'package:hollylist_app/data/repositories/wishlist_share/wishlist_share_repository_impl.dart';
import 'package:hollylist_app/data/repositories/wishlist_share/wishlist_share_repository_remote.dart';
import 'package:hollylist_app/data/services/api/wishlist_share/wishlist_share_api_client.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_share.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishlistShareRepository].
final wishlistShareRepositoryProvider = Provider<WishlistShareRepository>((
  ref,
) {
  final remote = WishlistShareRepositoryRemote(
    wishlistShareApiClient: ref.read(wishlistShareApiClientProvider),
  );

  return WishlistShareRepositoryImpl(remote: remote);
});

/// Repository interface for the secret link of each wishlist of the user.
abstract class WishlistShareRepository {
  /// Creates a new link, which replaces the former one. [expiresOn] is its last day, null if it
  /// never expires.
  Future<WishlistShare> createShare(int wishlistId, {DateTime? expiresOn});

  /// Changes the last day of the link: the relatives keep the same link.
  Future<WishlistShare> updateShareExpiry(
    int wishlistId, {
    DateTime? expiresOn,
  });

  /// Stops sharing the wishlist.
  Future<void> deleteShare(int wishlistId);
}
