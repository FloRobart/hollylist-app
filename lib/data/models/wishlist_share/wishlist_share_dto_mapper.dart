import 'package:hollylist_app/data/models/wishlist_share/wishlist_share_dto.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_share.dart';
import 'package:hollylist_app/utils/iso_date.dart';

extension WishlistShareDtoMapper on WishlistShareDto {
  WishlistShare toDomain() {
    return WishlistShare(
      wishlistId: wishlistId,
      token: shareToken,
      expiresOn: parseNullableIsoDate(expiresOn),
    );
  }
}
