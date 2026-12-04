import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [PushSubscriptionApiClient].
final pushSubscriptionApiClientProvider = Provider<PushSubscriptionApiClient>((
  ref,
) {
  return PushSubscriptionApiClient(apiClient: ref.read(apiClientProvider));
});

/// Client of the API of the browsers that receive the reminders (hollylist-api).
class PushSubscriptionApiClient {
  const PushSubscriptionApiClient({required this.apiClient});

  final ApiClient apiClient;

  static String get _baseUrl => '${AppConfig.dataUrl}/push_subscriptions';

  /// Gets the public key a browser needs to subscribe, or null when the server sends no reminder.
  Future<String?> getPublicKey() async {
    final response = await apiClient.request(
      HttpMethod.get,
      '$_baseUrl/public_key',
    );
    return readJsonObject(response.data)['public_key'] as String?;
  }

  /// Subscribes a browser to the reminders.
  Future<void> addSubscription(Map<String, dynamic> body) async {
    await apiClient.request(HttpMethod.post, _baseUrl, body: body);
  }

  /// Unsubscribes a browser from the reminders.
  Future<void> deleteSubscription(String endpoint) async {
    await apiClient.request(
      HttpMethod.delete,
      _baseUrl,
      body: {'endpoint': endpoint},
    );
  }
}
