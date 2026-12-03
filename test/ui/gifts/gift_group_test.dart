import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_group.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_data.dart';

void main() {
  final userData = buildUserData(
    peoples: [
      buildPeople(id: 1, firstName: 'Marie'),
      buildPeople(id: 2, firstName: 'Alice'),
    ],
    events: [
      buildChristmas(peopleIds: [1, 2]),
      buildBirthdays(
        nextDates: {1: DateTime(2026, 12, 12), 2: DateTime(2027, 5, 1)},
      ),
      buildEvent(
        id: 3,
        type: EventType.housewarming,
        name: 'Crémaillère',
        date: DateTime(2026, 12, 19),
        nextDate: DateTime(2026, 12, 19),
        nextDates: {1: DateTime(2026, 12, 19)},
      ),
    ],
  );

  group('groupGiftsByOccasion', () {
    test('Puts the closest event first, and the gifts without event last', () {
      final groups = groupGiftsByOccasion([
        buildGift(id: 1, peopleId: 1, isPurchased: true),
        buildGift(id: 2, peopleId: 1, eventId: 1, year: 2026, price: 20),
        buildGift(id: 3, peopleId: 2, eventId: 1, year: 2026, price: 5),
        buildGift(id: 4, peopleId: 1, eventId: 3, year: 2026),
        buildGift(id: 5, peopleId: 1, eventId: 2, year: 2026),
      ], userData);

      expect(groups.map((group) => writeGroupTitle(group, today: testDate)), [
        'Anniversaire de Marie · dans 10 jours',
        'Crémaillère · dans 17 jours',
        'Noël 2026 · dans 23 jours',
        'Sans événement',
      ]);
      expect(groups[2].gifts.map((gift) => gift.id), [2, 3]);
      expect(groups[2].totalPrice, 25);
    });

    test('Separates the birthdays of different people', () {
      final groups = groupGiftsByOccasion([
        buildGift(id: 1, peopleId: 2, eventId: 2, year: 2027),
        buildGift(id: 2, peopleId: 1, eventId: 2, year: 2026),
      ], userData);

      expect(groups.map((group) => group.title), [
        'Anniversaire de Marie',
        'Anniversaire d\'Alice',
      ]);
    });
  });

  test('groupGiftsByPeople leaves out the people without gift', () {
    final groups = groupGiftsByPeople([
      buildGift(id: 1, peopleId: 1),
      buildGift(id: 2, peopleId: 1),
    ], userData);

    expect(groups.single.title, 'Marie');
    expect(groups.single.gifts.length, 2);
  });

  test('groupGiftsByYear puts the latest year first', () {
    final groups = groupGiftsByYear([
      buildGift(id: 1, peopleId: 1, year: 2024),
      buildGift(id: 2, peopleId: 1, year: 2025),
      /* Without year, the one of the purchase is used */
      buildGift(
        id: 3,
        peopleId: 1,
        isPurchased: true,
        purchaseDate: DateTime(2025, 6),
      ),
    ]);

    expect(groups.map((group) => group.title), ['2025', '2024']);
    expect(groups.first.gifts.map((gift) => gift.id), [2, 3]);
  });
}
