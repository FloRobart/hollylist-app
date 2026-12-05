import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/events/view_models/event_viewmodel.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_viewmodel.dart';
import 'package:hollylist_app/ui/peoples/view_models/people_viewmodel.dart';
import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides everything the user has entered, once the three lists are loaded.
/// A list loaded again in the background keeps its former content meanwhile.
final userDataProvider = Provider<AsyncValue<UserData>>((ref) {
  final peoplesAsync = ref.watch(peopleViewModelProvider);
  final giftsAsync = ref.watch(giftViewModelProvider);
  final eventsAsync = ref.watch(eventViewModelProvider);

  final peoples = peoplesAsync.value;
  final gifts = giftsAsync.value;
  final events = eventsAsync.value;
  if (peoples != null && gifts != null && events != null) {
    return AsyncData(
      UserData(
        peoples: peoples,
        gifts: gifts,
        events: events,
        today: getToday(),
      ),
    );
  }

  final failedList = [
    peoplesAsync,
    giftsAsync,
    eventsAsync,
  ].where((list) => list.hasError).firstOrNull;
  if (failedList == null) return const AsyncLoading();

  return AsyncError(
    failedList.error!,
    failedList.stackTrace ?? StackTrace.empty,
  );
});

/// Everything the user has entered: its people, their gifts and their events.
class UserData {
  UserData({
    required List<People> peoples,
    required this.gifts,
    required this.events,
    required this.today,
  }) : peoples = sortPeoplesByName(peoples);

  /// The people, in alphabetical order.
  final List<People> peoples;

  /// The gifts, in the order of their creation.
  final List<Gift> gifts;

  final List<Event> events;
  final DateTime today;

  /// The events to come on each of their next dates: the closest first, the ones without date last.
  late final List<Occurrence> occurrences = _buildOccurrences();

  People? findPeople(int? peopleId) {
    return peoples.where((people) => people.id == peopleId).firstOrNull;
  }

  Event? findEvent(int? eventId) {
    return events.where((event) => event.id == eventId).firstOrNull;
  }

  /// The same data with one more event, such as the one just created in a form still open.
  UserData withEvent(Event addedEvent) {
    return UserData(
      peoples: peoples,
      gifts: gifts,
      events: [...events, addedEvent],
      today: today,
    );
  }

  GiftStage stageOf(Gift gift) {
    return findGiftStage(gift, event: findEvent(gift.eventId), today: today);
  }

  /// The gifts of a person at a given stage.
  List<Gift> giftsOf(int peopleId, GiftStage stage) {
    return gifts
        .where((gift) => gift.peopleId == peopleId && stageOf(gift) == stage)
        .toList();
  }

  /// The events that concern a person, except the ones that are over.
  List<Event> eventsOf(int peopleId) {
    return events
        .where((event) => event.concerns(peopleId) && !event.isOver)
        .toList();
  }

  /// The dates to come of the events of a person, with this person only.
  List<Occurrence> occurrencesOf(int peopleId) {
    return [
      for (final occurrence in occurrences)
        for (final participant in occurrence.participants)
          if (participant.people.id == peopleId)
            Occurrence(
              event: occurrence.event,
              date: occurrence.date,
              participants: [participant],
            ),
    ];
  }

  List<Occurrence> _buildOccurrences() {
    return events
        .where((event) => !event.isOver)
        .expand(_buildOccurrencesOf)
        .toList()
      ..sort(_compareDates);
  }

  /// The next dates of an event. Christmas without anyone concerned is not worth being shown.
  List<Occurrence> _buildOccurrencesOf(Event event) {
    final participantsByDate = <DateTime?, List<OccurrenceParticipant>>{};
    for (final participant in event.participants) {
      final people = findPeople(participant.peopleId);
      if (people == null) continue;

      participantsByDate
          .putIfAbsent(participant.nextDate, () => [])
          .add(_buildParticipant(people, event, participant.nextDate));
    }

    if (participantsByDate.isEmpty && !event.type.isFromCalendar) {
      participantsByDate[event.nextDate] = [];
    }

    return [
      for (final MapEntry(key: date, value: participants)
          in participantsByDate.entries)
        Occurrence(event: event, date: date, participants: participants),
    ];
  }

  OccurrenceParticipant _buildParticipant(
    People people,
    Event event,
    DateTime? date,
  ) {
    final giftsOfPeople = gifts.where((gift) => gift.peopleId == people.id);

    return OccurrenceParticipant(
      people: people,
      gifts: giftsOfPeople
          .where((gift) => isGiftPlannedFor(gift, event, date))
          .toList(),
      ideas: giftsOfPeople.where((gift) => gift.isIdea).toList(),
    );
  }

  /// Order of the dates: the closest first, an unknown date last.
  static int _compareDates(Occurrence first, Occurrence second) {
    final firstDate = first.date;
    final secondDate = second.date;
    if (firstDate == null && secondDate == null) return 0;
    if (firstDate == null) return 1;
    if (secondDate == null) return -1;

    return firstDate.compareTo(secondDate);
  }
}

/// Sorts people by first name then by last name, whatever the capital letters.
List<People> sortPeoplesByName(List<People> peoples) {
  return [...peoples]..sort(
    (first, second) =>
        first.fullName.toLowerCase().compareTo(second.fullName.toLowerCase()),
  );
}
