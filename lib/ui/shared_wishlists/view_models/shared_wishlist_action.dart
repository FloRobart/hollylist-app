import 'dart:async';

import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:hollylist_app/ui/core/ui/forms/form_validators.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/ui/utils/link_actions.dart';
import 'package:hollylist_app/ui/core/ui/utils/show_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/confirm_dialog.dart';
import 'package:hollylist_app/ui/shared_wishlists/view_models/shared_wishlist_errors.dart';
import 'package:hollylist_app/ui/shared_wishlists/view_models/shared_wishlist_viewmodel.dart';
import 'package:hollylist_app/ui/shared_wishlists/widgets/reserve_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Actions of a relative on a wishlist shared with it: reservations, links and messages.
class SharedWishlistAction {
  SharedWishlistAction({
    required this.context,
    required this.ref,
    required this.shareToken,
  });

  final BuildContext context;
  final WidgetRef ref;
  final String shareToken;

  SharedWishlistViewModel get _viewModel =>
      ref.read(sharedWishlistViewModelProvider(shareToken).notifier);

  /// Loads the wishlist again (pulling the page down), to see the reservations of the others.
  /// After a failure, the former content stays on the screen, with a message.
  Future<void> refresh() async {
    try {
      await _viewModel.refresh();
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeReservationError(error));
    }
  }

  /// Asks the name of the relative, then reserves the wish for it.
  Future<void> reserve(SharedWish wish, {required String ownerName}) async {
    final viewModel = _viewModel;
    final reservedBy = await showReserveDialog(
      context,
      wishName: wish.name,
      ownerName: ownerName,
    );
    if (reservedBy == null || !context.mounted) return;

    try {
      await viewModel.reserve(wish.id, reservedBy: emptyToNull(reservedBy));
      if (!context.mounted) return;
      showMessage(context, 'C\'est noté : vous offrez ${quote(wish.name)}.');
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeReservationError(error));

      /* Shows who took it in the meantime */
      if (isAlreadyReserved(error)) unawaited(refresh());
    }
  }

  /// Cancels a reservation made from this device, after a confirmation.
  Future<void> confirmAndCancelReservation(SharedWish wish) async {
    final viewModel = _viewModel;
    final isConfirmed = await showConfirmDialog(
      context,
      title: 'Vous ne l\'offrez plus ?',
      message:
          '${quote(wish.name)} pourra de nouveau être réservé par les autres proches.',
      confirmLabel: 'Je ne l\'offre plus',
    );
    if (!isConfirmed || !context.mounted) return;

    try {
      await viewModel.cancelReservation(wish.id);
      if (!context.mounted) return;
      showMessage(context, '${quote(wish.name)} est de nouveau libre.');
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeReservationError(error));
    }
  }

  /// Opens the link of a wish in the browser.
  Future<void> openLink(SharedWish wish) {
    return openWebLink(context, wish.link ?? '');
  }
}
