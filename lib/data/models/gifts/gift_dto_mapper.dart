import 'package:hollylist_app/data/models/gifts/gift_dto.dart';
import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/utils/iso_date.dart';

extension GiftDtoMapper on GiftDto {
  Gift toDomain() {
    return Gift(
      id: id,
      name: name,
      description: description,
      year: year,
      price: price,
      link: link,
      isPurchased: isPurchased,
      purchaseDate: parseNullableIsoDate(purchaseDate),
      peopleId: peopleId,
      eventId: eventId,
      createdAt: DateTime.parse(createdAt).toLocal(),
      updatedAt: DateTime.parse(updatedAt).toLocal(),
    );
  }
}
