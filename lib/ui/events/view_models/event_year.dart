import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_totals.dart';

/// An event during a year: the people concerned, with their gifts of that year.
/// The year does not matter for an event that happens once.
class EventYear {
  EventYear({
    required this.event,
    required this.year,
    required UserData userData,
  }) : participants = _buildParticipants(event, year, userData);

  final Event event;
  final int year;

  /// The people concerned, and the ones who are no longer but had a gift that year.
  final List<OccurrenceParticipant> participants;

  int get giftsCount => _gifts.length;

  double get totalPrice => sumGiftPrices(_gifts);

  Iterable<Gift> get _gifts =>
      participants.expand((participant) => participant.gifts);

  static List<OccurrenceParticipant> _buildParticipants(
    Event event,
    int year,
    UserData userData,
  ) {
    final giftsOfYear = userData.gifts
        .where((gift) => isGiftPlannedFor(gift, event, DateTime(year)))
        .toList();

    return userData.peoples
        .where((people) => _isConcerned(people, event, giftsOfYear))
        .map(
          (people) => OccurrenceParticipant(
            people: people,
            gifts: _giftsOf(people, giftsOfYear),
            ideas: userData.gifts
                .where((gift) => gift.peopleId == people.id && gift.isIdea)
                .toList(),
          ),
        )
        .toList();
  }

  static bool _isConcerned(People people, Event event, List<Gift> giftsOfYear) {
    return event.concerns(people.id) ||
        _giftsOf(people, giftsOfYear).isNotEmpty;
  }

  static List<Gift> _giftsOf(People people, List<Gift> gifts) {
    return gifts.where((gift) => gift.peopleId == people.id).toList();
  }
}
