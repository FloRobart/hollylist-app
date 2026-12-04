import 'package:hollylist_app/data/models/wishes/upsert/wish_upsert_dto.dart';
import 'package:hollylist_app/domain/models/wishes/upsert/wish_upsert.dart';

extension WishUpsertMapper on WishUpsert {
  WishUpsertDto toDto() {
    return WishUpsertDto(
      name: name,
      description: description,
      price: price,
      link: link,
    );
  }
}
