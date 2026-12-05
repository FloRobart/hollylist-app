import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/domain/models/wishes/upsert/wish_upsert.dart';
import 'package:hollylist_app/domain/models/wishes/wish.dart';
import 'package:hollylist_app/domain/use_cases/wishes/wish_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the wishes of the user, of all its wishlists.
final wishViewModelProvider = AsyncNotifierProvider<WishViewModel, List<Wish>>(
  WishViewModel.new,
);

/// View model of the wishes of the user, of all its wishlists.
class WishViewModel extends AsyncNotifier<List<Wish>> {
  WishUseCase get _useCase => ref.read(wishUseCaseProvider);

  List<Wish> get _currentWishes => state.value ?? <Wish>[];

  @override
  Future<List<Wish>> build() async {
    /* Rebuilt at each login and logout: the wishes of a user never stay after its session */
    final authStatus = ref.watch(authNotifierProvider);
    if (authStatus != AuthStatus.authenticated) return <Wish>[];

    return _useCase.getWishes();
  }

  /// Loads the list again, keeping the former one on the screen meanwhile.
  /// After a failure, the error is thrown and the former list stays on the screen.
  Future<void> refresh() async {
    final wishes = await _useCase.getWishes();
    state = AsyncData(wishes);
  }

  /// Creates a wish in a wishlist on the server, then adds it to the others.
  Future<Wish> addWish(int wishlistId, WishUpsert wish) async {
    final createdWish = await _useCase.addWish(wishlistId, wish);
    state = AsyncData([..._currentWishes, createdWish]);
    return createdWish;
  }

  /// Changes a wish on the server, then replaces it in the list.
  Future<void> editWish(int id, WishUpsert wish) async {
    final updatedWish = await _useCase.updateWish(id, wish);
    state = AsyncData(
      _currentWishes
          .map((current) => current.id == id ? updatedWish : current)
          .toList(),
    );
  }

  /// Deletes a wish on the server, then removes it from the list.
  Future<void> deleteWish(int id) async {
    await _useCase.deleteWish(id);
    state = AsyncData(_currentWishes.where((wish) => wish.id != id).toList());
  }

  /// Forgets the wishes of a deleted wishlist: the server has deleted them with it.
  void forgetWishesOf(int wishlistId) {
    state = AsyncData(
      _currentWishes.where((wish) => wish.wishlistId != wishlistId).toList(),
    );
  }
}
