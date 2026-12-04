import 'package:hollylist_app/domain/models/wishes/wish.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'wish_upsert.freezed.dart';

/// What the user enters in the form of a wish, to create it or to change it.
@freezed
abstract class WishUpsert with _$WishUpsert {
  const factory WishUpsert({
    required String name,
    required String? description,
    required double price,
    required String? link,
  }) = _WishUpsert;

  /// The content of an existing wish, to create it again after a deletion.
  factory WishUpsert.fromWish(Wish wish) {
    return WishUpsert(
      name: wish.name,
      description: wish.description,
      price: wish.price,
      link: wish.link,
    );
  }
}
