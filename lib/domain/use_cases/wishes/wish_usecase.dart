import 'package:hollylist_app/data/repositories/wishes/wish_repository.dart';
import 'package:hollylist_app/domain/models/wishes/upsert/wish_upsert.dart';
import 'package:hollylist_app/domain/models/wishes/wish.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishUseCase].
final wishUseCaseProvider = Provider<WishUseCase>((ref) {
  return WishUseCase(repository: ref.read(wishRepositoryProvider));
});

/// Use case of the wishes of the user, of all its wishlists.
class WishUseCase {
  WishUseCase({required this.repository});

  final WishRepository repository;

  /*=====*/
  /* GET */
  /*=====*/
  Future<List<Wish>> getWishes() {
    return repository.getWishes();
  }

  /*======*/
  /* POST */
  /*======*/
  Future<Wish> addWish(int wishlistId, WishUpsert wish) {
    return repository.addWish(wishlistId, wish);
  }

  /*=====*/
  /* PUT */
  /*=====*/
  Future<Wish> updateWish(int id, WishUpsert wish) {
    return repository.updateWish(id, wish);
  }

  /*========*/
  /* DELETE */
  /*========*/
  Future<void> deleteWish(int id) {
    return repository.deleteWish(id);
  }
}
