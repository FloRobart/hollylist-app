import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/ui/utils/link_actions.dart';
import 'package:hollylist_app/ui/core/ui/utils/run_with_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/show_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/system_share.dart';
import 'package:hollylist_app/ui/core/ui/widgets/confirm_dialog.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/wishes/view_models/share_link.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_texts.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_viewmodel.dart';
import 'package:hollylist_app/ui/wishes/widgets/share_expiry_form.dart';
import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Actions of the user on the secret link that shares one of its wishlists.
class WishlistShareAction {
  WishlistShareAction({required this.context, required this.ref});

  final BuildContext context;
  final WidgetRef ref;

  WishlistViewModel get _viewModel =>
      ref.read(wishlistViewModelProvider.notifier);

  /// Shares a wishlist that is not shared yet: creates its link, then opens the share menu of the
  /// device right away. The user never has to know that a link is created.
  /// The link never expires: its last day can be chosen afterwards ("Modifier").
  Future<void> createAndShareLink(Wishlist wishlist) async {
    final viewModel = _viewModel;

    final String? shareToken;
    try {
      shareToken = await viewModel.createLink(wishlist.id);
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
      return;
    }
    if (shareToken == null || !context.mounted) return;

    await shareLink(wishlist, shareToken);
  }

  /// Changes the last day of the link, which stays the same: also to make an expired link work again.
  Future<void> changeExpiry(Wishlist wishlist) async {
    final viewModel = _viewModel;
    final shareExpiry = await showFormSheet<ShareExpiry>(
      context,
      ShareExpiryForm(wishlist: wishlist),
    );
    if (shareExpiry == null || !context.mounted) return;

    final expiresOn = shareExpiry.expiresOn;
    await runWithMessage(
      context,
      () => viewModel.changeLinkExpiry(wishlist.id, expiresOn: expiresOn),
      message: '${writeLinkExpiry(expiresOn, today: getToday())}.',
    );
  }

  /// Copies the link, to send it to the relatives.
  Future<void> copyShareLink(String shareToken) {
    return copyLink(context, buildShareLink(shareToken));
  }

  /// Opens the share menu of the device, to send the link with the application chosen by the user.
  /// Copies the link instead if the menu cannot be shown.
  Future<void> shareLink(Wishlist wishlist, String shareToken) async {
    final link = buildShareLink(shareToken);
    final result = await shareWithSystem(
      title: 'Ma liste d\'envies ${quote(wishlist.title)}',
      message:
          'Voici ma liste d\'envies ${quote(wishlist.title)}. '
          'Réservez le cadeau que vous m\'offrez : les autres le verront, '
          'et je n\'en saurai rien.',
      link: link,
    );
    if (result == SystemShareResult.shown || !context.mounted) return;

    await copyLink(context, link);
  }

  /// Opens the wishlist as the relatives see it, without their reservations.
  void openAsRelative(String shareToken) {
    context.push(AppRoutes.sharedWishlistOf(shareToken));
  }

  /// Replaces the link after a confirmation: the former one stops working.
  /// Its last day is kept while it is to come.
  Future<void> confirmAndRenewLink(Wishlist wishlist) async {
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

    final expiresOn = wishlist.isLinkExpired(getToday())
        ? null
        : wishlist.shareExpiresOn;
    await runWithMessage(
      context,
      () => viewModel.createLink(wishlist.id, expiresOn: expiresOn),
      message: 'Nouveau lien prêt. L\'ancien ne fonctionne plus.',
    );
  }

  /// Stops sharing the wishlist after a confirmation.
  Future<void> confirmAndStopSharing(Wishlist wishlist) async {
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
      () => viewModel.stopSharing(wishlist.id),
      message: 'Cette liste n\'est plus partagée.',
    );
  }
}
