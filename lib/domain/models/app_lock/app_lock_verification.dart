import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_lock_verification.freezed.dart';

/// What the server answers to a code typed by the user.
enum AppLockVerificationStatus {
  /// The code is the right one.
  valid,

  /// The code is not the right one.
  wrong,

  /// Too many wrong codes: the next ones are refused for a while, even the right one.
  blocked,
}

/// The result of the check of a code by the server.
@freezed
abstract class AppLockVerification with _$AppLockVerification {
  const AppLockVerification._();

  const factory AppLockVerification({
    required AppLockVerificationStatus status,
    required int remainingAttempts,

    /// The time to wait before the next attempt, when the user is blocked.
    required Duration retryAfter,
  }) = _AppLockVerification;

  bool get isValid => status == AppLockVerificationStatus.valid;
}
