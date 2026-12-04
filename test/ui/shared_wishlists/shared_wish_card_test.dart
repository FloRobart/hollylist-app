import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:hollylist_app/ui/shared_wishlists/widgets/shared_wish_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

const SharedWish _freeWish = SharedWish(
  id: 1,
  name: 'Livre de cuisine',
  description: null,
  price: 0,
  link: null,
  isReserved: false,
  reservedBy: null,
  isReservedByMe: false,
);

/// Shows a wish of a shared wishlist, and counts the taps on its buttons.
Future<Map<String, int>> pumpCard(
  WidgetTester tester,
  SharedWish wish, {
  bool isReservationShown = true,
}) async {
  final taps = {'reserve': 0, 'cancel': 0};

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: SharedWishCard(
          wish: wish,
          isReservationShown: isReservationShown,
          onReserve: () => taps['reserve'] = taps['reserve']! + 1,
          onCancelReservation: () => taps['cancel'] = taps['cancel']! + 1,
          onOpenLink: () {},
        ),
      ),
    ),
  );

  return taps;
}

void main() {
  group('SharedWishCard', () {
    testWidgets('Offers to reserve a free wish', (tester) async {
      final taps = await pumpCard(tester, _freeWish);

      await tester.tap(find.text('Je l\'offre'));

      expect(taps['reserve'], 1);
    });

    testWidgets('Tells who reserved a wish, without a way to take it', (
      tester,
    ) async {
      await pumpCard(
        tester,
        _freeWish.copyWith(isReserved: true, reservedBy: 'Mamie'),
      );

      expect(find.text('Déjà réservé par Mamie'), findsOneWidget);
      expect(find.text('Je l\'offre'), findsNothing);
      expect(find.text('Je ne l\'offre plus'), findsNothing);
    });

    testWidgets('Lets this device cancel its own reservation', (tester) async {
      final taps = await pumpCard(
        tester,
        _freeWish.copyWith(isReserved: true, isReservedByMe: true),
      );

      expect(find.text('Vous l\'offrez'), findsOneWidget);
      await tester.tap(find.text('Je ne l\'offre plus'));

      expect(taps['cancel'], 1);
    });

    testWidgets('Never shows the reservations to the owner of the wishlist', (
      tester,
    ) async {
      await pumpCard(
        tester,
        _freeWish.copyWith(isReserved: true, reservedBy: 'Mamie'),
        isReservationShown: false,
      );

      expect(find.textContaining('réservé'), findsNothing);
      expect(find.textContaining('Mamie'), findsNothing);
      expect(find.text('Je l\'offre'), findsNothing);
    });
  });
}
