import 'package:hollylist_app/data/models/shared_wishlists/reservation_dto.dart';
import 'package:hollylist_app/data/models/shared_wishlists/shared_wishlist_dto.dart';
import 'package:hollylist_app/data/models/shared_wishlists/shared_wishlist_dto_mapper.dart';
import 'package:hollylist_app/data/models/wishes/wish_dto.dart';
import 'package:hollylist_app/data/models/wishes/wish_dto_mapper.dart';
import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/domain/models/wishes/upsert/wish_upsert.dart';
import 'package:hollylist_app/domain/models/wishes/upsert/wish_upsert_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

const Map<String, dynamic> _sharedWishJson = {
  'id': 1,
  'wish_name': 'Livre de cuisine',
  'wish_description': null,
  'price': 29.9,
  'link': null,
  'is_reserved': true,
  'reserved_by': 'Mamie',
};

void main() {
  group('Wish mappers', () {
    test('Reads a wish of the API, with a price written without decimals', () {
      final wish = WishDto.fromJson({
        'id': 1,
        'wish_name': 'Livre de cuisine',
        'wish_description': 'En français',
        'price': 30,
        'link': 'https://example.com/livre',
        'wishlist_id': 7,
        'user_id': 42,
        'created_at': '2026-11-01T10:00:00.000Z',
        'updated_at': '2026-11-01T10:00:00.000Z',
      }).toDomain();

      expect(wish.name, 'Livre de cuisine');
      expect(wish.description, 'En français');
      expect(wish.price, 30.0);
      expect(wish.link, 'https://example.com/livre');
      expect(wish.wishlistId, 7);
    });

    test('Sends a new wish with its wishlist, a changed one without it', () {
      const wishUpsert = WishUpsert(
        name: 'Livre de cuisine',
        description: null,
        price: 29.9,
        link: null,
      );
      const changedWishJson = {
        'wish_name': 'Livre de cuisine',
        'wish_description': null,
        'price': 29.9,
        'link': null,
      };

      expect(wishUpsert.toDto(wishlistId: 7).toJson(), {
        ...changedWishJson,
        'wishlist_id': 7,
      });
      expect(wishUpsert.toDto().toJson(), changedWishJson);
    });
  });

  group('Shared wishlist mappers', () {
    test('Knows the reservations made from this device, and only them', () {
      final sharedWishlist = SharedWishlistDto.fromJson({
        'owner_name': 'Floris',
        'wishes': [
          _sharedWishJson,
          {..._sharedWishJson, 'id': 2, 'reserved_by': null},
          {..._sharedWishJson, 'id': 3, 'is_reserved': false},
        ],
      }).toDomain(wishIdsReservedByMe: {2, 3});

      expect(sharedWishlist.ownerName, 'Floris');
      expect(sharedWishlist.hasTitle, isFalse);
      expect(
        sharedWishlist.wishes.map((wish) => wish.isReservedByMe).toList(),
        [false, true, false],
      );
      expect(sharedWishlist.wishes.first.reservedBy, 'Mamie');
    });

    test('Reads the name and the occasion of the wishlist', () {
      final sharedWishlist = SharedWishlistDto.fromJson({
        'owner_name': 'Floris',
        'wishlist_name': 'Crémaillère de l\'appartement',
        'occasion_type': 'housewarming',
        'occasion_year': 2026,
        'occasion_date': '2026-12-12',
        'wishes': <Map<String, dynamic>>[],
      }).toDomain(wishIdsReservedByMe: {});

      expect(sharedWishlist.title, 'Crémaillère de l\'appartement');
      expect(sharedWishlist.occasion?.type, EventType.housewarming);
      expect(sharedWishlist.occasion?.label, 'Crémaillère 2026');
      expect(sharedWishlist.occasion?.date, DateTime(2026, 12, 12));
    });

    test('Reads the key that cancels a reservation', () {
      final reservation = ReservationDto.fromJson({
        'wish': _sharedWishJson,
        'reservation_key': 'Zp4Lk8sQ2wE6rT0yU3iO7pA1sD5fG9hJ2kL6zX0cV4b',
      });

      expect(reservation.wish.id, 1);
      expect(
        reservation.reservationKey,
        'Zp4Lk8sQ2wE6rT0yU3iO7pA1sD5fG9hJ2kL6zX0cV4b',
      );
    });

    test('Replaces a wish of the list by its new state', () {
      final sharedWishlist = SharedWishlistDto.fromJson({
        'owner_name': 'Floris',
        'wishes': [
          _sharedWishJson,
          {..._sharedWishJson, 'id': 2, 'is_reserved': false},
        ],
      }).toDomain(wishIdsReservedByMe: {});

      final freedWish = sharedWishlist.wishes.first.copyWith(
        isReserved: false,
        reservedBy: null,
      );
      final changedWishlist = sharedWishlist.withWish(freedWish);

      expect(changedWishlist.wishes.first, freedWish);
      expect(changedWishlist.wishes.last, sharedWishlist.wishes.last);
    });
  });
}
