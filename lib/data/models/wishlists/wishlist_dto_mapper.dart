import 'package:hollylist_app/data/models/wishlists/wishlist_dto.dart';
import 'package:hollylist_app/data/models/wishlists/wishlist_occasion_mapper.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/utils/iso_date.dart';

extension WishlistDtoMapper on WishlistDto {
  Wishlist toDomain() {
    return Wishlist(
      id: id,
      name: name,
      occasion: readWishlistOccasion(
        type: occasionType,
        year: occasionYear,
        date: occasionDate,
      ),
      shareToken: shareToken,
      shareExpiresOn: parseNullableIsoDate(shareExpiresOn),
    );
  }
}
