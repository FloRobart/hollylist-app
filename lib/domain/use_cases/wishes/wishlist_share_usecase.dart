import 'package:hollylist_app/data/repositories/wishlist_share/wishlist_share_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishlistShareUseCase].
final wishlistShareUseCaseProvider = Provider<WishlistShareUseCase>((ref) {
  return WishlistShareUseCase(
    repository: ref.read(wishlistShareRepositoryProvider),
  );
});

/// Use case of the secret link that shares the wishlist of the user with its relatives.
class WishlistShareUseCase {
  WishlistShareUseCase({required this.repository});

  final WishlistShareRepository repository;

  /*=====*/
  /* GET */
  /*=====*/
  Future<String?> getShareToken() {
    return repository.getShareToken();
  }

  /*======*/
  /* POST */
  /*======*/
  /// Creates a new link: the former one, if any, stops working.
  Future<String> createShareToken() {
    return repository.createShareToken();
  }

  /*========*/
  /* DELETE */
  /*========*/
  Future<void> deleteShare() {
    return repository.deleteShare();
  }
}
