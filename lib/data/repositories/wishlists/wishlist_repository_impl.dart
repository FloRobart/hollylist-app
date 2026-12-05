import 'package:hollylist_app/data/models/wishlists/wishlist_dto_mapper.dart';
import 'package:hollylist_app/data/repositories/wishlists/wishlist_repository.dart';
import 'package:hollylist_app/data/repositories/wishlists/wishlist_repository_remote.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert_mapper.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';

/// Converts the wishlists between the format of the API and the one of the application.
/// Nothing is kept on the device, like the other data of the user.
class WishlistRepositoryImpl implements WishlistRepository {
  const WishlistRepositoryImpl({required this.remote});

  final WishlistRepositoryRemote remote;

  @override
  Future<List<Wishlist>> getWishlists() async {
    final wishlistsDto = await remote.getWishlists();
    return wishlistsDto.map((wishlistDto) => wishlistDto.toDomain()).toList();
  }

  @override
  Future<Wishlist> addWishlist(WishlistUpsert wishlist) async {
    final wishlistDto = await remote.addWishlist(wishlist.toDto());
    return wishlistDto.toDomain();
  }

  @override
  Future<Wishlist> updateWishlist(int id, WishlistUpsert wishlist) async {
    final wishlistDto = await remote.updateWishlist(id, wishlist.toDto());
    return wishlistDto.toDomain();
  }

  @override
  Future<void> deleteWishlist(int id) {
    return remote.deleteWishlist(id);
  }
}
