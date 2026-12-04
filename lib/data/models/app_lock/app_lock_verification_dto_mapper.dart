import 'package:hollylist_app/data/models/app_lock/app_lock_verification_dto.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_verification.dart';

extension AppLockVerificationDtoMapper on AppLockVerificationDto {
  /// Throws an [ArgumentError] for a status this version does not know: nothing is unlocked by mistake.
  AppLockVerification toDomain() {
    return AppLockVerification(
      status: AppLockVerificationStatus.values.byName(status),
      remainingAttempts: remainingAttempts,
      retryAfter: Duration(seconds: retryAfterSeconds),
    );
  }
}
