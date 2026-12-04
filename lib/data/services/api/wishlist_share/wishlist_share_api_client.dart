import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [WishlistShareApiClient].
final wishlistShareApiClientProvider = Provider<WishlistShareApiClient>((ref) {
  return WishlistShareApiClient(apiClient: ref.read(apiClientProvider));
});

/// Client of the API of the secret link that shares the wishlist of the user (hollylist-api).
class WishlistShareApiClient {
  const WishlistShareApiClient({required this.apiClient});

  final ApiClient apiClient;

  static String get _baseUrl => '${AppConfig.dataUrl}/wishlist_share';

  /// Gets the token of the link, or null if the wishlist is not shared.
  Future<String?> getShareToken() async {
    final response = await apiClient.request(HttpMethod.get, _baseUrl);
    return _readShareToken(response.data);
  }

  /// Creates a new link, which replaces the former one. Returns the token of the new link.
  Future<String> createShareToken() async {
    final response = await apiClient.request(HttpMethod.post, _baseUrl);
    final shareToken = _readShareToken(response.data);
    if (shareToken == null) throw const FormatException('Missing share token');

    return shareToken;
  }

  /// Stops sharing the wishlist: the link stops working.
  Future<void> deleteShare() async {
    await apiClient.request(HttpMethod.delete, _baseUrl);
  }

  String? _readShareToken(dynamic responseData) {
    return readJsonObject(responseData)['share_token'] as String?;
  }
}
