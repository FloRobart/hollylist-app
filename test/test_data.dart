import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';

/* Shared builders of the tests: only the fields that matter to a test are given */

/// The current day of the tests.
final DateTime testDate = DateTime(2026, 12, 2);

People buildPeople({
  required int id,
  String firstName = 'Alice',
  String? lastName,
  DateTime? dateOfBirth,
  bool isBirthYearKnown = true,
}) {
  return People(
    id: id,
    firstName: firstName,
    lastName: lastName,
    dateOfBirth: dateOfBirth,
    isBirthYearKnown: isBirthYearKnown,
    description: null,
    interests: const [],
    dislikes: const [],
    createdAt: testDate,
    updatedAt: testDate,
  );
}

/// An idea, unless the fields say otherwise.
Gift buildGift({
  required int id,
  required int peopleId,
  int? eventId,
  int? year,
  double price = 0,
  String name = 'Cadeau',
  bool isPurchased = false,
  DateTime? purchaseDate,
}) {
  return Gift(
    id: id,
    name: name,
    description: null,
    year: year,
    price: price,
    link: null,
    isPurchased: isPurchased,
    purchaseDate: purchaseDate,
    peopleId: peopleId,
    eventId: eventId,
    createdAt: testDate,
    updatedAt: testDate,
  );
}

/// An event that happens once. [nextDates] gives the next date of each person concerned.
Event buildEvent({
  required int id,
  EventType type = EventType.party,
  String? name,
  DateTime? date,
  bool isYearly = false,
  DateTime? nextDate,
  Map<int, DateTime?> nextDates = const {},
}) {
  return Event(
    id: id,
    type: type,
    name: name,
    description: null,
    date: date,
    isYearly: isYearly,
    nextDate: nextDate,
    participants: [
      for (final MapEntry(key: peopleId, value: nextDate) in nextDates.entries)
        EventParticipant(peopleId: peopleId, nextDate: nextDate),
    ],
  );
}

/// Christmas 2026, for the given people.
Event buildChristmas({int id = 1, List<int> peopleIds = const [1]}) {
  final christmas = DateTime(2026, 12, 25);

  return buildEvent(
    id: id,
    type: EventType.christmas,
    isYearly: true,
    nextDate: christmas,
    nextDates: {for (final peopleId in peopleIds) peopleId: christmas},
  );
}

/// The birthdays of the given people.
Event buildBirthdays({int id = 2, required Map<int, DateTime?> nextDates}) {
  return buildEvent(
    id: id,
    type: EventType.birthday,
    isYearly: true,
    nextDates: nextDates,
  );
}

UserData buildUserData({
  List<People> peoples = const [],
  List<Gift> gifts = const [],
  List<Event> events = const [],
}) {
  return UserData(
    peoples: peoples,
    gifts: gifts,
    events: events,
    today: testDate,
  );
}
