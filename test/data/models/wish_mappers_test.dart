import 'package:hollylist_app/data/models/shared_wishlists/reservation_dto.dart';
import 'package:hollylist_app/data/models/shared_wishlists/shared_wishlist_dto.dart';
import 'package:hollylist_app/data/models/shared_wishlists/shared_wishlist_dto_mapper.dart';
import 'package:hollylist_app/data/models/wishes/wish_dto.dart';
import 'package:hollylist_app/data/models/wishes/wish_dto_mapper.dart';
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
        'user_id': 42,
        'created_at': '2026-11-01T10:00:00.000Z',
        'updated_at': '2026-11-01T10:00:00.000Z',
      }).toDomain();

      expect(wish.name, 'Livre de cuisine');
      expect(wish.description, 'En français');
      expect(wish.price, 30.0);
      expect(wish.link, 'https://example.com/livre');
    });

    test('Sends a wish with the names of the fields of the API', () {
      final json = const WishUpsert(
        name: 'Livre de cuisine',
        description: null,
        price: 29.9,
        link: null,
      ).toDto().toJson();

      expect(json, {
        'wish_name': 'Livre de cuisine',
        'wish_description': null,
        'price': 29.9,
        'link': null,
      });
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
      expect(
        sharedWishlist.wishes.map((wish) => wish.isReservedByMe).toList(),
        [false, true, false],
      );
      expect(sharedWishlist.wishes.first.reservedBy, 'Mamie');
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
