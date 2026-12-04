import 'dart:convert';

import 'package:hollylist_app/config/shared_preferences_keys.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provides a [ReservationKeyStorage].
final reservationKeyStorageProvider = Provider<ReservationKeyStorage>((ref) {
  return const ReservationKeyStorage();
});

/// Keeps on the device the keys of the reservations made from it, so that it can cancel them.
/// The API only keeps their hash: a key lost here can no longer cancel its reservation.
/// Stored as JSON: `{ "token of the link": { "ID of the wish": "key" } }`.
class ReservationKeyStorage {
  const ReservationKeyStorage();

  /// The keys of the reservations made from this device on a shared wishlist, by ID of wish.
  Future<Map<int, String>> readKeys(String shareToken) async {
    final keysByWishlist = await _readAllKeys();
    final keysByWishId = keysByWishlist[shareToken] ?? {};

    return {
      for (final MapEntry(key: wishId, value: reservationKey)
          in keysByWishId.entries)
        int.parse(wishId): reservationKey,
    };
  }

  /// Keeps the key of a reservation just made from this device.
  Future<void> saveKey(
    String shareToken,
    int wishId,
    String reservationKey,
  ) async {
    final keysByWishlist = await _readAllKeys();
    final keysByWishId = keysByWishlist[shareToken] ?? {};

    keysByWishId['$wishId'] = reservationKey;
    keysByWishlist[shareToken] = keysByWishId;
    await _writeAllKeys(keysByWishlist);
  }

  /// Forgets the key of a reservation that was just cancelled.
  Future<void> removeKey(String shareToken, int wishId) {
    return _removeKeysWhere(
      shareToken,
      (reservedWishId) => reservedWishId == wishId,
    );
  }

  /// Keeps only the keys of the given wishes: the other reservations were cancelled, or their
  /// wish was deleted by its owner.
  Future<void> keepOnlyKeysOf(String shareToken, Set<int> wishIds) {
    return _removeKeysWhere(
      shareToken,
      (reservedWishId) => !wishIds.contains(reservedWishId),
    );
  }

  Future<void> _removeKeysWhere(
    String shareToken,
    bool Function(int wishId) isRemoved,
  ) async {
    final keysByWishlist = await _readAllKeys();
    final keysByWishId = keysByWishlist[shareToken];
    if (keysByWishId == null) return;

    keysByWishId.removeWhere((wishId, _) => isRemoved(int.parse(wishId)));
    if (keysByWishId.isEmpty) keysByWishlist.remove(shareToken);
    await _writeAllKeys(keysByWishlist);
  }

  Future<Map<String, Map<String, String>>> _readAllKeys() async {
    final prefs = await SharedPreferences.getInstance();
    final storedKeys = prefs.getString(SharedPreferencesKeys.reservationKeys);
    if (storedKeys == null) return {};

    final decodedKeys = jsonDecode(storedKeys) as Map<String, dynamic>;
    return {
      for (final MapEntry(key: shareToken, value: keysByWishId)
          in decodedKeys.entries)
        shareToken: Map<String, String>.from(keysByWishId as Map),
    };
  }

  Future<void> _writeAllKeys(
    Map<String, Map<String, String>> keysByWishlist,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      SharedPreferencesKeys.reservationKeys,
      jsonEncode(keysByWishlist),
    );
  }
}
