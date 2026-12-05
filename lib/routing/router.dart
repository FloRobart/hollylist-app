import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/routing/route_guard.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/auth/code_entry/widgets/code_entry_screen.dart';
import 'package:hollylist_app/ui/auth/login/widgets/login_screen.dart';
import 'package:hollylist_app/ui/core/ui/widgets/app_shell.dart';
import 'package:hollylist_app/ui/events/widgets/event_details_screen.dart';
import 'package:hollylist_app/ui/events/widgets/events_screen.dart';
import 'package:hollylist_app/ui/gifts/widgets/gifts_screen.dart';
import 'package:hollylist_app/ui/home/widgets/home_screen.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_details_screen.dart';
import 'package:hollylist_app/ui/peoples/widgets/peoples_screen.dart';
import 'package:hollylist_app/ui/profile/widgets/profile_screen.dart';
import 'package:hollylist_app/ui/shared_wishlists/widgets/shared_wishlist_screen.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_details_screen.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlists_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Provides the [GoRouter] of the application, which redirects according to the session.
/// A single router for the whole life of the application: it is told about the changes, instead
/// of being created again, which would lose the current page.
final routerProvider = Provider<GoRouter>((ref) {
  final stateChangeNotifier = ValueNotifier<int>(0);
  ref.listen(authNotifierProvider, (_, _) => stateChangeNotifier.value++);

  final router = GoRouter(
    initialLocation: AppRoutes.home,
    refreshListenable: stateChangeNotifier,
    /* Debug builds only: a release would log every page visited in the console */
    debugLogDiagnostics: kDebugMode,
    onException: (context, state, router) {
      router.go(AppRoutes.home);
    },

    redirect: (context, state) => resolveRedirect(
      authStatus: ref.read(authNotifierProvider),
      location: state.matchedLocation,
    ),

    routes: [
      _buildMainRoute(),
      GoRoute(path: AppRoutes.login, builder: (_, _) => const LoginScreen()),
      GoRoute(
        path: AppRoutes.codeEntry,
        builder: (_, _) => const CodeEntryScreen(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (_, _) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.peopleDetails,
        builder: (_, state) => PeopleDetailsScreen(peopleId: _readId(state)),
      ),
      GoRoute(path: AppRoutes.events, builder: (_, _) => const EventsScreen()),
      GoRoute(
        path: AppRoutes.eventDetails,
        builder: (_, state) => EventDetailsScreen(eventId: _readId(state)),
      ),
      GoRoute(
        path: AppRoutes.wishlistDetails,
        builder: (_, state) =>
            WishlistDetailsScreen(wishlistId: _readId(state)),
      ),
      GoRoute(
        path: AppRoutes.sharedWishlist,
        builder: (_, state) => SharedWishlistScreen(
          shareToken: state.pathParameters['token'] ?? '',
        ),
      ),
    ],
  );

  ref.onDispose(() {
    router.dispose();
    stateChangeNotifier.dispose();
  });

  return router;
});

/// The main pages, which keep their state when the user goes from one to another.
StatefulShellRoute _buildMainRoute() {
  return StatefulShellRoute.indexedStack(
    builder: (_, _, navigationShell) =>
        AppShell(navigationShell: navigationShell),
    branches: [
      StatefulShellBranch(
        routes: [
          GoRoute(path: AppRoutes.home, builder: (_, _) => const HomeScreen()),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.peoples,
            builder: (_, _) => const PeoplesScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.gifts,
            builder: (_, _) => const GiftsScreen(),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(
            path: AppRoutes.wishlists,
            builder: (_, _) => const WishlistsScreen(),
          ),
        ],
      ),
    ],
  );
}

/// The identifier at the end of the address, or null if it is not a number.
int? _readId(GoRouterState state) {
  return int.tryParse(state.pathParameters['id'] ?? '');
}
