import 'package:hollylist_app/data/repositories/auth/auth_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Fournit une instance de [CodeEntryUseCase].
final codeEntryUseCaseProvider = Provider<CodeEntryUseCase>((ref) {
  return CodeEntryUseCase(authRepository: ref.read(authRepositoryProvider));
});

/// Cas d'utilisation pour la saisie du code de connexion reçu par email.
class CodeEntryUseCase {
  CodeEntryUseCase({required this.authRepository});

  final AuthRepository authRepository;

  /// Email auquel le code a été envoyé.
  Future<String?> get getEmail => authRepository.getEmail();

  /// Checks the code, then opens the session. The application then opens by itself, without
  /// asking its own code: the one received by email proves more.
  Future<void> verifyCode(String code) {
    return authRepository.confirmLoginCode(code);
  }

  /// Envoie un nouveau code à la même adresse email.
  Future<void> resendCode() async {
    final email = await authRepository.getEmail();
    if (email == null) throw StateError('No email to send the code to');

    await authRepository.requestLoginCode(email);
  }
}
