import 'package:hollylist_app/data/repositories/wishlists/wishlist_repository.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishlistUseCase].
final wishlistUseCaseProvider = Provider<WishlistUseCase>((ref) {
  return WishlistUseCase(repository: ref.read(wishlistRepositoryProvider));
});

/// Use case of the wishlists of the user.
class WishlistUseCase {
  WishlistUseCase({required this.repository});

  final WishlistRepository repository;

  /*=====*/
  /* GET */
  /*=====*/
  Future<List<Wishlist>> getWishlists() {
    return repository.getWishlists();
  }

  /*======*/
  /* POST */
  /*======*/
  Future<Wishlist> addWishlist(WishlistUpsert wishlist) {
    return repository.addWishlist(wishlist);
  }

  /*=====*/
  /* PUT */
  /*=====*/
  /// Moving the wishlist to another year deletes the reservations of the relatives.
  Future<Wishlist> updateWishlist(int id, WishlistUpsert wishlist) {
    return repository.updateWishlist(id, wishlist);
  }

  /*========*/
  /* DELETE */
  /*========*/
  /// Deletes the wishlist, with its wishes and its link.
  Future<void> deleteWishlist(int id) {
    return repository.deleteWishlist(id);
  }
}
