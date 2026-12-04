import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_wish.freezed.dart';

/// A wish of a shared wishlist, as the relatives see it, with its reservation.
@freezed
abstract class SharedWish with _$SharedWish {
  const factory SharedWish({
    required int id,
    required String name,
    required String? description,
    required double price,
    required String? link,

    /// Whether a relative has reserved the wish, to give it.
    required bool isReserved,

    /// The name the relative gave when it reserved the wish, if any.
    required String? reservedBy,

    /// Whether the reservation was made from this device: only this one can cancel it.
    required bool isReservedByMe,
  }) = _SharedWish;
}
