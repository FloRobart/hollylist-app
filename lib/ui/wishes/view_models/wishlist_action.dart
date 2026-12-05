import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist_occasion.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/ui/utils/run_with_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/show_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/confirm_dialog.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/wishes/view_models/wish_viewmodel.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_viewmodel.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Actions of the user on its wishlists: forms, confirmations and messages.
class WishlistAction {
  WishlistAction({required this.context, required this.ref});

  final BuildContext context;
  final WidgetRef ref;

  WishlistViewModel get _viewModel =>
      ref.read(wishlistViewModelProvider.notifier);

  /// Loads the wishlists and their wishes again (pulling the page down).
  /// After a failure, the former content stays on the screen, with a message.
  Future<void> refresh() async {
    try {
      await Future.wait([
        _viewModel.refresh(),
        ref.read(wishViewModelProvider.notifier).refresh(),
      ]);
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }

  /// Opens the form of a new wishlist, creates it, then opens it to add its first wishes.
  Future<void> openCreateForm() async {
    final viewModel = _viewModel;
    final router = GoRouter.of(context);
    final wishlistUpsert = await showFormSheet<WishlistUpsert>(
      context,
      const WishlistForm(),
    );
    if (wishlistUpsert == null || !context.mounted) return;

    try {
      final createdWishlist = await viewModel.addWishlist(wishlistUpsert);
      if (!context.mounted) return;
      showMessage(
        context,
        'La liste ${quote(createdWishlist.title)} est prête.',
      );
      router.push(AppRoutes.wishlistDetailsOf(createdWishlist.id));
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }

  /// Opens the form of an existing wishlist, then saves the changes. Moving it to another year
  /// deletes the reservations of the relatives: the user is asked first.
  Future<void> openEditForm(
    Wishlist wishlist, {
    required int wishesCount,
  }) async {
    final wishlistUpsert = await showFormSheet<WishlistUpsert>(
      context,
      WishlistForm(initialWishlist: wishlist),
    );
    if (wishlistUpsert == null || !context.mounted) return;

    await _saveWishlist(wishlist, wishlistUpsert, wishesCount: wishesCount);
  }

  /// Prepares a wishlist whose occasion is over for the same occasion the year after:
  /// Christmas 2026 becomes Christmas 2027, with the same wishes.
  Future<void> moveToNextYear(
    Wishlist wishlist, {
    required int wishesCount,
  }) async {
    final wishlistUpsert = WishlistUpsert.fromWishlist(wishlist).forNextYear();

    await _saveWishlist(wishlist, wishlistUpsert, wishesCount: wishesCount);
  }

  /// Deletes a wishlist after a confirmation, then goes back to the wishlists.
  Future<void> confirmAndDelete(
    Wishlist wishlist, {
    required int wishesCount,
  }) async {
    final viewModel = _viewModel;
    final wishViewModel = ref.read(wishViewModelProvider.notifier);
    final router = GoRouter.of(context);
    final isConfirmed = await showConfirmDialog(
      context,
      title: 'Supprimer ${quote(wishlist.title)} ?',
      message: _describeDeletion(wishlist, wishesCount: wishesCount),
    );
    if (!isConfirmed || !context.mounted) return;

    try {
      await viewModel.deleteWishlist(wishlist.id);
      wishViewModel.forgetWishesOf(wishlist.id);
      if (!context.mounted) return;
      showMessage(
        context,
        'La liste ${quote(wishlist.title)} a été supprimée.',
      );
      if (router.canPop()) router.pop();
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }

  /// Saves the changes of a wishlist, after a confirmation if they delete the reservations.
  Future<void> _saveWishlist(
    Wishlist wishlist,
    WishlistUpsert wishlistUpsert, {
    required int wishesCount,
  }) async {
    final viewModel = _viewModel;

    /* Without wishes, there is no reservation to lose */
    if (wishesCount > 0 && wishlistUpsert.changesYearOf(wishlist)) {
      final isConfirmed = await _confirmYearChange(wishlist, wishlistUpsert);
      if (!isConfirmed || !context.mounted) return;
    }

    await runWithMessage(
      context,
      () => viewModel.editWishlist(wishlist.id, wishlistUpsert),
      message: _describeSaving(wishlist, wishlistUpsert),
    );
  }

  /// The user never sees the reservations: it cannot know whether some will be lost, so it is
  /// told what happens in any case, and what to do with the gifts it was given.
  Future<bool> _confirmYearChange(
    Wishlist wishlist,
    WishlistUpsert wishlistUpsert,
  ) {
    final newTitle = writeWishlistTitle(
      name: wishlistUpsert.name,
      occasion: wishlistUpsert.occasion,
    );

    return showConfirmDialog(
      context,
      title: 'Passer à ${quote(newTitle)} ?',
      message:
          'Vos envies sont gardées. Les réservations de vos proches pour '
          '${quote(wishlist.title)} seront effacées : tout redevient libre. '
          'Pensez à retirer les cadeaux que vous avez reçus.',
      confirmLabel: 'Continuer',
    );
  }

  String _describeSaving(Wishlist wishlist, WishlistUpsert wishlistUpsert) {
    if (!wishlistUpsert.changesYearOf(wishlist)) {
      return 'Modifications enregistrées.';
    }

    final newTitle = writeWishlistTitle(
      name: wishlistUpsert.name,
      occasion: wishlistUpsert.occasion,
    );
    return 'Votre liste est prête pour ${quote(newTitle)}.';
  }

  String _describeDeletion(Wishlist wishlist, {required int wishesCount}) {
    final wishesText = switch (wishesCount) {
      0 => 'Cette liste est vide.',
      1 => 'Son envie sera supprimée aussi.',
      _ => 'Ses $wishesCount envies seront supprimées aussi.',
    };
    final linkText = wishlist.isShared
        ? ' Le lien envoyé à vos proches ne fonctionnera plus.'
        : '';

    return '$wishesText$linkText';
  }
}
