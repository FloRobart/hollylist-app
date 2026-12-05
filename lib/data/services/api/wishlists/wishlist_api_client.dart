import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishlistApiClient].
final wishlistApiClientProvider = Provider<WishlistApiClient>((ref) {
  return WishlistApiClient(apiClient: ref.read(apiClientProvider));
});

/// Client of the API of the wishlists of the user (hollylist-api).
class WishlistApiClient {
  const WishlistApiClient({required this.apiClient});

  final ApiClient apiClient;

  static String get _baseUrl => '${AppConfig.dataUrl}/wishlists';

  /// Gets every wishlist of the user, with the secret link that shares it.
  Future<List<Map<String, dynamic>>> getWishlists() async {
    final response = await apiClient.request(HttpMethod.get, _baseUrl);
    return readJsonList(response.data);
  }

  /// Creates a wishlist. Returns the created wishlist, with its identifier.
  Future<Map<String, dynamic>> addWishlist(Map<String, dynamic> body) async {
    final response = await apiClient.request(
      HttpMethod.post,
      _baseUrl,
      body: body,
    );
    return readJsonObject(response.data);
  }

  /// Replaces the fields of a wishlist. Returns the updated wishlist.
  Future<Map<String, dynamic>> updateWishlist(
    int id,
    Map<String, dynamic> body,
  ) async {
    final response = await apiClient.request(
      HttpMethod.put,
      '$_baseUrl/$id',
      body: body,
    );
    return readJsonObject(response.data);
  }

  /// Deletes a wishlist, with its wishes and its link.
  Future<void> deleteWishlist(int id) async {
    await apiClient.request(HttpMethod.delete, '$_baseUrl/$id');
  }
}
