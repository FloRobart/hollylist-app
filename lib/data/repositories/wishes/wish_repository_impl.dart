import 'package:hollylist_app/data/models/wishes/wish_dto_mapper.dart';
import 'package:hollylist_app/data/repositories/wishes/wish_repository.dart';
import 'package:hollylist_app/data/repositories/wishes/wish_repository_remote.dart';
import 'package:hollylist_app/domain/models/wishes/upsert/wish_upsert.dart';
import 'package:hollylist_app/domain/models/wishes/upsert/wish_upsert_mapper.dart';
import 'package:hollylist_app/domain/models/wishes/wish.dart';

/// Converts the wishes between the format of the API and the one of the application.
/// Nothing is kept on the device, like the other data of the user.
class WishRepositoryImpl implements WishRepository {
  const WishRepositoryImpl({required this.remote});

  final WishRepositoryRemote remote;

  @override
  Future<List<Wish>> getWishes() async {
    final wishesDto = await remote.getWishes();
    return wishesDto.map((wishDto) => wishDto.toDomain()).toList();
  }

  @override
  Future<Wish> addWish(int wishlistId, WishUpsert wish) async {
    final wishDto = await remote.addWish(wish.toDto(wishlistId: wishlistId));
    return wishDto.toDomain();
  }

  @override
  Future<Wish> updateWish(int id, WishUpsert wish) async {
    final wishDto = await remote.updateWish(id, wish.toDto());
    return wishDto.toDomain();
  }

  @override
  Future<void> deleteWish(int id) {
    return remote.deleteWish(id);
  }
}
