import 'package:hollylist_app/data/models/shared_wishlists/reservation_dto.dart';
import 'package:hollylist_app/data/models/shared_wishlists/shared_wish_dto.dart';
import 'package:hollylist_app/data/models/shared_wishlists/shared_wishlist_dto.dart';
import 'package:hollylist_app/data/services/api/shared_wishlists/shared_wishlist_api_client.dart';

class SharedWishlistRepositoryRemote {
  const SharedWishlistRepositoryRemote({required this.sharedWishlistApiClient});

  final SharedWishlistApiClient sharedWishlistApiClient;

  /// Gets a shared wishlist from the API.
  Future<SharedWishlistDto> getSharedWishlist(String shareToken) async {
    final sharedWishlist = await sharedWishlistApiClient.getSharedWishlist(
      shareToken,
    );
    return SharedWishlistDto.fromJson(sharedWishlist);
  }

  /// Reserves a wish with the API.
  Future<ReservationDto> reserveWish(
    String shareToken,
    int wishId, {
    required String? reservedBy,
  }) async {
    final reservation = await sharedWishlistApiClient.reserveWish(
      shareToken,
      wishId,
      reservedBy: reservedBy,
    );
    return ReservationDto.fromJson(reservation);
  }

  /// Cancels a reservation with the API.
  Future<SharedWishDto> cancelReservation(
    String shareToken,
    int wishId, {
    required String reservationKey,
  }) async {
    final wish = await sharedWishlistApiClient.cancelReservation(
      shareToken,
      wishId,
      reservationKey: reservationKey,
    );
    return SharedWishDto.fromJson(wish);
  }
}
