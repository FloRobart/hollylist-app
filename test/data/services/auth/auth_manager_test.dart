import 'dart:convert';

import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Builds an unsigned JWT, valid for one hour.
String buildJwt() {
  final expiration =
      DateTime.now().millisecondsSinceEpoch ~/ 1000 +
      const Duration(hours: 1).inSeconds;
  String encode(Map<String, dynamic> part) =>
      base64Url.encode(utf8.encode(jsonEncode(part))).replaceAll('=', '');

  return '${encode({'alg': 'HS256'})}.${encode({'email': 'user@hollylist.fr', 'exp': expiration})}.signature';
}

/// Creates a container, then waits for the session to be read from the storage.
Future<ProviderContainer> createSettledContainer() async {
  final container = ProviderContainer();
  addTearDown(container.dispose);

  container.read(authNotifierProvider);
  for (var attempt = 0; attempt < 50; attempt++) {
    if (container.read(authNotifierProvider) != AuthStatus.unknown) break;
    await Future<void>.delayed(Duration.zero);
  }

  return container;
}

void main() {
  group('AuthManager', () {
    test('Knows that a session of the storage is not a new login', () async {
      SharedPreferences.setMockInitialValues({'jwt': buildJwt()});
      final container = await createSettledContainer();

      expect(container.read(authNotifierProvider), AuthStatus.authenticated);
      expect(
        container.read(authNotifierProvider.notifier).hasJustLoggedIn,
        isFalse,
      );
    });

    test('Remembers a login until the logout', () async {
      SharedPreferences.setMockInitialValues({});
      final container = await createSettledContainer();
      final authManager = container.read(authNotifierProvider.notifier);

      await authManager.login(buildJwt());
      expect(authManager.hasJustLoggedIn, isTrue);
      expect(authManager.getEmail, 'user@hollylist.fr');

      await authManager.logout();
      expect(authManager.hasJustLoggedIn, isFalse);
    });

    test('Does not take a new JWT of the same session for a login', () async {
      SharedPreferences.setMockInitialValues({'jwt': buildJwt()});
      final container = await createSettledContainer();
      final authManager = container.read(authNotifierProvider.notifier);

      await authManager.saveJwt(buildJwt());

      expect(authManager.hasJustLoggedIn, isFalse);
    });
  });
}
