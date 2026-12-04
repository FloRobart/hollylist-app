import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/core/ui/utils/link_actions.dart';
import 'package:hollylist_app/ui/core/ui/utils/run_with_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/confirm_dialog.dart';
import 'package:hollylist_app/ui/wishes/view_models/share_link.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_share_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Actions of the user on the secret link that shares its wishlist.
class WishlistShareAction {
  WishlistShareAction({required this.context, required this.ref});

  final BuildContext context;
  final WidgetRef ref;

  WishlistShareViewModel get _viewModel =>
      ref.read(wishlistShareViewModelProvider.notifier);

  /// Creates the first link of the wishlist.
  Future<void> createLink() {
    return runWithMessage(
      context,
      _viewModel.createLink,
      message: 'Le lien est prêt : copiez-le pour l\'envoyer à vos proches.',
    );
  }

  /// Copies the link, to send it to the relatives.
  Future<void> copyShareLink(String shareToken) {
    return copyLink(context, buildShareLink(shareToken));
  }

  /// Opens the wishlist as the relatives see it, without their reservations.
  void openAsRelative(String shareToken) {
    context.push(AppRoutes.sharedWishlistOf(shareToken));
  }

  /// Replaces the link after a confirmation: the former one stops working.
  Future<void> confirmAndRenewLink() async {
    final viewModel = _viewModel;
    final isConfirmed = await showConfirmDialog(
      context,
      title: 'Créer un nouveau lien ?',
      message:
          'L\'ancien lien ne fonctionnera plus. Envoyez le nouveau à vos proches. '
          'Vos envies et leurs réservations sont gardées.',
      confirmLabel: 'Nouveau lien',
    );
    if (!isConfirmed || !context.mounted) return;

    await runWithMessage(
      context,
      viewModel.createLink,
      message: 'Nouveau lien prêt. L\'ancien ne fonctionne plus.',
    );
  }

  /// Stops sharing the wishlist after a confirmation.
  Future<void> confirmAndStopSharing() async {
    final viewModel = _viewModel;
    final isConfirmed = await showConfirmDialog(
      context,
      title: 'Arrêter le partage ?',
      message:
          'Le lien ne fonctionnera plus. '
          'Vos envies et les réservations de vos proches sont gardées.',
      confirmLabel: 'Arrêter',
    );
    if (!isConfirmed || !context.mounted) return;

    await runWithMessage(
      context,
      viewModel.stopSharing,
      message: 'Votre liste n\'est plus partagée.',
    );
  }
}
