import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/routing/routes.dart';

/* Pages reachable without being logged in, and useless once logged in */
const Set<String> _loginRoutes = {AppRoutes.login, AppRoutes.codeEntry};

/// Decides where to send the user from its session. Returns null if it can stay on [location].
/// The code of the application is not asked here: AppLockGate covers every page until it is typed,
/// and the page that was asked for is still there afterwards.
String? resolveRedirect({
  required AuthStatus authStatus,
  required String location,
}) {
  final isLoginRoute = _loginRoutes.contains(location);

  return switch (authStatus) {
    AuthStatus.unknown => null,
    AuthStatus.unauthenticated => isLoginRoute ? null : AppRoutes.login,
    AuthStatus.authenticated => isLoginRoute ? AppRoutes.home : null,
  };
}
