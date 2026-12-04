/// The pages of the application.
class AppRoutes {
  AppRoutes._();

  /* Main pages */
  static const String home = '/';
  static const String peoples = '/peoples';
  static const String gifts = '/gifts';

  /* Auth */
  static const String login = '/login';
  static const String codeEntry = '/code_entry';

  /* Profile */
  static const String profile = '/profile';

  /* People */
  static const String peopleDetails = '/peoples/:id';
  static String peopleDetailsOf(int peopleId) => '/peoples/$peopleId';

  /* Events */
  static const String events = '/events';
  static const String eventDetails = '/events/:id';
  static String eventDetailsOf(int eventId) => '/events/$eventId';
}
