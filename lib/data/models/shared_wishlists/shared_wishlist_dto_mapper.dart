import 'package:hollylist_app/data/models/shared_wishlists/shared_wish_dto.dart';
import 'package:hollylist_app/data/models/shared_wishlists/shared_wishlist_dto.dart';
import 'package:hollylist_app/data/models/wishlists/wishlist_occasion_mapper.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wishlist.dart';

extension SharedWishlistDtoMapper on SharedWishlistDto {
  /// [wishIdsReservedByMe] are the wishes reserved from this device.
  SharedWishlist toDomain({required Set<int> wishIdsReservedByMe}) {
    return SharedWishlist(
      ownerName: ownerName,
      wishlistName: wishlistName,
      occasion: readWishlistOccasion(
        type: occasionType,
        year: occasionYear,
        date: occasionDate,
      ),
      wishes: [
        for (final wish in wishes)
          wish.toDomain(
            isReservedByMe:
                wish.isReserved && wishIdsReservedByMe.contains(wish.id),
          ),
      ],
    );
  }
}

extension SharedWishDtoMapper on SharedWishDto {
  SharedWish toDomain({required bool isReservedByMe}) {
    return SharedWish(
      id: id,
      name: name,
      description: description,
      price: price,
      link: link,
      isReserved: isReserved,
      reservedBy: reservedBy,
      isReservedByMe: isReservedByMe,
    );
  }
}
