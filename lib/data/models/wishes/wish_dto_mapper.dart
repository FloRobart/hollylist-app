import 'package:hollylist_app/data/models/wishes/wish_dto.dart';
import 'package:hollylist_app/domain/models/wishes/wish.dart';

extension WishDtoMapper on WishDto {
  Wish toDomain() {
    return Wish(
      id: id,
      name: name,
      description: description,
      price: price,
      link: link,
      wishlistId: wishlistId,
      createdAt: DateTime.parse(createdAt).toLocal(),
      updatedAt: DateTime.parse(updatedAt).toLocal(),
    );
  }
}
