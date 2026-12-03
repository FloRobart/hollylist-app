import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_totals.dart';

/// Where the gifts of a person stand for an event.
enum GiftProgress {
  /// No gift is chosen yet.
  missing,

  /// Some gifts must still be purchased.
  toBuy,

  /// Every gift is purchased.
  ready,
}

/// An event on one of its dates, with the people it concerns on that date.
/// The birthdays have one date for each person, the other events a single one.
class Occurrence {
  const Occurrence({
    required this.event,
    required this.date,
    required this.participants,
  });

  final Event event;

  /// Null while nobody knows the date.
  final DateTime? date;
  final List<OccurrenceParticipant> participants;

  /// The only person concerned, or null if there are several or none.
  OccurrenceParticipant? get onlyParticipant {
    return participants.length == 1 ? participants.single : null;
  }

  /// The people whose gifts are at a given point.
  List<OccurrenceParticipant> participantsAt(GiftProgress progress) {
    return participants
        .where((participant) => participant.progress == progress)
        .toList();
  }

  /// The total price of the gifts chosen for this date.
  double get totalPrice {
    return sumGiftPrices(
      participants.expand((participant) => participant.gifts),
    );
  }

  /// The name of the event, with the people it belongs to: "Noël", "Anniversaire de Marie".
  String get title {
    if (event.name != null) return event.label;
    if (participants.isEmpty || _isSharedByEveryone) return event.label;

    final names = participants
        .map((participant) => participant.people.firstName)
        .toList();
    return '${event.label} ${writeOf(writeNames(names))}';
  }

  /// Christmas or Mothers' Day are the same for everyone, unlike a birthday or a wedding.
  bool get _isSharedByEveryone {
    return event.type.isFromCalendar && event.type != EventType.birthday;
  }
}

/// A person concerned by an event on one of its dates, with its gifts.
class OccurrenceParticipant {
  const OccurrenceParticipant({
    required this.people,
    required this.gifts,
    required this.ideas,
  });

  final People people;

  /// The gifts chosen for this date.
  final List<Gift> gifts;

  /// The ideas noted for this person, whatever their event.
  final List<Gift> ideas;

  GiftProgress get progress {
    if (gifts.isEmpty) return GiftProgress.missing;

    final areAllPurchased = gifts.every((gift) => gift.isPurchased);
    return areAllPurchased ? GiftProgress.ready : GiftProgress.toBuy;
  }
}

/// Whether a gift is chosen for an event on a date. An event that comes back every year needs the
/// right year. The other ones happen once: any gift that is more than an idea is for that date.
bool isGiftPlannedFor(Gift gift, Event event, DateTime? date) {
  if (gift.eventId != event.id) return false;
  if (!event.isYearly) return !gift.isIdea;

  return date != null && gift.year == date.year;
}
