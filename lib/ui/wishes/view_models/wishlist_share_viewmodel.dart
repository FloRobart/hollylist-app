import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/domain/use_cases/wishes/wishlist_share_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the token of the secret link that shares the wishlist of the user, null if it is not shared.
final wishlistShareViewModelProvider =
    AsyncNotifierProvider<WishlistShareViewModel, String?>(
      WishlistShareViewModel.new,
    );

/// View model of the secret link that shares the wishlist of the user.
class WishlistShareViewModel extends AsyncNotifier<String?> {
  WishlistShareUseCase get _useCase => ref.read(wishlistShareUseCaseProvider);

  @override
  Future<String?> build() async {
    /* Rebuilt at each login and logout: the link of a user never stays after its session */
    final authStatus = ref.watch(authNotifierProvider);
    if (authStatus != AuthStatus.authenticated) return null;

    return _useCase.getShareToken();
  }

  /// Loads the link again, keeping the former one on the screen meanwhile.
  Future<void> refresh() async {
    final shareToken = await _useCase.getShareToken();
    state = AsyncData(shareToken);
  }

  /// Creates a new link. The former one, if any, stops working.
  Future<void> createLink() async {
    final shareToken = await _useCase.createShareToken();
    state = AsyncData(shareToken);
  }

  /// Stops sharing the wishlist: the link stops working.
  Future<void> stopSharing() async {
    await _useCase.deleteShare();
    state = const AsyncData(null);
  }
}
