import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/ui/home/view_models/home_sections.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_data.dart';

void main() {
  final sections = HomeSections(
    buildUserData(
      peoples: [
        buildPeople(id: 1, firstName: 'Marie'),
        buildPeople(id: 2, firstName: 'Paul'),
        buildPeople(id: 3, firstName: 'Alice'),
      ],
      events: [
        buildChristmas(peopleIds: [1, 2]),
        buildBirthdays(
          nextDates: {
            1: DateTime(2027, 1, 2),
            2: DateTime(2027, 1, 3),
            3: null,
          },
        ),
        buildEvent(id: 4, type: EventType.birth, nextDates: {3: null}),
      ],
    ),
  );

  group('HomeSections', () {
    test('Shows first the events of the coming month', () {
      expect(sections.close.map((occurrence) => occurrence.title), [
        'Noël',
        'Anniversaire de Marie',
      ]);
    });

    test('Keeps the further ones for later', () {
      expect(sections.later.map((occurrence) => occurrence.title), [
        'Anniversaire de Paul',
      ]);
    });

    test('Shows the events without date, except the birthdays', () {
      expect(sections.withoutDate.map((occurrence) => occurrence.title), [
        'Naissance d\'Alice',
      ]);
    });
  });
}
