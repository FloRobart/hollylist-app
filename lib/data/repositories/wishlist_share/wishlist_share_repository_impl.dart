import 'package:hollylist_app/data/models/wishlist_share/wishlist_share_dto_mapper.dart';
import 'package:hollylist_app/data/repositories/wishlist_share/wishlist_share_repository.dart';
import 'package:hollylist_app/data/repositories/wishlist_share/wishlist_share_repository_remote.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_share.dart';
import 'package:hollylist_app/utils/iso_date.dart';

/// Converts the links between the format of the API and the one of the application.
/// The link only lives on the server.
class WishlistShareRepositoryImpl implements WishlistShareRepository {
  const WishlistShareRepositoryImpl({required this.remote});

  final WishlistShareRepositoryRemote remote;

  @override
  Future<WishlistShare> createShare(
    int wishlistId, {
    DateTime? expiresOn,
  }) async {
    final shareDto = await remote.createShare(
      wishlistId,
      expiresOn: formatNullableIsoDate(expiresOn),
    );
    return shareDto.toDomain();
  }

  @override
  Future<WishlistShare> updateShareExpiry(
    int wishlistId, {
    DateTime? expiresOn,
  }) async {
    final shareDto = await remote.updateShareExpiry(
      wishlistId,
      expiresOn: formatNullableIsoDate(expiresOn),
    );
    return shareDto.toDomain();
  }

  @override
  Future<void> deleteShare(int wishlistId) {
    return remote.deleteShare(wishlistId);
  }
}
