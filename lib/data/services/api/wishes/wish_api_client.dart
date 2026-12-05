import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishApiClient].
final wishApiClientProvider = Provider<WishApiClient>((ref) {
  return WishApiClient(apiClient: ref.read(apiClientProvider));
});

/// Client of the API of the wishes of the user, of all its wishlists (hollylist-api).
class WishApiClient {
  const WishApiClient({required this.apiClient});

  final ApiClient apiClient;

  static String get _baseUrl => '${AppConfig.dataUrl}/wishes';

  /// Gets every wish of the user.
  Future<List<Map<String, dynamic>>> getWishes() async {
    final response = await apiClient.request(HttpMethod.get, _baseUrl);
    return readJsonList(response.data);
  }

  /// Adds a wish. Returns the created wish, with its identifier.
  Future<Map<String, dynamic>> addWish(Map<String, dynamic> body) async {
    final response = await apiClient.request(
      HttpMethod.post,
      _baseUrl,
      body: body,
    );
    return readJsonObject(response.data);
  }

  /// Replaces the fields of a wish. Returns the updated wish.
  Future<Map<String, dynamic>> updateWish(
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

  /// Deletes a wish.
  Future<void> deleteWish(int id) async {
    await apiClient.request(HttpMethod.delete, '$_baseUrl/$id');
  }
}
