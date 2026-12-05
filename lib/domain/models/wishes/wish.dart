import 'package:freezed_annotation/freezed_annotation.dart';

part 'wish.freezed.dart';

/// Something the user would like to be given: a line of one of its wishlists.
/// Whether a relative has reserved it is never known here: the surprise is kept.
@freezed
abstract class Wish with _$Wish {
  const factory Wish({
    required int id,
    required String name,
    required String? description,
    required double price,
    required String? link,
    required int wishlistId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Wish;
}
