import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_share.dart';
import 'package:hollylist_app/domain/use_cases/wishlists/wishlist_share_usecase.dart';
import 'package:hollylist_app/domain/use_cases/wishlists/wishlist_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the wishlists of the user, with the secret link of each one.
final wishlistViewModelProvider =
    AsyncNotifierProvider<WishlistViewModel, List<Wishlist>>(
      WishlistViewModel.new,
    );

/// View model of the wishlists of the user, and of the links that share them.
class WishlistViewModel extends AsyncNotifier<List<Wishlist>> {
  WishlistUseCase get _useCase => ref.read(wishlistUseCaseProvider);

  WishlistShareUseCase get _shareUseCase =>
      ref.read(wishlistShareUseCaseProvider);

  List<Wishlist> get _currentWishlists => state.value ?? <Wishlist>[];

  @override
  Future<List<Wishlist>> build() async {
    /* Rebuilt at each login and logout: the wishlists of a user never stay after its session */
    final authStatus = ref.watch(authNotifierProvider);
    if (authStatus != AuthStatus.authenticated) return <Wishlist>[];

    return _useCase.getWishlists();
  }

  /// Loads the wishlists again, keeping the former ones on the screen meanwhile.
  /// After a failure, the error is thrown and the former wishlists stay on the screen.
  Future<void> refresh() async {
    final wishlists = await _useCase.getWishlists();
    state = AsyncData(wishlists);
  }

  /// Creates a wishlist on the server, then adds it to the others.
  Future<Wishlist> addWishlist(WishlistUpsert wishlist) async {
    final createdWishlist = await _useCase.addWishlist(wishlist);
    state = AsyncData([..._currentWishlists, createdWishlist]);
    return createdWishlist;
  }

  /// Changes a wishlist on the server, then replaces it.
  Future<void> editWishlist(int id, WishlistUpsert wishlist) async {
    final updatedWishlist = await _useCase.updateWishlist(id, wishlist);
    _replaceWishlist(updatedWishlist);
  }

  /// Deletes a wishlist on the server, with its wishes and its link, then removes it.
  Future<void> deleteWishlist(int id) async {
    await _useCase.deleteWishlist(id);
    state = AsyncData(
      _currentWishlists.where((wishlist) => wishlist.id != id).toList(),
    );
  }

  /// Creates a new link to a wishlist. The former one, if any, stops working.
  /// [expiresOn] is its last day, null if it never expires.
  /// Returns the token of the new link, null if the server gave none.
  Future<String?> createLink(int wishlistId, {DateTime? expiresOn}) async {
    final share = await _shareUseCase.createShare(
      wishlistId,
      expiresOn: expiresOn,
    );
    _applyShare(share);
    return share.token;
  }

  /// Changes the last day of the link of a wishlist, which stays the same.
  Future<void> changeLinkExpiry(int wishlistId, {DateTime? expiresOn}) async {
    final share = await _shareUseCase.updateShareExpiry(
      wishlistId,
      expiresOn: expiresOn,
    );
    _applyShare(share);
  }

  /// Stops sharing a wishlist: its link stops working.
  Future<void> stopSharing(int wishlistId) async {
    await _shareUseCase.deleteShare(wishlistId);
    _applyShare(
      WishlistShare(wishlistId: wishlistId, token: null, expiresOn: null),
    );
  }

  void _applyShare(WishlistShare share) {
    final wishlist = _currentWishlists
        .where((current) => current.id == share.wishlistId)
        .firstOrNull;
    if (wishlist == null) return;

    _replaceWishlist(wishlist.withShare(share));
  }

  void _replaceWishlist(Wishlist changedWishlist) {
    state = AsyncData([
      for (final wishlist in _currentWishlists)
        wishlist.id == changedWishlist.id ? changedWishlist : wishlist,
    ]);
  }
}
