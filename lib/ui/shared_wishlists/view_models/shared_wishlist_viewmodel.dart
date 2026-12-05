import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wishlist.dart';
import 'package:hollylist_app/domain/use_cases/shared_wishlists/shared_wishlist_usecase.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the wishlist shared with a secret link, from the token of the link.
final sharedWishlistViewModelProvider = AsyncNotifierProvider.autoDispose
    .family<SharedWishlistViewModel, SharedWishlist, String>(
      SharedWishlistViewModel.new,

      /* A link that no longer works will not work a second later: the page says it at once */
      retry: _neverRetry,
    );

Duration? _neverRetry(int retryCount, Object error) => null;

/// View model of a wishlist opened by a relative of its owner, with the secret link.
class SharedWishlistViewModel extends AsyncNotifier<SharedWishlist> {
  SharedWishlistViewModel(this.shareToken);

  final String shareToken;

  SharedWishlistUseCase get _useCase => ref.read(sharedWishlistUseCaseProvider);

  @override
  Future<SharedWishlist> build() {
    return _useCase.getSharedWishlist(shareToken);
  }

  /// Loads the wishlist again, keeping the former one on the screen meanwhile.
  Future<void> refresh() async {
    final sharedWishlist = await _useCase.getSharedWishlist(shareToken);
    state = AsyncData(sharedWishlist);
  }

  /// Reserves a wish from this device. [reservedBy] is the name the relative gave, if any.
  Future<void> reserve(int wishId, {required String? reservedBy}) async {
    final reservedWish = await _useCase.reserveWish(
      shareToken,
      wishId,
      reservedBy: reservedBy,
    );
    _replaceWish(reservedWish);
  }

  /// Cancels a reservation made from this device.
  Future<void> cancelReservation(int wishId) async {
    final freedWish = await _useCase.cancelReservation(shareToken, wishId);
    _replaceWish(freedWish);
  }

  void _replaceWish(SharedWish changedWish) {
    final sharedWishlist = state.value;
    if (sharedWishlist == null) return;

    state = AsyncData(sharedWishlist.withWish(changedWish));
  }
}

/// Whether the shared wishlist is one of the logged in user, who must never see the reservations
/// of its relatives. Loading as long as the session, or the links of the user, are not known: the
/// reservations must not appear, even for a moment.
final isOwnWishlistProvider = Provider.autoDispose
    .family<AsyncValue<bool>, String>((ref, shareToken) {
      final authStatus = ref.watch(authNotifierProvider);
      if (authStatus == AuthStatus.unknown) return const AsyncLoading();
      if (authStatus == AuthStatus.unauthenticated) {
        return const AsyncData(false);
      }

      final ownWishlistsAsync = ref.watch(wishlistViewModelProvider);
      if (!ownWishlistsAsync.hasValue && ownWishlistsAsync.isLoading) {
        return const AsyncLoading();
      }

      final ownWishlists = ownWishlistsAsync.value ?? [];
      return AsyncData(
        ownWishlists.any((wishlist) => wishlist.shareToken == shareToken),
      );
    });
