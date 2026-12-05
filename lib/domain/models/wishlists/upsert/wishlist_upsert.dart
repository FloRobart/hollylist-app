import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_occasion.dart';
import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'wishlist_upsert.freezed.dart';

/// What the user enters in the form of a wishlist, to create it or to change it.
@freezed
abstract class WishlistUpsert with _$WishlistUpsert {
  const WishlistUpsert._();

  const factory WishlistUpsert({
    required String? name,

    /// Null for a wishlist for the whole year.
    required WishlistOccasion? occasion,
  }) = _WishlistUpsert;

  /// The content of an existing wishlist.
  factory WishlistUpsert.fromWishlist(Wishlist wishlist) {
    return WishlistUpsert(name: wishlist.name, occasion: wishlist.occasion);
  }

  /// The same wishlist, for the same occasion the year after: Christmas 2026 becomes Christmas 2027.
  /// The date of an occasion of the calendar is left to the API, which knows the one of each year.
  WishlistUpsert forNextYear() {
    final currentOccasion = occasion;
    if (currentOccasion == null) return this;

    final nextYear = currentOccasion.year + 1;
    final currentDate = currentOccasion.date;
    final isDateChosenByUser = !currentOccasion.type.isDatedByCalendar;

    return copyWith(
      occasion: currentOccasion.copyWith(
        year: nextYear,
        date: currentDate != null && isDateChosenByUser
            ? moveToYear(currentDate, nextYear)
            : null,
      ),
    );
  }

  /// Whether the wishlist moves to another year than [previous]: the reservations of the relatives,
  /// made for the former year, are then deleted by the API.
  bool changesYearOf(Wishlist previous) {
    final previousYear = previous.occasion?.year;

    return previousYear != null && occasion?.year != previousYear;
  }
}
