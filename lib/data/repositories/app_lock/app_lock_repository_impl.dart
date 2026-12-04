import 'package:hollylist_app/data/models/app_lock/app_lock_verification_dto.dart';
import 'package:hollylist_app/data/models/app_lock/app_lock_verification_dto_mapper.dart';
import 'package:hollylist_app/data/repositories/app_lock/app_lock_repository.dart';
import 'package:hollylist_app/data/repositories/app_lock/app_lock_repository_local.dart';
import 'package:hollylist_app/data/services/api/app_lock/app_lock_api_client.dart';
import 'package:hollylist_app/domain/models/app_lock/app_lock_verification.dart';

class AppLockRepositoryImpl implements AppLockRepository {
  const AppLockRepositoryImpl({
    required this.appLockApiClient,
    required this.local,
  });

  final AppLockApiClient appLockApiClient;
  final AppLockRepositoryLocal local;

  @override
  Future<bool> isCodeSet() => appLockApiClient.isCodeSet();

  @override
  Future<AppLockVerification> verifyCode(String code) async {
    final verification = await appLockApiClient.verifyCode(code);
    return AppLockVerificationDto.fromJson(verification).toDomain();
  }

  @override
  Future<void> setCode(String code) => appLockApiClient.setCode(code);

  @override
  Future<AppLockVerification> changeCode(
    String currentCode,
    String newCode,
  ) async {
    final verification = await appLockApiClient.changeCode(
      currentCode,
      newCode,
    );
    return AppLockVerificationDto.fromJson(verification).toDomain();
  }

  @override
  Future<void> rememberForgottenCode() => local.saveForgottenCode();

  @override
  Future<void> deleteForgottenCode() async {
    if (!await local.isCodeForgotten()) return;

    await appLockApiClient.deleteCode();
    await local.deleteForgottenCode();
  }
}
