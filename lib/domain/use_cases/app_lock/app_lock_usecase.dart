import 'package:hollylist_app/data/services/app_lock/app_lock_manager.dart';
import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_verification.dart';
import 'package:hollylist_app/domain/use_cases/reminders/reminder_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides an [AppLockUseCase].
final appLockUseCaseProvider = Provider<AppLockUseCase>((ref) {
  return AppLockUseCase(
    appLockManager: ref.read(appLockManagerProvider.notifier),
    authManager: ref.read(authNotifierProvider.notifier),
    reminderUseCase: ref.read(reminderUseCaseProvider),
  );
});

/// Use cases of the lock of the application.
class AppLockUseCase {
  AppLockUseCase({
    required this.appLockManager,
    required this.authManager,
    required this.reminderUseCase,
  });

  final AppLockManager appLockManager;
  final AuthManager authManager;
  final ReminderUseCase reminderUseCase;

  /// Chooses the code of a user who has none, then opens the application.
  Future<void> setCode(String code) => appLockManager.setCode(code);

  /// Opens the application without a code, on every device. Only for a user who has no code.
  Future<void> chooseWithoutCode() => appLockManager.chooseWithoutCode();

  /// Opens the application if the code is the right one.
  Future<AppLockVerification> unlock(String code) =>
      appLockManager.unlock(code);

  /// Changes the code, if the current one is right.
  Future<AppLockVerification> changeCode(String currentCode, String newCode) =>
      appLockManager.changeCode(currentCode, newCode);

  /// Removes the code, if the current one is right.
  Future<AppLockVerification> removeCode(String currentCode) =>
      appLockManager.removeCode(currentCode);

  /// Locks the application.
  void lock() => appLockManager.lock();

  /// Forgotten code: logs the user out. Only a new login, with the code received by email, then
  /// deletes the code, and lets the user choose a new one.
  Future<void> forgetCode() async {
    await appLockManager.rememberForgottenCode();
    await reminderUseCase.disableBeforeLogout();
    await authManager.logout();
  }
}
