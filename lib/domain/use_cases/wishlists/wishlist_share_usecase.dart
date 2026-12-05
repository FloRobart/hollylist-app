import 'package:hollylist_app/data/repositories/wishlist_share/wishlist_share_repository.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_share.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishlistShareUseCase].
final wishlistShareUseCaseProvider = Provider<WishlistShareUseCase>((ref) {
  return WishlistShareUseCase(
    repository: ref.read(wishlistShareRepositoryProvider),
  );
});

/// Use case of the secret link that shares a wishlist of the user with its relatives.
class WishlistShareUseCase {
  WishlistShareUseCase({required this.repository});

  final WishlistShareRepository repository;

  /*======*/
  /* POST */
  /*======*/
  /// Creates a new link: the former one, if any, stops working.
  Future<WishlistShare> createShare(int wishlistId, {DateTime? expiresOn}) {
    return repository.createShare(wishlistId, expiresOn: expiresOn);
  }

  /*=====*/
  /* PUT */
  /*=====*/
  /// Changes the last day of the link, which stays the same.
  Future<WishlistShare> updateShareExpiry(
    int wishlistId, {
    DateTime? expiresOn,
  }) {
    return repository.updateShareExpiry(wishlistId, expiresOn: expiresOn);
  }

  /*========*/
  /* DELETE */
  /*========*/
  Future<void> deleteShare(int wishlistId) {
    return repository.deleteShare(wishlistId);
  }
}
