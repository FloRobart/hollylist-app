import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:flutter/foundation.dart';

/// What a gift is given for: an event and its year. An idea has neither of them.
@immutable
class GiftOccasion {
  const GiftOccasion({this.event, this.year});

  /// The occasion of an existing gift. The year of an event that happens once is the one of its
  /// date, which may have changed since the gift was chosen.
  factory GiftOccasion.ofGift(Gift gift, UserData userData) {
    final event = userData.findEvent(gift.eventId);
    final happensOnce = event != null && !event.isYearly && !gift.isIdea;

    return GiftOccasion(
      event: event,
      year: happensOnce ? event.date?.year : gift.year,
    );
  }

  /// The next occasion of an event for a person, such as an event just created for a gift.
  /// An event that happens once keeps its own date, even when it is over: a gift already given
  /// can be noted too.
  factory GiftOccasion.nextOf(Event event, int peopleId) {
    final occasionDate = event.isYearly
        ? event.nextDateOf(peopleId) ?? event.nextDate
        : event.date;

    return GiftOccasion(event: event, year: occasionDate?.year);
  }

  /// No event nor year: only an idea, noted for later.
  static const GiftOccasion idea = GiftOccasion();

  final Event? event;
  final int? year;

  /// The name of the occasion, such as "Noël 2026", "Crémaillère de Paul" or "Juste une idée".
  String get label {
    final occasionEvent = event;
    if (occasionEvent == null) return year?.toString() ?? 'Juste une idée';
    if (!occasionEvent.isYearly) return occasionEvent.label;
    if (year == null) return '${occasionEvent.label} (sans date)';

    return '${occasionEvent.label} $year';
  }

  @override
  bool operator ==(Object other) {
    return other is GiftOccasion &&
        other.event?.id == event?.id &&
        other.year == year;
  }

  @override
  int get hashCode => Object.hash(event?.id, year);
}

/// The occasions offered for a gift to a person: an idea, the next date of each of its events, and
/// the one already chosen, which may be in the past.
List<GiftOccasion> findGiftOccasions({
  required UserData userData,
  required int peopleId,
  required GiftOccasion chosenOccasion,
}) {
  final nextOccasions = userData
      .occurrencesOf(peopleId)
      .map(
        (occurrence) =>
            GiftOccasion(event: occurrence.event, year: occurrence.date?.year),
      );

  return {GiftOccasion.idea, ...nextOccasions, chosenOccasion}.toList();
}
