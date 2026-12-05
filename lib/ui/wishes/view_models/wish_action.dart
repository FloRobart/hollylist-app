import 'package:hollylist_app/domain/models/wishes/upsert/wish_upsert.dart';
import 'package:hollylist_app/domain/models/wishes/wish.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/ui/utils/link_actions.dart';
import 'package:hollylist_app/ui/core/ui/utils/run_with_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/confirm_dialog.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/wishes/view_models/wish_viewmodel.dart';
import 'package:hollylist_app/ui/wishes/widgets/wish_details.dart';
import 'package:hollylist_app/ui/wishes/widgets/wish_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Actions of the user on the wishes of its wishlists: forms, details, confirmations and messages.
class WishAction {
  WishAction({required this.context, required this.ref});

  final BuildContext context;
  final WidgetRef ref;

  WishViewModel get _viewModel => ref.read(wishViewModelProvider.notifier);

  /// Opens the form of a new wish, then adds it to a wishlist.
  Future<void> openCreateForm(int wishlistId) async {
    final viewModel = _viewModel;
    final wishUpsert = await showFormSheet<WishUpsert>(
      context,
      const WishForm(),
    );
    if (wishUpsert == null || !context.mounted) return;

    await runWithMessage(
      context,
      () => viewModel.addWish(wishlistId, wishUpsert),
      message: '${quote(wishUpsert.name)} est dans votre liste.',
    );
  }

  /// Shows the details of a wish, and what can be done with it.
  Future<void> openDetails(Wish wish) {
    final link = wish.link;

    return showSheet<void>(
      context,
      (sheetContext) => WishDetails(
        wish: wish,
        onOpenLink: () => openWebLink(context, link ?? ''),
        onCopyLink: () => copyLink(context, link ?? ''),
        onEdit: () => closeSheetThen(sheetContext, () => openEditForm(wish)),
        onDelete: () =>
            closeSheetThen(sheetContext, () => confirmAndDelete(wish)),
      ),
    );
  }

  /// Opens the form of an existing wish, then saves the changes.
  Future<void> openEditForm(Wish wish) async {
    final viewModel = _viewModel;
    final wishUpsert = await showFormSheet<WishUpsert>(
      context,
      WishForm(initialWish: wish),
    );
    if (wishUpsert == null || !context.mounted) return;

    await runWithMessage(
      context,
      () => viewModel.editWish(wish.id, wishUpsert),
      message: 'Modifications enregistrées.',
    );
  }

  /// Removes a wish after a confirmation. The message lets the user cancel.
  /// A relative may have reserved it: the user cannot know, so the confirmation says it.
  Future<void> confirmAndDelete(Wish wish) async {
    final viewModel = _viewModel;
    final isConfirmed = await showConfirmDialog(
      context,
      title: 'Retirer cette envie ?',
      message:
          '${quote(wish.name)} sera retiré de votre liste. '
          'Si un proche avait prévu de vous l\'offrir, il ne le verra plus.',
      confirmLabel: 'Retirer',
    );
    if (!isConfirmed || !context.mounted) return;

    await runWithMessage(
      context,
      () => viewModel.deleteWish(wish.id),
      message: '${quote(wish.name)} a été retiré.',
      onCancel: () =>
          viewModel.addWish(wish.wishlistId, WishUpsert.fromWish(wish)),
    );
  }
}
