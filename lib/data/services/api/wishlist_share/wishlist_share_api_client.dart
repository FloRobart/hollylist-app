import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishlistShareApiClient].
final wishlistShareApiClientProvider = Provider<WishlistShareApiClient>((ref) {
  return WishlistShareApiClient(apiClient: ref.read(apiClientProvider));
});

/// Client of the API of the secret link of each wishlist of the user (hollylist-api).
/// Whether a wishlist is shared comes with the wishlist itself.
class WishlistShareApiClient {
  const WishlistShareApiClient({required this.apiClient});

  final ApiClient apiClient;

  static String get _baseUrl => '${AppConfig.dataUrl}/wishlist_share';

  /// Creates a new link to a wishlist, which replaces the former one.
  /// [expiresOn] is its last day, as "YYYY-MM-DD", or null if it never expires.
  Future<Map<String, dynamic>> createShare(
    int wishlistId, {
    required String? expiresOn,
  }) async {
    final response = await apiClient.request(
      HttpMethod.post,
      '$_baseUrl/$wishlistId',
      body: {'expires_on': expiresOn},
    );
    return readJsonObject(response.data);
  }

  /// Changes the last day of the link of a wishlist. The link stays the same.
  Future<Map<String, dynamic>> updateShareExpiry(
    int wishlistId, {
    required String? expiresOn,
  }) async {
    final response = await apiClient.request(
      HttpMethod.put,
      '$_baseUrl/$wishlistId',
      body: {'expires_on': expiresOn},
    );
    return readJsonObject(response.data);
  }

  /// Stops sharing a wishlist: its link stops working.
  Future<void> deleteShare(int wishlistId) async {
    await apiClient.request(HttpMethod.delete, '$_baseUrl/$wishlistId');
  }
}
