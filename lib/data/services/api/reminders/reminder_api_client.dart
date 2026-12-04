import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides a [ReminderApiClient].
final reminderApiClientProvider = Provider<ReminderApiClient>((ref) {
  return ReminderApiClient(apiClient: ref.read(apiClientProvider));
});

/// Client of the API of the reminders of the user (hollylist-api).
class ReminderApiClient {
  const ReminderApiClient({required this.apiClient});

  final ApiClient apiClient;

  /// Gets the reminders to come, from the closest to the furthest.
  Future<List<Map<String, dynamic>>> getReminders() async {
    final response = await apiClient.request(
      HttpMethod.get,
      '${AppConfig.dataUrl}/reminders',
    );
    return readJsonList(response.data);
  }
}
