import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_occasion.dart';
import 'package:hollylist_app/utils/iso_date.dart';

/// Reads the occasion of a wishlist, as the API sends it to the user and to its relatives.
/// Returns null for a wishlist for the whole year, which has neither type nor year.
WishlistOccasion? readWishlistOccasion({
  required String? type,
  required int? year,
  required String? date,
}) {
  if (type == null || year == null) return null;

  return WishlistOccasion(
    type: EventType.fromApiName(type),
    year: year,
    date: parseNullableIsoDate(date),
  );
}
