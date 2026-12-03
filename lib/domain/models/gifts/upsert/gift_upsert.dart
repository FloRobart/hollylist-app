import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'gift_upsert.freezed.dart';

/// What the user enters in the form of a gift, to create it or to change it.
@freezed
abstract class GiftUpsert with _$GiftUpsert {
  const factory GiftUpsert({
    required String name,
    required String? description,
    required int? year,
    required double price,
    required String? link,
    required bool isPurchased,
    required DateTime? purchaseDate,
    required int peopleId,
    required int? eventId,
  }) = _GiftUpsert;

  /// An idea: a name is enough.
  factory GiftUpsert.idea({required String name, required int peopleId}) {
    return GiftUpsert(
      name: name,
      description: null,
      year: null,
      price: 0,
      link: null,
      isPurchased: false,
      purchaseDate: null,
      peopleId: peopleId,
      eventId: null,
    );
  }

  /// The content of an existing gift, to change a part of it, or to create it again after a deletion.
  factory GiftUpsert.fromGift(Gift gift) {
    return GiftUpsert(
      name: gift.name,
      description: gift.description,
      year: gift.year,
      price: gift.price,
      link: gift.link,
      isPurchased: gift.isPurchased,
      purchaseDate: gift.purchaseDate,
      peopleId: gift.peopleId,
      eventId: gift.eventId,
    );
  }
}
