/// The pages of the application.
class AppRoutes {
  AppRoutes._();

  /* Main pages */
  static const String home = '/';
  static const String peoples = '/peoples';
  static const String gifts = '/gifts';
  static const String wishlists = '/wishlists';

  /* Auth */
  static const String login = '/login';
  static const String codeEntry = '/code_entry';

  /* Profile */
  static const String profile = '/profile';

  /* People */
  static const String peopleDetails = '/peoples/:id';
  static String peopleDetailsOf(int peopleId) => '/peoples/$peopleId';

  /* Wishlists */
  static const String wishlistDetails = '/wishlists/:id';
  static String wishlistDetailsOf(int wishlistId) => '/wishlists/$wishlistId';

  /* Events */
  static const String events = '/events';
  static const String eventDetails = '/events/:id';
  static String eventDetailsOf(int eventId) => '/events/$eventId';

  /* Shared wishlists: opened by the relatives with a secret link, without session nor code */
  static const String sharedWishlistPrefix = '/shared/';
  static const String sharedWishlist = '$sharedWishlistPrefix:token';
  static String sharedWishlistOf(String shareToken) =>
      '$sharedWishlistPrefix$shareToken';
}
