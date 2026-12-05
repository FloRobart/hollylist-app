import 'package:hollylist_app/domain/models/wishlists/wishlist_occasion.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';

/* Texts of the wishlists, the same for the user and for its relatives */

/// When the occasion of a wishlist happens: "jeudi 24 décembre · dans 19 jours", the day alone
/// once it is over, or what is known while there is no date.
String writeOccasionDate(
  WishlistOccasion? occasion, {
  required DateTime today,
}) {
  if (occasion == null) return 'Pour toutes les occasions';

  final date = occasion.date;
  if (date == null) {
    return occasion.isOver(today) ? 'En ${occasion.year}' : 'Date à préciser';
  }

  final longDate = formatLongDate(date, today: today);
  if (occasion.isOver(today)) return longDate;

  return '$longDate · ${formatTimeLeft(date, today: today)}';
}

/// Until when the link of a wishlist works: "jusqu'au jeudi 31 décembre", or always.
String writeLinkExpiry(DateTime? expiresOn, {required DateTime today}) {
  if (expiresOn == null) return 'Le lien n\'expire pas';

  return 'Le lien marche jusqu\'au ${formatLongDate(expiresOn, today: today)}';
}
