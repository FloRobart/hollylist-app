import 'package:hollylist_app/domain/models/app_lock/app_lock_verification.dart';
import 'package:hollylist_app/ui/app_lock/view_models/app_lock_viewmodel.dart';
import 'package:flutter_test/flutter_test.dart';

AppLockVerification buildVerification(
  AppLockVerificationStatus status, {
  int remainingAttempts = 0,
  Duration retryAfter = Duration.zero,
}) {
  return AppLockVerification(
    status: status,
    remainingAttempts: remainingAttempts,
    retryAfter: retryAfter,
  );
}

void main() {
  group('describeVerification', () {
    test('Says nothing for the right code', () {
      expect(
        describeVerification(
          buildVerification(AppLockVerificationStatus.valid),
        ),
        isNull,
      );
    });

    test('Counts the attempts left after a wrong code', () {
      expect(
        describeVerification(
          buildVerification(
            AppLockVerificationStatus.wrong,
            remainingAttempts: 3,
          ),
        ),
        'Code incorrect. Encore 3 essais.',
      );
      expect(
        describeVerification(
          buildVerification(
            AppLockVerificationStatus.wrong,
            remainingAttempts: 1,
          ),
        ),
        'Code incorrect. Encore 1 essai.',
      );
    });

    test('Tells how long to wait, never less than the real time', () {
      expect(
        describeVerification(
          buildVerification(
            AppLockVerificationStatus.blocked,
            retryAfter: const Duration(minutes: 4, seconds: 1),
          ),
        ),
        'Trop d\'essais. Réessayez dans 5 minutes.',
      );
      expect(
        describeVerification(
          buildVerification(
            AppLockVerificationStatus.blocked,
            retryAfter: const Duration(seconds: 2),
          ),
        ),
        'Trop d\'essais. Réessayez dans 1 minute.',
      );
    });
  });
}
