import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [SharedWishlistApiClient].
final sharedWishlistApiClientProvider = Provider<SharedWishlistApiClient>((
  ref,
) {
  return SharedWishlistApiClient(apiClient: ref.read(apiClientProvider));
});

/// Client of the API of the wishlists shared with a secret link (hollylist-api).
/// The relatives have no session: every request goes without JWT, the token of the link is enough.
class SharedWishlistApiClient {
  const SharedWishlistApiClient({required this.apiClient});

  final ApiClient apiClient;

  static String _wishlistUrl(String shareToken) {
    return '${AppConfig.dataUrl}/shared_wishlists/$shareToken';
  }

  static String _reservationUrl(String shareToken, int wishId) {
    return '${_wishlistUrl(shareToken)}/wishes/$wishId/reservation';
  }

  /// Gets the name of the owner and its wishes, with their reservations.
  Future<Map<String, dynamic>> getSharedWishlist(String shareToken) async {
    final response = await apiClient.request(
      HttpMethod.get,
      _wishlistUrl(shareToken),
      authenticated: false,
    );
    return readJsonObject(response.data);
  }

  /// Reserves a wish. Returns the reserved wish, and the key that cancels the reservation.
  Future<Map<String, dynamic>> reserveWish(
    String shareToken,
    int wishId, {
    required String? reservedBy,
  }) async {
    final response = await apiClient.request(
      HttpMethod.post,
      _reservationUrl(shareToken, wishId),
      authenticated: false,
      body: {'reserved_by': reservedBy},
    );
    return readJsonObject(response.data);
  }

  /// Cancels a reservation with its key. Returns the wish, free again.
  Future<Map<String, dynamic>> cancelReservation(
    String shareToken,
    int wishId, {
    required String reservationKey,
  }) async {
    final response = await apiClient.request(
      HttpMethod.delete,
      _reservationUrl(shareToken, wishId),
      authenticated: false,
      body: {'reservation_key': reservationKey},
    );
    return readJsonObject(response.data);
  }
}
