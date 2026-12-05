import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_occasion.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test_data.dart';

Wishlist _buildWishlist({
  String? name,
  WishlistOccasion? occasion,
  String? shareToken,
  DateTime? shareExpiresOn,
}) {
  return Wishlist(
    id: 1,
    name: name,
    occasion: occasion,
    shareToken: shareToken,
    shareExpiresOn: shareExpiresOn,
  );
}

final WishlistOccasion _christmas2026 = WishlistOccasion(
  type: EventType.christmas,
  year: 2026,
  date: DateTime(2026, 12, 25),
);

void main() {
  group('WishlistOccasion', () {
    test('Is over once its date is past', () {
      expect(_christmas2026.isOver(testDate), isFalse);
      expect(_christmas2026.isOver(DateTime(2026, 12, 25)), isFalse);
      expect(_christmas2026.isOver(DateTime(2026, 12, 26)), isTrue);
    });

    test('Without date, is over once its whole year is past', () {
      const housewarming = WishlistOccasion(
        type: EventType.housewarming,
        year: 2026,
        date: null,
      );

      expect(housewarming.isOver(DateTime(2026, 12, 31)), isFalse);
      expect(housewarming.isOver(DateTime(2027, 1, 1)), isTrue);
    });
  });

  group('Wishlist', () {
    test('Is called by its name, its occasion, or the whole year', () {
      expect(_buildWishlist(name: 'Mes 30 ans').title, 'Mes 30 ans');
      expect(_buildWishlist(occasion: _christmas2026).title, 'Noël 2026');
      expect(_buildWishlist().title, 'Toute l\'année');
    });

    test('Has an expired link once its last day is past', () {
      final wishlist = _buildWishlist(
        shareToken: 'q3Xv9dK2pL0sT8wYbN4mZ1cR7eF6gH5jA2uI9oP3kQx',
        shareExpiresOn: DateTime(2026, 12, 26),
      );

      expect(wishlist.isLinkExpired(DateTime(2026, 12, 26)), isFalse);
      expect(wishlist.isLinkExpired(DateTime(2026, 12, 27)), isTrue);
    });

    test('Never has an expired link without last day, nor without link', () {
      final today = DateTime(2030, 1, 1);

      expect(_buildWishlist(shareToken: 'token').isLinkExpired(today), isFalse);
      expect(
        _buildWishlist(shareExpiresOn: DateTime(2026, 12, 26))
            .isLinkExpired(today),
        isFalse,
      );
    });
  });

  group('WishlistUpsert', () {
    test('Moves Christmas to the next year, its date left to the API', () {
      final nextYear = WishlistUpsert.fromWishlist(
        _buildWishlist(occasion: _christmas2026),
      ).forNextYear();

      expect(nextYear.occasion?.label, 'Noël 2027');
      expect(nextYear.occasion?.date, isNull);
    });

    test('Moves a chosen date to the same day of the next year', () {
      final birthday = WishlistOccasion(
        type: EventType.birthday,
        year: 2028,
        date: DateTime(2028, 2, 29),
      );

      final nextYear = WishlistUpsert.fromWishlist(
        _buildWishlist(name: 'Mes 30 ans', occasion: birthday),
      ).forNextYear();

      expect(nextYear.name, 'Mes 30 ans');
      expect(nextYear.occasion?.year, 2029);
      expect(nextYear.occasion?.date, DateTime(2029, 2, 28));
    });

    test('Keeps a wishlist for the whole year as it is', () {
      final wishlistUpsert = WishlistUpsert.fromWishlist(_buildWishlist());

      expect(wishlistUpsert.forNextYear(), wishlistUpsert);
    });

    test('Changes the year when it moves to another year, or to none', () {
      final christmas = _buildWishlist(occasion: _christmas2026);
      final nextChristmas = WishlistUpsert.fromWishlist(christmas)
          .forNextYear();
      const allYear = WishlistUpsert(name: null, occasion: null);

      expect(nextChristmas.changesYearOf(christmas), isTrue);
      expect(allYear.changesYearOf(christmas), isTrue);
    });

    test('Does not change the year for a new name or a new date', () {
      final christmas = _buildWishlist(occasion: _christmas2026);
      final renamed = WishlistUpsert.fromWishlist(christmas)
          .copyWith(name: 'Noël chez mamie');

      expect(renamed.changesYearOf(christmas), isFalse);

      /* A wishlist for the whole year had no year: no reservation was made for one */
      final christmasUpsert = WishlistUpsert.fromWishlist(christmas);
      expect(christmasUpsert.changesYearOf(_buildWishlist()), isFalse);
    });
  });
}
