import 'package:hollylist_app/data/models/wishlist_share/wishlist_share_dto.dart';
import 'package:hollylist_app/data/models/wishlist_share/wishlist_share_dto_mapper.dart';
import 'package:hollylist_app/data/models/wishlists/wishlist_dto.dart';
import 'package:hollylist_app/data/models/wishlists/wishlist_dto_mapper.dart';
import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert_mapper.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_occasion.dart';
import 'package:flutter_test/flutter_test.dart';

const Map<String, dynamic> _allYearWishlistJson = {
  'id': 1,
  'wishlist_name': null,
  'occasion_type': null,
  'occasion_year': null,
  'occasion_date': null,
  'share_token': null,
  'share_expires_on': null,
  'user_id': 42,
  'created_at': '2026-11-01T10:00:00.000Z',
  'updated_at': '2026-11-01T10:00:00.000Z',
};

void main() {
  group('Wishlist mappers', () {
    test('Reads a wishlist for the whole year, not shared', () {
      final wishlist = WishlistDto.fromJson(_allYearWishlistJson).toDomain();

      expect(wishlist.occasion, isNull);
      expect(wishlist.title, 'Toute l\'année');
      expect(wishlist.isShared, isFalse);
    });

    test('Reads the occasion of a wishlist, and until when its link works', () {
      final wishlist = WishlistDto.fromJson({
        ..._allYearWishlistJson,
        'occasion_type': 'christmas',
        'occasion_year': 2026,
        'occasion_date': '2026-12-25',
        'share_token': 'q3Xv9dK2pL0sT8wYbN4mZ1cR7eF6gH5jA2uI9oP3kQx',
        'share_expires_on': '2026-12-26',
      }).toDomain();

      expect(wishlist.title, 'Noël 2026');
      expect(wishlist.occasion?.date, DateTime(2026, 12, 25));
      expect(wishlist.isShared, isTrue);
      expect(wishlist.shareExpiresOn, DateTime(2026, 12, 26));
    });

    test('Leaves the date of Christmas to the API, which knows it', () {
      final json = WishlistUpsert(
        name: null,
        occasion: WishlistOccasion(
          type: EventType.christmas,
          year: 2026,
          date: DateTime(2026, 12, 25),
        ),
      ).toDto().toJson();

      expect(json, {
        'wishlist_name': null,
        'occasion_type': 'christmas',
        'occasion_year': 2026,
        'occasion_date': null,
      });
    });

    test('Sends the date the user chose for a housewarming', () {
      final json = WishlistUpsert(
        name: 'Crémaillère de l\'appartement',
        occasion: WishlistOccasion(
          type: EventType.housewarming,
          year: 2026,
          date: DateTime(2026, 12, 12),
        ),
      ).toDto().toJson();

      expect(json, {
        'wishlist_name': 'Crémaillère de l\'appartement',
        'occasion_type': 'housewarming',
        'occasion_year': 2026,
        'occasion_date': '2026-12-12',
      });
    });

    test('Sends a wishlist for the whole year without occasion', () {
      final json = const WishlistUpsert(
        name: null,
        occasion: null,
      ).toDto().toJson();

      expect(json, {
        'wishlist_name': null,
        'occasion_type': null,
        'occasion_year': null,
        'occasion_date': null,
      });
    });

    test('Reads a link that stopped being shared', () {
      final share = const WishlistShareDto(
        wishlistId: 3,
        shareToken: null,
        expiresOn: null,
      ).toDomain();

      expect(share.wishlistId, 3);
      expect(share.token, isNull);
      expect(share.expiresOn, isNull);
    });
  });
}
