import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/gifts/gift.dart';

/// Where a gift stands, from the idea to the day it is given.
enum GiftStage {
  /// Noted for later, without date.
  idea,

  /// Chosen, but not purchased yet.
  toBuy,

  /// Purchased, and waiting for its event.
  purchased,

  /// Its event is over.
  given,
}

/// Finds where a gift stands.
GiftStage findGiftStage(
  Gift gift, {
  required Event? event,
  required DateTime today,
}) {
  if (gift.isIdea) return GiftStage.idea;
  if (_isOver(gift, event, today)) return GiftStage.given;

  return gift.isPurchased ? GiftStage.purchased : GiftStage.toBuy;
}

/// Whether the date of a gift is over. An event that comes back every year is over once its next
/// date is in a later year than the one of the gift.
bool _isOver(Gift gift, Event? event, DateTime today) {
  if (event != null && !event.isYearly) return event.isOver;

  final year = gift.year;
  if (year == null) return false;

  final nextDate = event?.nextDateOf(gift.peopleId) ?? event?.nextDate;
  return year < (nextDate ?? today).year;
}
