import 'package:hollylist_app/data/models/shared_wishlists/shared_wishlist_dto_mapper.dart';
import 'package:hollylist_app/data/repositories/shared_wishlists/shared_wishlist_repository.dart';
import 'package:hollylist_app/data/repositories/shared_wishlists/shared_wishlist_repository_remote.dart';
import 'package:hollylist_app/data/services/storage/reservation_key_storage.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wishlist.dart';

/// Converts the shared wishlists between the format of the API and the one of the application,
/// and keeps on the device the keys of the reservations it makes.
class SharedWishlistRepositoryImpl implements SharedWishlistRepository {
  const SharedWishlistRepositoryImpl({
    required this.remote,
    required this.reservationKeyStorage,
  });

  final SharedWishlistRepositoryRemote remote;
  final ReservationKeyStorage reservationKeyStorage;

  @override
  Future<SharedWishlist> getSharedWishlist(String shareToken) async {
    final sharedWishlistDto = await remote.getSharedWishlist(shareToken);

    /* The keys of the reservations that no longer exist are of no use anymore */
    final reservedWishIds = {
      for (final wish in sharedWishlistDto.wishes)
        if (wish.isReserved) wish.id,
    };
    await reservationKeyStorage.keepOnlyKeysOf(shareToken, reservedWishIds);

    final reservationKeys = await reservationKeyStorage.readKeys(shareToken);
    return sharedWishlistDto.toDomain(
      wishIdsReservedByMe: reservationKeys.keys.toSet(),
    );
  }

  @override
  Future<SharedWish> reserveWish(
    String shareToken,
    int wishId, {
    required String? reservedBy,
  }) async {
    final reservationDto = await remote.reserveWish(
      shareToken,
      wishId,
      reservedBy: reservedBy,
    );
    await reservationKeyStorage.saveKey(
      shareToken,
      wishId,
      reservationDto.reservationKey,
    );

    return reservationDto.wish.toDomain(isReservedByMe: true);
  }

  @override
  Future<SharedWish> cancelReservation(String shareToken, int wishId) async {
    final reservationKeys = await reservationKeyStorage.readKeys(shareToken);
    final reservationKey = reservationKeys[wishId];
    if (reservationKey == null) {
      throw StateError('This wish was not reserved from this device');
    }

    final wishDto = await remote.cancelReservation(
      shareToken,
      wishId,
      reservationKey: reservationKey,
    );
    await reservationKeyStorage.removeKey(shareToken, wishId);

    return wishDto.toDomain(isReservedByMe: false);
  }
}
