import 'package:hollylist_app/data/repositories/shared_wishlists/shared_wishlist_repository_impl.dart';
import 'package:hollylist_app/data/repositories/shared_wishlists/shared_wishlist_repository_remote.dart';
import 'package:hollylist_app/data/services/api/shared_wishlists/shared_wishlist_api_client.dart';
import 'package:hollylist_app/data/services/storage/reservation_key_storage.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wishlist.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [SharedWishlistRepository].
final sharedWishlistRepositoryProvider = Provider<SharedWishlistRepository>((
  ref,
) {
  final remote = SharedWishlistRepositoryRemote(
    sharedWishlistApiClient: ref.read(sharedWishlistApiClientProvider),
  );

  return SharedWishlistRepositoryImpl(
    remote: remote,
    reservationKeyStorage: ref.read(reservationKeyStorageProvider),
  );
});

/// Repository interface for the wishlists opened with a secret link, by the relatives of their owner.
abstract class SharedWishlistRepository {
  Future<SharedWishlist> getSharedWishlist(String shareToken);

  /// Reserves a wish. [reservedBy] is the name of the relative, if it gave one.
  Future<SharedWish> reserveWish(
    String shareToken,
    int wishId, {
    required String? reservedBy,
  });

  /// Cancels a reservation made from this device.
  Future<SharedWish> cancelReservation(String shareToken, int wishId);
}
