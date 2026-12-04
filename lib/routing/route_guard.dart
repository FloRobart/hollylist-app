import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/routing/routes.dart';

/* Pages reachable without being logged in, and useless once logged in */
const Set<String> _loginRoutes = {AppRoutes.login, AppRoutes.codeEntry};

/// Whether a page can be opened by anyone, logged in or not, without the code of the application:
/// a wishlist shared with a secret link, opened by a relative of its owner.
bool isPublicRoute(String location) {
  return location.startsWith(AppRoutes.sharedWishlistPrefix);
}

/// Decides where to send the user from its session. Returns null if it can stay on [location].
/// The code of the application is not asked here: AppLockGate covers every page until it is typed,
/// and the page that was asked for is still there afterwards.
String? resolveRedirect({
  required AuthStatus authStatus,
  required String location,
}) {
  if (isPublicRoute(location)) return null;

  final isLoginRoute = _loginRoutes.contains(location);

  return switch (authStatus) {
    AuthStatus.unknown => null,
    AuthStatus.unauthenticated => isLoginRoute ? null : AppRoutes.login,
    AuthStatus.authenticated => isLoginRoute ? AppRoutes.home : null,
  };
}
