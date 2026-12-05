import 'package:hollylist_app/data/repositories/wishes/wish_repository_impl.dart';
import 'package:hollylist_app/data/repositories/wishes/wish_repository_remote.dart';
import 'package:hollylist_app/data/services/api/wishes/wish_api_client.dart';
import 'package:hollylist_app/domain/models/wishes/upsert/wish_upsert.dart';
import 'package:hollylist_app/domain/models/wishes/wish.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishRepository].
final wishRepositoryProvider = Provider<WishRepository>((ref) {
  final remote = WishRepositoryRemote(
    wishApiClient: ref.read(wishApiClientProvider),
  );

  return WishRepositoryImpl(remote: remote);
});

/// Repository interface for the wishes of the user, of all its wishlists.
abstract class WishRepository {
  Future<List<Wish>> getWishes();
  Future<Wish> addWish(int wishlistId, WishUpsert wish);
  Future<Wish> updateWish(int id, WishUpsert wish);
  Future<void> deleteWish(int id);
}
