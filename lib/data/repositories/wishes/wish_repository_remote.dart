import 'package:hollylist_app/data/models/wishes/upsert/wish_upsert_dto.dart';
import 'package:hollylist_app/data/models/wishes/wish_dto.dart';
import 'package:hollylist_app/data/services/api/wishes/wish_api_client.dart';

class WishRepositoryRemote {
  const WishRepositoryRemote({required this.wishApiClient});

  final WishApiClient wishApiClient;

  /// Gets every wish of the user from the API.
  Future<List<WishDto>> getWishes() async {
    final wishes = await wishApiClient.getWishes();
    return wishes.map(WishDto.fromJson).toList();
  }

  /// Adds a wish with the API.
  Future<WishDto> addWish(WishUpsertDto body) async {
    final wish = await wishApiClient.addWish(body.toJson());
    return WishDto.fromJson(wish);
  }

  /// Changes a wish with the API.
  Future<WishDto> updateWish(int id, WishUpsertDto body) async {
    final wish = await wishApiClient.updateWish(id, body.toJson());
    return WishDto.fromJson(wish);
  }

  /// Deletes a wish with the API.
  Future<void> deleteWish(int id) {
    return wishApiClient.deleteWish(id);
  }
}
