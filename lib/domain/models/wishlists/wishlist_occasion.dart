import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'wishlist_occasion.freezed.dart';

/* The title of a wishlist without name nor occasion */
const String allYearWishlistTitle = 'Toute l\'année';

/// What a wishlist is for: an occasion of a year, such as Christmas 2026 or a housewarming.
/// It uses the types of the events, but it is not one of the events of the user: those are the
/// events of its relatives.
@freezed
abstract class WishlistOccasion with _$WishlistOccasion {
  const WishlistOccasion._();

  const factory WishlistOccasion({
    required EventType type,
    required int year,

    /// Computed by the API for Christmas, Easter..., chosen by the user for the others.
    /// Null while nobody knows it.
    required DateTime? date,
  }) = _WishlistOccasion;

  /// Such as "Noël 2026".
  String get label => '${type.label} $year';

  /// Whether the occasion is over: its date is past, or its whole year when it has no date.
  bool isOver(DateTime today) {
    final occasionDate = date;
    if (occasionDate == null) return year < today.year;

    return occasionDate.isBefore(today);
  }
}

/// The title of a wishlist: the name the user gave, its occasion such as "Noël 2026", or
/// "Toute l'année" when it has neither.
String writeWishlistTitle({
  required String? name,
  required WishlistOccasion? occasion,
}) {
  return name ?? occasion?.label ?? allYearWishlistTitle;
}
