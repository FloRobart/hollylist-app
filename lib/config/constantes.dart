/// Constants of the application. The limits are the ones of the API (hollylist-api), so that a
/// form refuses what the API would refuse.
class Constantes {
  /* People */
  static const int maxNameLength = 255;
  static const int maxPeopleDescriptionLength = 5000;
  static const int maxTastes = 50;
  static const int maxTasteLength = 100;
  static const int oldestYearOfBirth = 1900;

  /* Gifts */
  static const int maxGiftNameLength = 255;
  static const int maxGiftDescriptionLength = 2000;
  static const int maxGiftLinkLength = 2048;
  static const double maxGiftPrice = 9999999999.99;

  /* Wishlists: the wishlists of the user, for an occasion or for the whole year */
  static const int maxWishlistNameLength = 255;

  /* Wishes: what the user would like to be given, in its wishlists */
  static const int maxWishNameLength = 255;
  static const int maxWishDescriptionLength = 2000;
  static const int maxWishLinkLength = 2048;

  /* Name a relative gives when it reserves a wish of a shared wishlist */
  static const int maxReservedByLength = 100;

  /* Events */
  static const int maxEventNameLength = 255;
  static const int maxEventDescriptionLength = 2000;

  /* Dates chosen in a calendar: purchases and events */
  static final DateTime oldestDate = DateTime(1900);
  static final DateTime latestDate = DateTime(2200, 12, 31);

  /* Login: the code sent by email by Floraccess, made of capital letters and digits */
  static const int loginCodeLength = 6;

  /* Profile: the limits of a pseudo at Floraccess */
  static const int minPseudoLength = 3;
  static const int maxPseudoLength = 255;

  /* App lock */
  static const int appLockCodeLength = 4;

  /* Time spent out of the application after which the code is asked again */
  static const Duration appLockDelay = Duration(minutes: 1);

  /* Time spent out of the application after which the data is loaded again */
  static const Duration refreshDelay = Duration(minutes: 5);

  /* Events announced as close on the home page: the time of the first reminder */
  static const int closeEventDays = 31;
}
