import 'package:hollylist_app/domain/models/gifts/gift.dart';

/// Sum of the prices of gifts.
double sumGiftPrices(Iterable<Gift> gifts) {
  return gifts.fold(0, (total, gift) => total + gift.price);
}
