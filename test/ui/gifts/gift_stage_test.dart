import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_data.dart';

GiftStage findStage(Gift gift, {Event? event}) {
  return findGiftStage(gift, event: event, today: testDate);
}

void main() {
  final christmas = buildChristmas();

  group('findGiftStage', () {
    test('Is an idea without date, purchase done nor planned', () {
      expect(findStage(buildGift(id: 1, peopleId: 1)), GiftStage.idea);
      expect(
        findStage(buildGift(id: 1, peopleId: 1, eventId: 1), event: christmas),
        GiftStage.idea,
      );
    });

    test('Is to buy, then purchased, for an event to come', () {
      final gift = buildGift(id: 1, peopleId: 1, eventId: 1, year: 2026);

      expect(findStage(gift, event: christmas), GiftStage.toBuy);
      expect(
        findStage(gift.copyWith(isPurchased: true), event: christmas),
        GiftStage.purchased,
      );
    });

    test('Is to buy with a planned purchase, even without event', () {
      expect(
        findStage(
          buildGift(id: 1, peopleId: 1, purchaseDate: DateTime(2026, 12, 10)),
        ),
        GiftStage.toBuy,
      );
    });

    test('Is purchased without event: it waits for an occasion', () {
      expect(
        findStage(buildGift(id: 1, peopleId: 1, isPurchased: true)),
        GiftStage.purchased,
      );
    });

    test('Is given once its event is over, purchased or not', () {
      final gift = buildGift(id: 1, peopleId: 1, eventId: 1, year: 2025);

      expect(findStage(gift, event: christmas), GiftStage.given);
      expect(
        findStage(gift.copyWith(isPurchased: true), event: christmas),
        GiftStage.given,
      );
    });

    test('Is given after a birthday, even earlier in the same year', () {
      final birthdays = buildBirthdays(nextDates: {1: DateTime(2027, 3, 4)});

      expect(
        findStage(
          buildGift(id: 1, peopleId: 1, eventId: 2, year: 2026),
          event: birthdays,
        ),
        GiftStage.given,
      );
      expect(
        findStage(
          buildGift(id: 1, peopleId: 1, eventId: 2, year: 2027),
          event: birthdays,
        ),
        GiftStage.toBuy,
      );
    });

    test('Is given after an event that happened once', () {
      final gift = buildGift(id: 1, peopleId: 1, eventId: 3, year: 2026);
      final wedding = buildEvent(id: 3, date: DateTime(2026, 6, 13));
      final weddingToCome = buildEvent(
        id: 3,
        date: DateTime(2027, 6, 12),
        nextDate: DateTime(2027, 6, 12),
      );

      expect(findStage(gift, event: wedding), GiftStage.given);
      expect(findStage(gift, event: weddingToCome), GiftStage.toBuy);
    });

    test('Follows the year without event', () {
      expect(
        findStage(buildGift(id: 1, peopleId: 1, year: 2025)),
        GiftStage.given,
      );
      expect(
        findStage(buildGift(id: 1, peopleId: 1, year: 2026)),
        GiftStage.toBuy,
      );
    });
  });
}
