import 'package:hollylist_app/data/models/wishlists/upsert/wishlist_upsert_dto.dart';
import 'package:hollylist_app/data/models/wishlists/wishlist_dto.dart';
import 'package:hollylist_app/data/services/api/wishlists/wishlist_api_client.dart';

class WishlistRepositoryRemote {
  const WishlistRepositoryRemote({required this.wishlistApiClient});

  final WishlistApiClient wishlistApiClient;

  /// Gets every wishlist of the user from the API.
  Future<List<WishlistDto>> getWishlists() async {
    final wishlists = await wishlistApiClient.getWishlists();
    return wishlists.map(WishlistDto.fromJson).toList();
  }

  /// Creates a wishlist with the API.
  Future<WishlistDto> addWishlist(WishlistUpsertDto body) async {
    final wishlist = await wishlistApiClient.addWishlist(body.toJson());
    return WishlistDto.fromJson(wishlist);
  }

  /// Changes a wishlist with the API.
  Future<WishlistDto> updateWishlist(int id, WishlistUpsertDto body) async {
    final wishlist = await wishlistApiClient.updateWishlist(id, body.toJson());
    return WishlistDto.fromJson(wishlist);
  }

  /// Deletes a wishlist with the API.
  Future<void> deleteWishlist(int id) {
    return wishlistApiClient.deleteWishlist(id);
  }
}
