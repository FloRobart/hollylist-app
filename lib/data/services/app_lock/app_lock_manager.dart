import 'package:hollylist_app/data/repositories/app_lock/app_lock_repository.dart';
import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_verification.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The states of the lock of the application.
enum AppLockStatus {
  /// The user has no code yet: it must choose one before seeing anything.
  needsSetup,

  /// The code must be typed.
  locked,

  /// The right code has been typed.
  unlocked,
}

/// Provides the [AppLockManager] of the application.
final appLockManagerProvider =
    AsyncNotifierProvider<AppLockManager, AppLockStatus>(AppLockManager.new);

/// Locks the application with a code of 4 digits, so that the people around the user do not see
/// their gifts. The server keeps the code, the same one for every device of the user.
class AppLockManager extends AsyncNotifier<AppLockStatus> {
  AppLockRepository get _repository => ref.read(appLockRepositoryProvider);

  @override
  Future<AppLockStatus> build() async {
    /* Rebuilt at each login and logout: the code belongs to the user */
    final authStatus = ref.watch(authNotifierProvider);
    if (authStatus != AuthStatus.authenticated) return AppLockStatus.locked;

    /* The code received by email proves who the user is better than the code of the application */
    final hasJustLoggedIn = ref
        .read(authNotifierProvider.notifier)
        .hasJustLoggedIn;
    if (hasJustLoggedIn) await _repository.deleteForgottenCode();

    final isCodeSet = await _repository.isCodeSet();
    if (!isCodeSet) return AppLockStatus.needsSetup;

    return hasJustLoggedIn ? AppLockStatus.unlocked : AppLockStatus.locked;
  }

  /// Chooses the code of a user who has none, then opens the application.
  Future<void> setCode(String code) async {
    try {
      await _repository.setCode(code);
    } catch (_) {
      /* Another device may have chosen a code meanwhile: it must then be typed, not chosen */
      ref.invalidateSelf();
      rethrow;
    }

    if (ref.mounted) state = const AsyncData(AppLockStatus.unlocked);
  }

  /// Opens the application if the code is the right one.
  Future<AppLockVerification> unlock(String code) async {
    final verification = await _repository.verifyCode(code);
    if (verification.isValid && ref.mounted) {
      state = const AsyncData(AppLockStatus.unlocked);
    }

    return verification;
  }

  /// Changes the code, if the current one is right.
  Future<AppLockVerification> changeCode(String currentCode, String newCode) {
    return _repository.changeCode(currentCode, newCode);
  }

  /// Remembers that the user has forgotten its code: the next login will delete it.
  Future<void> rememberForgottenCode() => _repository.rememberForgottenCode();

  /// Locks the application. Without effect while no code has been typed.
  void lock() {
    if (state.value != AppLockStatus.unlocked) return;

    state = const AsyncData(AppLockStatus.locked);
  }
}
