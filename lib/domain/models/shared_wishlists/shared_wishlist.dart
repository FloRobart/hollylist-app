import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_wishlist.freezed.dart';

/// A wishlist opened with the secret link its owner has sent.
@freezed
abstract class SharedWishlist with _$SharedWishlist {
  const SharedWishlist._();

  const factory SharedWishlist({
    /// The pseudo of the owner, when it created the link.
    required String ownerName,
    required List<SharedWish> wishes,
  }) = _SharedWishlist;

  /// The same wishlist, with one of its wishes replaced by its new state.
  SharedWishlist withWish(SharedWish changedWish) {
    return copyWith(
      wishes: [
        for (final wish in wishes)
          wish.id == changedWish.id ? changedWish : wish,
      ],
    );
  }
}
