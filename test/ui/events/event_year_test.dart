import 'package:hollylist_app/ui/events/view_models/event_year.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_data.dart';

void main() {
  final christmas = buildChristmas(peopleIds: [1]);
  final userData = buildUserData(
    peoples: [
      buildPeople(id: 1, firstName: 'Marie'),
      buildPeople(id: 2, firstName: 'Paul'),
    ],
    events: [christmas],
    gifts: [
      buildGift(id: 1, peopleId: 1, eventId: 1, year: 2026, price: 20),
      buildGift(id: 2, peopleId: 1, eventId: 1, year: 2025, price: 30),
      buildGift(id: 3, peopleId: 2, eventId: 1, year: 2025, price: 12.5),
    ],
  );

  EventYear buildYear(int year) {
    return EventYear(event: christmas, year: year, userData: userData);
  }

  group('EventYear', () {
    test('Only counts the gifts of the year', () {
      expect(buildYear(2026).giftsCount, 1);
      expect(buildYear(2026).totalPrice, 20);
      expect(buildYear(2025).totalPrice, 42.5);
    });

    test(
      'Keeps the people who had a gift that year, but are no longer concerned',
      () {
        expect(
          buildYear(2026).participants
              .map((participant) => participant.people.firstName),
          ['Marie'],
        );
        expect(
          buildYear(2025).participants
              .map((participant) => participant.people.firstName),
          ['Marie', 'Paul'],
        );
      },
    );
  });
}
