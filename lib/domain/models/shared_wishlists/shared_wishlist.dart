import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_occasion.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_wishlist.freezed.dart';

/// A wishlist opened with the secret link its owner has sent.
@freezed
abstract class SharedWishlist with _$SharedWishlist {
  const SharedWishlist._();

  const factory SharedWishlist({
    /// The pseudo of the owner, when it created the link.
    required String ownerName,

    /// The name the owner gave to the wishlist, if any.
    required String? wishlistName,

    /// Null for a wishlist for the whole year.
    required WishlistOccasion? occasion,
    required List<SharedWish> wishes,
  }) = _SharedWishlist;

  /// Whether the wishlist has a name or an occasion to show: one for the whole year, without name,
  /// is just "the wishlist" of its owner.
  bool get hasTitle => wishlistName != null || occasion != null;

  /// The name of the wishlist, or its occasion such as "Noël 2026".
  String get title =>
      writeWishlistTitle(name: wishlistName, occasion: occasion);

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
