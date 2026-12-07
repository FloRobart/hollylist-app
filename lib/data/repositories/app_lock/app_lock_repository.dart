import 'package:hollylist_app/data/repositories/app_lock/app_lock_repository_impl.dart';
import 'package:hollylist_app/data/repositories/app_lock/app_lock_repository_local.dart';
import 'package:hollylist_app/data/services/api/app_lock/app_lock_api_client.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_choice.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_verification.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides an [AppLockRepository].
final appLockRepositoryProvider = Provider<AppLockRepository>((ref) {
  return AppLockRepositoryImpl(
    appLockApiClient: ref.read(appLockApiClientProvider),
    local: const AppLockRepositoryLocal(),
  );
});

/// Repository interface for the code that locks the application.
/// The server keeps it, the same one for every device of the user: nothing is stored on this one.
abstract class AppLockRepository {
  Future<AppLockChoice> readChoice();
  Future<AppLockVerification> verifyCode(String code);
  Future<void> setCode(String code);
  Future<AppLockVerification> changeCode(String currentCode, String newCode);

  /// Opens the application without a code, on every device. Only for a user who has no code.
  Future<void> chooseWithoutCode();

  /// Removes the code, if the current one is right.
  Future<AppLockVerification> removeCode(String currentCode);

  /// Remembers, until the next login, that the user has forgotten its code.
  Future<void> rememberForgottenCode();

  /// Deletes the code if the user has forgotten it. The server only accepts it soon after a login.
  Future<void> deleteForgottenCode();
}
