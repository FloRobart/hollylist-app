import 'package:hollylist_app/domain/use_cases/app_lock/app_lock_usecase.dart';
import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/show_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/confirm_dialog.dart';
import 'package:hollylist_app/ui/profile/view_models/profile_screen_viewmodel.dart';
import 'package:hollylist_app/ui/profile/widgets/change_code_sheet.dart';
import 'package:hollylist_app/ui/profile/widgets/choose_code_sheet.dart';
import 'package:hollylist_app/ui/profile/widgets/remove_code_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Actions de l'utilisateur sur son profil : pseudo, code de l'application et déconnexions.
class ProfileAction {
  ProfileAction({required this.context, required this.ref});

  final BuildContext context;
  final WidgetRef ref;

  ProfileScreenViewmodel get _viewModel =>
      ref.read(profileScreenViewModelProvider);

  /// Change le pseudo, puis relit le profil pour afficher celui que le serveur a gardé.
  Future<void> updatePseudo(String newPseudo) async {
    final viewModel = _viewModel;

    try {
      await viewModel.updatePseudo(newPseudo);
      if (!context.mounted) return;
      showMessage(context, 'Pseudo modifié.');
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }

    if (!context.mounted) return;
    ref.invalidate(profileCurrentUserProvider);
  }

  /// Asks for the current code, then for the new one.
  Future<void> changeAppLockCode() async {
    final isChanged = await showChangeCodeSheet(context);
    if (!isChanged || !context.mounted) return;

    showMessage(context, 'Code modifié, sur tous vos appareils.');
  }

  /// Asks for the current code, then removes it: the application opens without a code.
  Future<void> removeAppLockCode() async {
    final isRemoved = await showRemoveCodeSheet(context);
    if (!isRemoved || !context.mounted) return;

    showMessage(context, 'Code supprimé, sur tous vos appareils.');
  }

  /// Asks twice for a new code, for a user who chose to have none.
  Future<void> chooseAppLockCode() async {
    final isChosen = await showChooseCodeSheet(context);
    if (!isChosen || !context.mounted) return;

    showMessage(context, 'Code choisi, sur tous vos appareils.');
  }

  /// Locks the application: the screen of the code covers it.
  void lockApp() => ref.read(appLockUseCaseProvider).lock();

  /// Déconnecte l'utilisateur de cet appareil : le routeur affiche l'écran de connexion.
  Future<void> logout() {
    return _viewModel.logout();
  }

  /// Déconnecte l'utilisateur de tous ses appareils, après confirmation.
  Future<void> logoutAll() async {
    final viewModel = _viewModel;
    final isConfirmed = await showConfirmDialog(
      context,
      title: 'Se déconnecter partout ?',
      message: 'Vous serez déconnecté, sur tous vos appareils, de toutes les applications qui utilisent votre compte (HollyList, Éconoris...).',
      confirmLabel: 'Me déconnecter',
    );
    if (!isConfirmed) return;

    try {
      await viewModel.logoutAll();
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }
}
