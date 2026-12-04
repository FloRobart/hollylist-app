import 'package:hollylist_app/config/shared_preferences_keys.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provides whether the user has hidden the card that offers the reminders.
final remindersCardControllerProvider =
    AsyncNotifierProvider<RemindersCardController, bool>(
      RemindersCardController.new,
    );

/// Remembers on this device that the user does not want to be offered the reminders again.
class RemindersCardController extends AsyncNotifier<bool> {
  static const String _key = SharedPreferencesKeys.isRemindersCardHidden;

  @override
  Future<bool> build() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    return sharedPreferences.getBool(_key) ?? false;
  }

  Future<void> hide() async {
    state = const AsyncData(true);
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setBool(_key, true);
  }
}
