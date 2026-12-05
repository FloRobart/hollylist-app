import 'package:hollylist_app/domain/models/wishlists/wishlist_occasion.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_share.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'wishlist.freezed.dart';

/// A wishlist of the user: for an occasion of a year, such as Christmas 2026, or for the whole
/// year. Each one has its own secret link.
/// Whether a relative has reserved one of its wishes is never known here: the surprise is kept.
@freezed
abstract class Wishlist with _$Wishlist {
  const Wishlist._();

  const factory Wishlist({
    required int id,
    required String? name,

    /// Null for a wishlist for the whole year.
    required WishlistOccasion? occasion,

    /// The token of the secret link, null if the wishlist is not shared.
    required String? shareToken,

    /// The last day on which the link works, null if it never expires.
    required DateTime? shareExpiresOn,
  }) = _Wishlist;

  /// The name the user gave, its occasion such as "Noël 2026", or "Toute l'année".
  String get title => writeWishlistTitle(name: name, occasion: occasion);

  bool get isShared => shareToken != null;

  /// Whether the link was shared, but its last day is over: the relatives cannot open it anymore.
  bool isLinkExpired(DateTime today) {
    final expiresOn = shareExpiresOn;

    return isShared && expiresOn != null && expiresOn.isBefore(today);
  }

  /// The same wishlist, shared as [share] says.
  Wishlist withShare(WishlistShare share) {
    return copyWith(shareToken: share.token, shareExpiresOn: share.expiresOn);
  }
}
