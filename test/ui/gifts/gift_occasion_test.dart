import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_occasion.dart';
import 'package:hollylist_app/ui/core/ui/utils/web_link.dart';
import 'package:hollylist_app/ui/gifts/widgets/other_occasion_dialog.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_data.dart';

void main() {
  final christmas = buildChristmas();
  final birth = buildEvent(id: 4, type: EventType.birth, nextDates: {1: null});
  final userData = buildUserData(
    peoples: [buildPeople(id: 1, firstName: 'Marie')],
    events: [
      christmas,
      buildBirthdays(nextDates: {1: DateTime(2026, 12, 12)}),
      birth,
    ],
  );

  group('GiftOccasion', () {
    test('Names the occasion', () {
      expect(GiftOccasion.idea.label, 'Juste une idée');
      expect(GiftOccasion(event: christmas, year: 2026).label, 'Noël 2026');
      expect(GiftOccasion(event: christmas).label, 'Noël (sans date)');
      expect(GiftOccasion(event: birth).label, 'Naissance');
      expect(const GiftOccasion(year: 2024).label, '2024');
    });

    test('Is the same for the same event and the same year', () {
      expect(
        GiftOccasion(event: christmas, year: 2026),
        GiftOccasion(event: christmas.copyWith(name: 'Noël'), year: 2026),
      );
      expect(
        GiftOccasion(event: christmas, year: 2026),
        isNot(GiftOccasion(event: christmas, year: 2025)),
      );
    });

    test('Follows the date of an event that happens once', () {
      final wedding = buildEvent(
        id: 5,
        type: EventType.wedding,
        date: DateTime(2027, 6, 12),
        nextDate: DateTime(2027, 6, 12),
      );
      final gift = buildGift(id: 1, peopleId: 1, eventId: 5, year: 2026);

      final occasion = GiftOccasion.ofGift(
        gift,
        buildUserData(events: [wedding]),
      );

      expect(occasion.year, 2027);
    });

    test('Stays an idea for an event that happens once', () {
      final gift = buildGift(id: 1, peopleId: 1, eventId: 4);

      expect(GiftOccasion.ofGift(gift, userData).year, isNull);
    });
  });

  group('GiftOccasion.nextOf', () {
    test('Takes the next date of a yearly event for the person', () {
      final birthdays = buildBirthdays(
        nextDates: {1: DateTime(2027, 3, 10), 2: DateTime(2026, 12, 20)},
      );

      expect(GiftOccasion.nextOf(birthdays, 1).label, 'Anniversaire 2027');
    });

    test(
      'Takes the next date of the event for a person it does not concern',
      () {
        final christmasForMarie = buildChristmas(peopleIds: [1]);

        expect(GiftOccasion.nextOf(christmasForMarie, 2).year, 2026);
      },
    );

    test('Keeps the date of an event that happened once, even over', () {
      final pastWedding = buildEvent(
        id: 6,
        type: EventType.wedding,
        date: DateTime(2025, 6, 12),
        nextDates: {1: null},
      );

      expect(GiftOccasion.nextOf(pastWedding, 1).year, 2025);
    });

    test('Is the occasion offered for the next date of the event', () {
      final occasions = findGiftOccasions(
        userData: userData,
        peopleId: 1,
        chosenOccasion: GiftOccasion.nextOf(christmas, 1),
      );

      expect(
        occasions.where((occasion) => occasion.event == christmas),
        hasLength(1),
      );
    });
  });

  group('findGiftOccasions', () {
    test('Offers an idea first, then the next events of the person', () {
      final occasions = findGiftOccasions(
        userData: userData,
        peopleId: 1,
        chosenOccasion: GiftOccasion.idea,
      );

      expect(occasions.map((occasion) => occasion.label), [
        'Juste une idée',
        'Anniversaire 2026',
        'Noël 2026',
        'Naissance',
      ]);
    });

    test('Keeps offering the chosen occasion, even in the past', () {
      final occasions = findGiftOccasions(
        userData: userData,
        peopleId: 1,
        chosenOccasion: GiftOccasion(event: christmas, year: 2020),
      );

      expect(occasions.last.label, 'Noël 2020');
    });
  });

  group('giftYearOptions', () {
    test('Offers the next years and the previous ones, then no year', () {
      final options = giftYearOptions(null, 2026);

      expect(options.first, 2028);
      expect(options[options.length - 2], 1996);
      expect(options.last, isNull);
    });

    test('Always offers the year already chosen, even far in the past', () {
      expect(giftYearOptions(1980, 2026), contains(1980));
    });
  });

  group('parseWebLink', () {
    test('Reads the address of a web page, with or without its scheme', () {
      expect(
        parseWebLink('https://example.com/livre?page=2').toString(),
        'https://example.com/livre?page=2',
      );
      expect(
        parseWebLink(' www.example.com/livre ').toString(),
        'https://www.example.com/livre',
      );
    });

    test('Never opens anything else than a web page', () {
      for (final link in [
        'javascript://example.com/%0Aalert(1)',
        'javascript:alert(1)',
        'file:///etc/passwd',
        'intent://example.com#Intent;end',
        'tel:+33612345678',
        'une boutique près de chez moi',
        '',
      ]) {
        expect(parseWebLink(link), isNull, reason: link);
      }
    });
  });
}
