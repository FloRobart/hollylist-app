import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/routing/route_guard.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:flutter_test/flutter_test.dart';

const List<String> _applicationPages = [
  AppRoutes.home,
  AppRoutes.peoples,
  AppRoutes.gifts,
  AppRoutes.profile,
  AppRoutes.events,
  '/peoples/3',
  '/events/1',
];

const List<String> _loginPages = [AppRoutes.login, AppRoutes.codeEntry];

void main() {
  group('resolveRedirect', () {
    test('Keeps the page that was asked for while the session is unknown', () {
      for (final location in [..._applicationPages, ..._loginPages]) {
        expect(
          resolveRedirect(authStatus: AuthStatus.unknown, location: location),
          isNull,
        );
      }
    });

    test('Sends a logged out user to the login screen, whatever the page', () {
      for (final location in _applicationPages) {
        expect(
          resolveRedirect(
            authStatus: AuthStatus.unauthenticated,
            location: location,
          ),
          AppRoutes.login,
        );
      }
    });

    test('Lets a logged out user on the login and code screens', () {
      for (final location in _loginPages) {
        expect(
          resolveRedirect(
            authStatus: AuthStatus.unauthenticated,
            location: location,
          ),
          isNull,
        );
      }
    });

    test('Opens the application once logged in', () {
      for (final location in _loginPages) {
        expect(
          resolveRedirect(
            authStatus: AuthStatus.authenticated,
            location: location,
          ),
          AppRoutes.home,
        );
      }
    });

    test('Lets a logged in user go to any page of the application', () {
      for (final location in _applicationPages) {
        expect(
          resolveRedirect(
            authStatus: AuthStatus.authenticated,
            location: location,
          ),
          isNull,
        );
      }
    });
  });
}
