import 'package:hollylist_app/data/models/wishes/upsert/wish_upsert_dto.dart';
import 'package:hollylist_app/domain/models/wishes/upsert/wish_upsert.dart';

extension WishUpsertMapper on WishUpsert {
  /// [wishlistId] is the wishlist of a new wish, null for a change.
  WishUpsertDto toDto({int? wishlistId}) {
    return WishUpsertDto(
      name: name,
      description: description,
      price: price,
      link: link,
      wishlistId: wishlistId,
    );
  }
}
