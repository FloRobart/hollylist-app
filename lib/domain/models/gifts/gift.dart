import 'package:freezed_annotation/freezed_annotation.dart';

part 'gift.freezed.dart';

/// A gift given, or to give, to a person. Without year nor purchase, it is only an idea.
@freezed
abstract class Gift with _$Gift {
  const Gift._();

  const factory Gift({
    required int id,
    required String name,
    required String? description,

    /// The year of the event the gift is given for.
    required int? year,
    required double price,
    required String? link,
    required bool isPurchased,

    /// When the gift was purchased, or will be.
    required DateTime? purchaseDate,
    required int peopleId,
    required int? eventId,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Gift;

  /// Whether the gift is only an idea: no date, no purchase done nor planned.
  bool get isIdea => year == null && !isPurchased && purchaseDate == null;
}
