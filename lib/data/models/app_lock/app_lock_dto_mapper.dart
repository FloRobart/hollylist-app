import 'package:hollylist_app/data/models/app_lock/app_lock_dto.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_choice.dart';

extension AppLockDtoMapper on AppLockDto {
  /// A code always wins: the application is never opened without it by mistake.
  AppLockChoice toDomain() {
    if (isCodeSet) return AppLockChoice.withCode;

    return isWithoutCode ? AppLockChoice.withoutCode : AppLockChoice.notChosen;
  }
}
