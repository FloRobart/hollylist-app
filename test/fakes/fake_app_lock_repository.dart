import 'package:hollylist_app/data/repositories/app_lock/app_lock_repository.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_choice.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_verification.dart';

/// Keeps the code in memory, instead of on the server.
class FakeAppLockRepository implements AppLockRepository {
  FakeAppLockRepository({this.code, this.isWithoutCode = false});

  String? code;

  /// The user chose to open the application without a code.
  bool isWithoutCode;

  bool isCodeForgotten = false;

  /// Thrown by the next calls, as when the server cannot be reached.
  Exception? failure;

  @override
  Future<AppLockChoice> readChoice() async {
    _throwFailure();
    if (code != null) return AppLockChoice.withCode;

    return isWithoutCode ? AppLockChoice.withoutCode : AppLockChoice.notChosen;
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
    isWithoutCode = false;
  }

  @override
  Future<void> chooseWithoutCode() async {
    _throwFailure();
    isWithoutCode = true;
  }

  @override
  Future<AppLockVerification> removeCode(String currentCode) async {
    final verification = await verifyCode(currentCode);
    if (verification.isValid) {
      code = null;
      isWithoutCode = true;
    }

    return verification;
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
