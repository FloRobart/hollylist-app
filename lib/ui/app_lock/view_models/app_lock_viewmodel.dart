import 'package:hollylist_app/data/services/app_lock/app_lock_manager.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_verification.dart';
import 'package:hollylist_app/domain/use_cases/app_lock/app_lock_usecase.dart';
import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/pluralize.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides an [AppLockViewModel].
final appLockViewModelProvider = Provider<AppLockViewModel>((ref) {
  return AppLockViewModel(appLockUseCase: ref.read(appLockUseCaseProvider));
});

/// Whether the user has a code, asked at each opening. False when it chose to have none.
final hasAppLockCodeProvider = Provider<bool>((ref) {
  final appLockStatus = ref.watch(appLockManagerProvider).value;
  return appLockStatus != AppLockStatus.withoutCode;
});

/// ViewModel of the screens of the code. Each action returns the message to show, or null when it
/// succeeds.
class AppLockViewModel {
  AppLockViewModel({required this.appLockUseCase});

  final AppLockUseCase appLockUseCase;

  /// Chooses the code of a user who has none. The application then opens.
  Future<String?> setCode(String code) async {
    try {
      await appLockUseCase.setCode(code);
      return null;
    } catch (error) {
      return describeError(error);
    }
  }

  /// Opens the application without a code, on every device.
  Future<String?> chooseWithoutCode() async {
    try {
      await appLockUseCase.chooseWithoutCode();
      return null;
    } catch (error) {
      return describeError(error);
    }
  }

  /// Opens the application if the code is the right one.
  Future<String?> unlock(String code) {
    return _describeFailure(() => appLockUseCase.unlock(code));
  }

  /// Changes the code, if the current one is right.
  Future<String?> changeCode(String currentCode, String newCode) {
    return _describeFailure(
      () => appLockUseCase.changeCode(currentCode, newCode),
    );
  }

  /// Removes the code, if the current one is right.
  Future<String?> removeCode(String currentCode) {
    return _describeFailure(() => appLockUseCase.removeCode(currentCode));
  }

  /// Forgotten code: logs the user out, who chooses a new code after its next login.
  Future<void> forgetCode() => appLockUseCase.forgetCode();

  Future<String?> _describeFailure(
    Future<AppLockVerification> Function() verify,
  ) async {
    try {
      return describeVerification(await verify());
    } catch (error) {
      return describeError(error);
    }
  }
}

/// Explains why a code was refused, or returns null if it was accepted.
String? describeVerification(AppLockVerification verification) {
  return switch (verification.status) {
    AppLockVerificationStatus.valid => null,
    AppLockVerificationStatus.wrong =>
      'Code incorrect. Encore ${pluralize(verification.remainingAttempts, 'essai', 'essais')}.',
    AppLockVerificationStatus.blocked =>
      'Trop d\'essais. Réessayez dans ${_writeDelay(verification.retryAfter)}.',
  };
}

/// Writes a delay in minutes, rounded up so that it is never too short.
String _writeDelay(Duration delay) {
  final minutes = (delay.inSeconds / Duration.secondsPerMinute).ceil();
  return pluralize(minutes < 1 ? 1 : minutes, 'minute', 'minutes');
}
