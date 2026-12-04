/// Keys of the values kept in the SharedPreferences (the localStorage of the browser on the web).
class SharedPreferencesKeys {
  /* Theme */
  static const String themeMode = 'theme_mode';

  /* Auth */
  static const String userEmail = 'email';
  static const String loginToken = 'login_token';
  static const String jwtToken = 'jwt';

  /* App lock: neither the code nor its hash, which stay on the server */
  static const String isAppLockCodeForgotten = 'is_app_lock_code_forgotten';

  /* Reminders */
  static const String areRemindersEnabled = 'are_reminders_enabled';
  static const String isRemindersCardHidden = 'is_reminders_card_hidden';

  /* Shared wishlists: the keys of the reservations made from this device, the only ones it can
     cancel. Kept after a logout: they belong to whoever reserved, not to a session. */
  static const String reservationKeys = 'reservation_keys';

  /* Keys of the former versions of the application. Some of them were sensitive: the code of the
     application lock, stored in clear text then as a hash, and a copy of every person and gift. */
  static const List<String> legacyKeys = [
    'auth_jwt',
    'auth_email',
    'data_peoples',
    'data_gifts',
    'app_theme_mode',
    'app_lock_password',
    'app_lock_code_hash',
  ];
}
