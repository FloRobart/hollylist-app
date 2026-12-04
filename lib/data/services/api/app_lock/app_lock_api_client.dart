import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides an [AppLockApiClient].
final appLockApiClientProvider = Provider<AppLockApiClient>((ref) {
  return AppLockApiClient(apiClient: ref.read(apiClientProvider));
});

/// Client of the API of the code that locks the application (hollylist-api).
class AppLockApiClient {
  const AppLockApiClient({required this.apiClient});

  final ApiClient apiClient;

  static String get _baseUrl => '${AppConfig.dataUrl}/app_lock';

  /// Tells whether the user has chosen a code.
  Future<bool> isCodeSet() async {
    final response = await apiClient.request(HttpMethod.get, _baseUrl);
    return readJsonObject(response.data)['is_code_set'] as bool;
  }

  /// Checks a code typed by the user. Returns the result of the check.
  Future<Map<String, dynamic>> verifyCode(String code) async {
    final response = await apiClient.request(
      HttpMethod.post,
      '$_baseUrl/verify',
      body: {'code': code},
    );
    return readJsonObject(response.data);
  }

  /// Chooses the code of a user who has none.
  Future<void> setCode(String code) async {
    await apiClient.request(HttpMethod.post, _baseUrl, body: {'code': code});
  }

  /// Changes the code. Returns the result of the check of the current code.
  Future<Map<String, dynamic>> changeCode(
    String currentCode,
    String newCode,
  ) async {
    final response = await apiClient.request(
      HttpMethod.put,
      _baseUrl,
      body: {'current_code': currentCode, 'new_code': newCode},
    );
    return readJsonObject(response.data);
  }

  /// Forgets the code. The server only accepts it soon after a login.
  Future<void> deleteCode() async {
    await apiClient.request(HttpMethod.delete, _baseUrl);
  }
}
