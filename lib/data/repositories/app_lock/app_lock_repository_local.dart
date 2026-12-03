import 'package:hollylist_app/config/shared_preferences_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers on the device that the user has forgotten its code, from the moment it says so to
/// its next login. The code itself is never stored on the device.
class AppLockRepositoryLocal {
  const AppLockRepositoryLocal();

  Future<void> saveForgottenCode() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setBool(
      SharedPreferencesKeys.isAppLockCodeForgotten,
      true,
    );
  }

  Future<bool> isCodeForgotten() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getBool(
          SharedPreferencesKeys.isAppLockCodeForgotten,
        ) ??
        false;
  }

  Future<void> deleteForgottenCode() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.remove(
      SharedPreferencesKeys.isAppLockCodeForgotten,
    );
  }
}
