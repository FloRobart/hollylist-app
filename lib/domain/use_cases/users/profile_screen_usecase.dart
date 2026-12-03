import 'package:hollylist_app/data/repositories/users/user_repository.dart';
import 'package:hollylist_app/domain/models/users/user.dart';
import 'package:hollylist_app/domain/use_cases/reminders/reminder_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// UseCase provider pour l'écran de profil.
final profileScreenUseCaseProvider = Provider<ProfileScreenUsecase>((ref) {
  return ProfileScreenUsecase(
    userRepository: ref.read(userRepositoryProvider),
    reminderUseCase: ref.read(reminderUseCaseProvider),
  );
});

/// UseCase pour l'écran de profil.
class ProfileScreenUsecase {
  ProfileScreenUsecase({
    required this.userRepository,
    required this.reminderUseCase,
  });

  final UserRepository userRepository;
  final ReminderUseCase reminderUseCase;

  /// Récupère l'utilisateur actuel.
  Future<User> getCurrentUser() {
    return userRepository.getCurrentUser();
  }

  /// Met à jour le pseudo de l'utilisateur.
  Future<void> updatePseudo(String newPseudo) {
    return userRepository.updatePseudo(newPseudo);
  }

  /// Logs the user out of this device. Its code stays on the server, for its other devices.
  Future<void> logout() async {
    await reminderUseCase.disableBeforeLogout();
    await userRepository.logout();
  }

  /// Logs the user out of every device.
  Future<void> logoutAll() async {
    await reminderUseCase.disableBeforeLogout();
    await userRepository.logoutAll();
  }
}
