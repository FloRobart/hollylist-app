import 'package:hollylist_app/data/repositories/app_lock/app_lock_repository.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_verification.dart';

/// Keeps the code in memory, instead of on the server.
class FakeAppLockRepository implements AppLockRepository {
  FakeAppLockRepository({this.code});

  String? code;
  bool isCodeForgotten = false;

  /// Thrown by the next calls, as when the server cannot be reached.
  Exception? failure;

  @override
  Future<bool> isCodeSet() async {
    _throwFailure();
    return code != null;
  }

  @override
  Future<AppLockVerification> verifyCode(String typedCode) async {
    _throwFailure();
    final isValid = typedCode == code;

    return AppLockVerification(
      status: isValid
          ? AppLockVerificationStatus.valid
          : AppLockVerificationStatus.wrong,
      remainingAttempts: 4,
      retryAfter: Duration.zero,
    );
  }

  @override
  Future<void> setCode(String newCode) async {
    _throwFailure();
    code = newCode;
  }

  @override
  Future<AppLockVerification> changeCode(
    String currentCode,
    String newCode,
  ) async {
    final verification = await verifyCode(currentCode);
    if (verification.isValid) code = newCode;

    return verification;
  }

  @override
  Future<void> rememberForgottenCode() async => isCodeForgotten = true;

  @override
  Future<void> deleteForgottenCode() async {
    if (!isCodeForgotten) return;

    code = null;
    isCodeForgotten = false;
  }

  void _throwFailure() {
    if (failure != null) throw failure!;
  }
}
