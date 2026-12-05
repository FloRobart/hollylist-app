import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_data.dart';

void main() {
  final marie = buildPeople(id: 1, firstName: 'Marie');
  final paul = buildPeople(id: 2, firstName: 'paul');
  final alice = buildPeople(id: 3, firstName: 'Alice');

  group('UserData', () {
    test('Sorts the people by name, whatever the capital letters', () {
      final userData = buildUserData(peoples: [paul, marie, alice]);

      expect(userData.peoples.map((people) => people.firstName), [
        'Alice',
        'Marie',
        'paul',
      ]);
    });

    test('Sorts the events from the closest, the ones without date last', () {
      final userData = buildUserData(
        peoples: [marie, paul],
        events: [
          buildEvent(id: 3, type: EventType.birth, nextDates: {1: null}),
          buildChristmas(peopleIds: [1, 2]),
          buildBirthdays(nextDates: {1: DateTime(2026, 12, 12)}),
        ],
      );

      expect(userData.occurrences.map((occurrence) => occurrence.title), [
        'Anniversaire de Marie',
        'Noël',
        'Naissance de Marie',
      ]);
    });

    test('Gathers the people born on the same day', () {
      final userData = buildUserData(
        peoples: [marie, paul],
        events: [
          buildBirthdays(
            nextDates: {1: DateTime(2026, 12, 12), 2: DateTime(2026, 12, 12)},
          ),
        ],
      );

      expect(
        userData.occurrences.single.title,
        'Anniversaire de Marie et paul',
      );
    });

    test('Leaves out the events that are over, and Christmas for nobody', () {
      final userData = buildUserData(
        peoples: [marie],
        events: [
          buildEvent(id: 3, date: DateTime(2026, 6, 13), nextDates: {1: null}),
          buildChristmas(peopleIds: []),
        ],
      );

      expect(userData.occurrences, isEmpty);
    });

    test('Keeps an event of the user that concerns nobody yet', () {
      final userData = buildUserData(
        events: [
          buildEvent(
            id: 3,
            name: 'Soirée jeux',
            date: DateTime(2027, 1, 10),
            nextDate: DateTime(2027, 1, 10),
          ),
        ],
      );

      expect(userData.occurrences.single.title, 'Soirée jeux');
      expect(userData.occurrences.single.participants, isEmpty);
    });

    test('Gives the events of a person, with this person only', () {
      final userData = buildUserData(
        peoples: [marie, paul],
        events: [
          buildChristmas(peopleIds: [1, 2]),
          buildBirthdays(nextDates: {2: DateTime(2026, 12, 28)}),
        ],
      );

      final occurrences = userData.occurrencesOf(2);

      expect(occurrences.map((occurrence) => occurrence.event.type), [
        EventType.christmas,
        EventType.birthday,
      ]);
      expect(
        occurrences.every(
          (occurrence) => occurrence.onlyParticipant?.people == paul,
        ),
        isTrue,
      );
    });

    test('Tells where the gifts of each person stand', () {
      final userData = buildUserData(
        peoples: [marie, paul, alice],
        events: [
          buildChristmas(peopleIds: [1, 2, 3]),
        ],
        gifts: [
          buildGift(
            id: 1,
            peopleId: 1,
            eventId: 1,
            year: 2026,
            price: 20,
            isPurchased: true,
          ),
          buildGift(
            id: 2,
            peopleId: 2,
            eventId: 1,
            year: 2026,
            price: 10,
            isPurchased: true,
          ),
          buildGift(id: 3, peopleId: 2, eventId: 1, year: 2026, price: 5),
          /* Another year, and an idea: neither of them is a gift for this Christmas */
          buildGift(
            id: 4,
            peopleId: 3,
            eventId: 1,
            year: 2025,
            isPurchased: true,
          ),
          buildGift(id: 5, peopleId: 3),
        ],
      );

      final christmas = userData.occurrences.single;

      expect(
        christmas.participants.map((participant) => participant.progress),
        [GiftProgress.ready, GiftProgress.toBuy, GiftProgress.missing],
      );
      expect(christmas.participants.last.ideas.map((gift) => gift.id), [5]);
      expect(christmas.totalPrice, 35);
    });

    test('Counts any gift that is more than an idea for an event that happens once', () {
      final userData = buildUserData(
        peoples: [marie],
        events: [
          buildEvent(id: 3, type: EventType.birth, nextDates: {1: null}),
        ],
        gifts: [
          buildGift(id: 1, peopleId: 1, eventId: 3, isPurchased: true),
          buildGift(id: 2, peopleId: 1, eventId: 3),
        ],
      );

      final birth = userData.occurrences.single.onlyParticipant!;

      expect(birth.gifts.map((gift) => gift.id), [1]);
      expect(birth.ideas.map((gift) => gift.id), [2]);
    });

    test('Gives the gifts of a person at a stage', () {
      final userData = buildUserData(
        peoples: [marie, paul],
        events: [
          buildChristmas(peopleIds: [1, 2]),
        ],
        gifts: [
          buildGift(id: 1, peopleId: 1),
          buildGift(id: 2, peopleId: 1, eventId: 1, year: 2026),
          buildGift(id: 3, peopleId: 2),
        ],
      );

      expect(userData.giftsOf(1, GiftStage.idea).map((gift) => gift.id), [1]);
      expect(userData.giftsOf(1, GiftStage.toBuy).map((gift) => gift.id), [2]);
    });

    test('Adds an event just created, and keeps everything else', () {
      final userData = buildUserData(
        peoples: [marie],
        events: [
          buildChristmas(peopleIds: [1]),
        ],
        gifts: [buildGift(id: 1, peopleId: 1)],
      );
      final housewarming = buildEvent(
        id: 7,
        type: EventType.housewarming,
        nextDates: {1: DateTime(2027, 3, 14)},
      );

      final updatedUserData = userData.withEvent(housewarming);

      expect(updatedUserData.events.map((event) => event.id), [1, 7]);
      expect(updatedUserData.findEvent(7), housewarming);
      expect(updatedUserData.peoples, userData.peoples);
      expect(updatedUserData.gifts, userData.gifts);
      expect(userData.events.map((event) => event.id), [1]);
    });
  });

  group('People', () {
    test(
      'Gives the age in full years, unless nobody knows the year of birth',
      () {
        final people = buildPeople(id: 1, dateOfBirth: DateTime(1990, 12, 3));

        expect(people.ageAt(DateTime(2026, 12, 2)), 35);
        expect(people.ageAt(DateTime(2026, 12, 3)), 36);
        expect(people.ageReachedIn(2026), 36);
        expect(buildPeople(id: 2).ageAt(testDate), isNull);

        final withoutYear = people.copyWith(isBirthYearKnown: false);
        expect(withoutYear.ageAt(testDate), isNull);
        expect(withoutYear.ageReachedIn(2026), isNull);
      },
    );

    test('Writes the full name, or the first name alone', () {
      expect(
        buildPeople(id: 1, firstName: 'Alice', lastName: 'Martin').fullName,
        'Alice Martin',
      );
      expect(buildPeople(id: 2, firstName: 'Alice').fullName, 'Alice');
    });
  });

  test('sortPeoplesByName does not change the given list', () {
    final peoples = [paul, alice];

    sortPeoplesByName(peoples);

    expect(peoples, [paul, alice]);
  });
}
