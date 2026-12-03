import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides an [EventApiClient].
final eventApiClientProvider = Provider<EventApiClient>((ref) {
  return EventApiClient(apiClient: ref.read(apiClientProvider));
});

/// Client of the API of the events of the user (hollylist-api).
class EventApiClient {
  const EventApiClient({required this.apiClient});

  final ApiClient apiClient;

  static String get _baseUrl => '${AppConfig.dataUrl}/events';

  /// Gets every event of the user, with its next date for each person it concerns.
  Future<List<Map<String, dynamic>>> getEvents() async {
    final response = await apiClient.request(HttpMethod.get, _baseUrl);
    return readJsonList(response.data);
  }

  /// Adds an event. Returns the created event, with its identifier.
  Future<Map<String, dynamic>> addEvent(Map<String, dynamic> body) async {
    final response = await apiClient.request(
      HttpMethod.post,
      _baseUrl,
      body: body,
    );
    return readJsonObject(response.data);
  }

  /// Replaces the content of an event. Returns the changed event.
  Future<Map<String, dynamic>> updateEvent(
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

  /// Deletes an event. Its gifts are kept, without event.
  Future<void> deleteEvent(int id) async {
    await apiClient.request(HttpMethod.delete, '$_baseUrl/$id');
  }
}
