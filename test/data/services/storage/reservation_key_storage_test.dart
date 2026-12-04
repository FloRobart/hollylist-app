import 'package:hollylist_app/data/services/storage/reservation_key_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _firstShareToken = 'q3Xv9dK2pL0sT8wYbN4mZ1cR7eF6gH5jA2uI9oP3kQx';
const String _secondShareToken = 'Zp4Lk8sQ2wE6rT0yU3iO7pA1sD5fG9hJ2kL6zX0cV4b';

void main() {
  const storage = ReservationKeyStorage();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('ReservationKeyStorage', () {
    test('Keeps the keys of each shared wishlist apart', () async {
      await storage.saveKey(_firstShareToken, 1, 'first key');
      await storage.saveKey(_firstShareToken, 2, 'second key');
      await storage.saveKey(_secondShareToken, 1, 'other key');

      expect(await storage.readKeys(_firstShareToken), {
        1: 'first key',
        2: 'second key',
      });
      expect(await storage.readKeys(_secondShareToken), {1: 'other key'});
    });

    test('Has no key for a wishlist never opened on this device', () async {
      expect(await storage.readKeys(_firstShareToken), isEmpty);
    });

    test('Forgets the key of a cancelled reservation only', () async {
      await storage.saveKey(_firstShareToken, 1, 'first key');
      await storage.saveKey(_firstShareToken, 2, 'second key');

      await storage.removeKey(_firstShareToken, 1);

      expect(await storage.readKeys(_firstShareToken), {2: 'second key'});
    });

    test('Forgets the keys of the reservations that no longer exist', () async {
      await storage.saveKey(_firstShareToken, 1, 'first key');
      await storage.saveKey(_firstShareToken, 2, 'second key');
      await storage.saveKey(_secondShareToken, 1, 'other key');

      await storage.keepOnlyKeysOf(_firstShareToken, {2});

      expect(await storage.readKeys(_firstShareToken), {2: 'second key'});
      expect(await storage.readKeys(_secondShareToken), {1: 'other key'});
    });
  });
}
