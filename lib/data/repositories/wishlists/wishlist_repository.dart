import 'package:hollylist_app/data/repositories/wishlists/wishlist_repository_impl.dart';
import 'package:hollylist_app/data/repositories/wishlists/wishlist_repository_remote.dart';
import 'package:hollylist_app/data/services/api/wishlists/wishlist_api_client.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishlistRepository].
final wishlistRepositoryProvider = Provider<WishlistRepository>((ref) {
  final remote = WishlistRepositoryRemote(
    wishlistApiClient: ref.read(wishlistApiClientProvider),
  );

  return WishlistRepositoryImpl(remote: remote);
});

/// Repository interface for the wishlists of the user.
abstract class WishlistRepository {
  Future<List<Wishlist>> getWishlists();
  Future<Wishlist> addWishlist(WishlistUpsert wishlist);
  Future<Wishlist> updateWishlist(int id, WishlistUpsert wishlist);
  Future<void> deleteWishlist(int id);
}
