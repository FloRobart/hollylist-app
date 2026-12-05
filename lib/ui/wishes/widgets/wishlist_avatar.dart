import 'package:hollylist_app/domain/models/wishlists/wishlist_occasion.dart';
import 'package:hollylist_app/ui/core/ui/widgets/icon_avatar.dart';
import 'package:hollylist_app/ui/events/widgets/event_type_icon.dart';
import 'package:flutter/material.dart';

/// The icon of a wishlist for the whole year, which has no occasion.
const IconData allYearWishlistIcon = Icons.all_inclusive;

/// The icon of a wishlist: the one of its occasion, or the one of the whole year.
IconData wishlistIconOf(WishlistOccasion? occasion) {
  return occasion?.type.icon ?? allYearWishlistIcon;
}

/// The icon of a wishlist in a colored disc.
class WishlistAvatar extends StatelessWidget {
  const WishlistAvatar({super.key, required this.occasion, this.radius = 22});

  /// Null for a wishlist for the whole year.
  final WishlistOccasion? occasion;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return IconAvatar(icon: wishlistIconOf(occasion), radius: radius);
  }
}
