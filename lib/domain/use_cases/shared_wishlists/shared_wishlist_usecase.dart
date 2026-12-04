import 'package:hollylist_app/data/repositories/shared_wishlists/shared_wishlist_repository.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wishlist.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [SharedWishlistUseCase].
final sharedWishlistUseCaseProvider = Provider<SharedWishlistUseCase>((ref) {
  return SharedWishlistUseCase(
    repository: ref.read(sharedWishlistRepositoryProvider),
  );
});

/// Use case of a wishlist opened by a relative of its owner, with the secret link.
class SharedWishlistUseCase {
  SharedWishlistUseCase({required this.repository});

  final SharedWishlistRepository repository;

  /*=====*/
  /* GET */
  /*=====*/
  Future<SharedWishlist> getSharedWishlist(String shareToken) {
    return repository.getSharedWishlist(shareToken);
  }

  /*======*/
  /* POST */
  /*======*/
  Future<SharedWish> reserveWish(
    String shareToken,
    int wishId, {
    required String? reservedBy,
  }) {
    return repository.reserveWish(shareToken, wishId, reservedBy: reservedBy);
  }

  /*========*/
  /* DELETE */
  /*========*/
  Future<SharedWish> cancelReservation(String shareToken, int wishId) {
    return repository.cancelReservation(shareToken, wishId);
  }
}
