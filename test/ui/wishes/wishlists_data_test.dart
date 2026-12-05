import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_occasion.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_texts.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlists_data.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import '../../test_data.dart';

Wishlist _buildWishlist(int id, {WishlistOccasion? occasion}) {
  return Wishlist(
    id: id,
    name: null,
    occasion: occasion,
    shareToken: null,
    shareExpiresOn: null,
  );
}

WishlistOccasion _buildOccasion(EventType type, int year, [DateTime? date]) {
  return WishlistOccasion(type: type, year: year, date: date);
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('fr_FR');
    Intl.defaultLocale = 'fr_FR';
  });

  group('sortWishlists', () {
    test(
      'Puts the occasions to come first, then the whole year, then the past',
      () {
        final allYear = _buildWishlist(1);
        final christmas2026 = _buildWishlist(
          2,
          occasion: _buildOccasion(
            EventType.christmas,
            2026,
            DateTime(2026, 12, 25),
          ),
        );
        final housewarming = _buildWishlist(
          3,
          occasion: _buildOccasion(EventType.housewarming, 2026),
        );
        final birthday = _buildWishlist(
          4,
          occasion: _buildOccasion(
            EventType.birthday,
            2026,
            DateTime(2026, 12, 12),
          ),
        );
        final easter2026 = _buildWishlist(
          5,
          occasion: _buildOccasion(
            EventType.easter,
            2026,
            DateTime(2026, 4, 5),
          ),
        );
        final christmas2025 = _buildWishlist(
          6,
          occasion: _buildOccasion(
            EventType.christmas,
            2025,
            DateTime(2025, 12, 25),
          ),
        );

        final sortedWishlists = sortWishlists([
          allYear,
          christmas2025,
          housewarming,
          easter2026,
          christmas2026,
          birthday,
        ], today: testDate);

        expect(sortedWishlists.map((wishlist) => wishlist.id), [
          4,
          2,
          3,
          1,
          5,
          6,
        ]);
      },
    );

    test('Splits the wishlists that are over from the others', () {
      final wishlistsData = WishlistsData(
        wishlists: [
          _buildWishlist(1),
          _buildWishlist(
            2,
            occasion: _buildOccasion(
              EventType.easter,
              2026,
              DateTime(2026, 4, 5),
            ),
          ),
        ],
        wishes: const [],
        today: testDate,
      );

      expect(wishlistsData.currentWishlists.map((wishlist) => wishlist.id), [
        1,
      ]);
      expect(wishlistsData.pastWishlists.map((wishlist) => wishlist.id), [2]);
    });
  });

  group('writeOccasionDate', () {
    test('Tells the day and the time left before an occasion to come', () {
      final christmas = _buildOccasion(
        EventType.christmas,
        2026,
        DateTime(2026, 12, 25),
      );

      expect(
        writeOccasionDate(christmas, today: testDate),
        'vendredi 25 décembre · dans 23 jours',
      );
    });

    test('Tells what is known without date', () {
      final housewarming = _buildOccasion(EventType.housewarming, 2026);

      expect(
        writeOccasionDate(housewarming, today: testDate),
        'Date à préciser',
      );
      expect(
        writeOccasionDate(housewarming, today: DateTime(2027, 1, 2)),
        'En 2026',
      );
      expect(
        writeOccasionDate(null, today: testDate),
        'Pour toutes les occasions',
      );
    });
  });

  group('writeLinkExpiry', () {
    test('Tells until when the link works', () {
      expect(
        writeLinkExpiry(DateTime(2026, 12, 26), today: testDate),
        'Le lien marche jusqu\'au samedi 26 décembre',
      );
      expect(writeLinkExpiry(null, today: testDate), 'Le lien n\'expire pas');
    });
  });
}
