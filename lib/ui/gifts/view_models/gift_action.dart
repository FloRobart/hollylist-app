import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/domain/models/gifts/upsert/gift_upsert.dart';
import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/ui/utils/show_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/confirm_dialog.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_occasion.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_viewmodel.dart';
import 'package:hollylist_app/ui/gifts/view_models/web_link.dart';
import 'package:hollylist_app/ui/gifts/widgets/choose_gift_sheet.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_details.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

/// Actions of the user on the gifts: forms, details, confirmations and messages.
class GiftAction {
  GiftAction({
    required this.context,
    required this.ref,
    required this.userData,
  });

  final BuildContext context;
  final WidgetRef ref;
  final UserData userData;

  GiftViewModel get _viewModel => ref.read(giftViewModelProvider.notifier);

  /// Opens the form of a new gift, then adds it. Without [peopleId], the user chooses the person.
  Future<void> openCreateForm({
    int? peopleId,
    GiftOccasion occasion = GiftOccasion.idea,
  }) async {
    if (userData.peoples.isEmpty) {
      showMessage(context, 'Ajoutez d\'abord un proche.');
      return;
    }

    final viewModel = _viewModel;
    final giftUpsert = await showFormSheet<GiftUpsert>(
      context,
      GiftForm(
        userData: userData,
        initialPeopleId: peopleId,
        initialOccasion: occasion,
      ),
    );
    if (giftUpsert == null) return;

    await _run(
      () => viewModel.addGift(giftUpsert),
      message: '${quote(giftUpsert.name)} a été ajouté.',
    );
  }

  /// Chooses a gift for an event: one of the ideas already noted for the person, or a new gift.
  Future<void> chooseGift({
    required int peopleId,
    required GiftOccasion occasion,
  }) async {
    final ideas = userData.giftsOf(peopleId, GiftStage.idea);
    if (ideas.isEmpty) {
      return openCreateForm(peopleId: peopleId, occasion: occasion);
    }

    return showSheet<void>(
      context,
      (sheetContext) => ChooseGiftSheet(
        occasionLabel: occasion.label,
        ideas: ideas,
        onIdeaChosen: (idea) =>
            _closeThen(sheetContext, () => _giveIdeaFor(idea, occasion)),
        onNewGift: () => _closeThen(
          sheetContext,
          () => openCreateForm(peopleId: peopleId, occasion: occasion),
        ),
      ),
    );
  }

  /// Turns an idea into a gift to buy for an event. The message lets the user cancel.
  Future<void> _giveIdeaFor(Gift idea, GiftOccasion occasion) {
    final viewModel = _viewModel;
    final formerGift = GiftUpsert.fromGift(idea);
    final chosenGift = formerGift.copyWith(
      eventId: occasion.event?.id,
      year: occasion.year,
    );

    return _run(
      () => viewModel.editGift(idea.id, chosenGift),
      message: '${quote(idea.name)} est choisi pour ${occasion.label}.',
      onCancel: () => viewModel.editGift(idea.id, formerGift),
    );
  }

  /// Notes an idea for a person, with its name only.
  Future<void> addIdea(String name, {required int peopleId}) {
    final viewModel = _viewModel;

    return _run(
      () => viewModel.addGift(GiftUpsert.idea(name: name, peopleId: peopleId)),
      message: 'Idée notée.',
    );
  }

  /// Shows the details of a gift, and what can be done with it.
  Future<void> openDetails(Gift gift) {
    return showSheet<void>(
      context,
      (sheetContext) => GiftDetails(
        gift: gift,
        userData: userData,
        onPurchasedChanged: (isPurchased) =>
            _closeThen(sheetContext, () => markAsPurchased(gift, isPurchased)),
        onOpenLink: () => openLink(gift),
        onCopyLink: () => copyLink(gift),
        onEdit: () => _closeThen(sheetContext, () => openEditForm(gift)),
        onDelete: () => _closeThen(sheetContext, () => confirmAndDelete(gift)),
      ),
    );
  }

  /// Opens the form of an existing gift, then saves the changes.
  Future<void> openEditForm(Gift gift) async {
    final viewModel = _viewModel;
    final giftUpsert = await showFormSheet<GiftUpsert>(
      context,
      GiftForm(userData: userData, initialGift: gift),
    );
    if (giftUpsert == null) return;

    await _run(
      () => viewModel.editGift(gift.id, giftUpsert),
      message: 'Modifications enregistrées.',
    );
  }

  /// Marks a gift as purchased today, or as still to buy. The message lets the user cancel.
  Future<void> markAsPurchased(Gift gift, bool isPurchased) {
    final viewModel = _viewModel;
    final giftUpsert = GiftUpsert.fromGift(gift).copyWith(
      isPurchased: isPurchased,
      purchaseDate: isPurchased ? userData.today : null,
    );

    return _run(
      () => viewModel.editGift(gift.id, giftUpsert),
      message: isPurchased
          ? '${quote(gift.name)} est acheté.'
          : '${quote(gift.name)} est à acheter.',
      onCancel: () => viewModel.editGift(gift.id, GiftUpsert.fromGift(gift)),
    );
  }

  /// Deletes a gift after a confirmation. The message lets the user cancel.
  Future<void> confirmAndDelete(Gift gift) async {
    final viewModel = _viewModel;
    final isConfirmed = await showConfirmDialog(
      context,
      title: 'Supprimer ce cadeau ?',
      message: '${quote(gift.name)} sera supprimé.',
    );
    if (!isConfirmed) return;

    await _run(
      () => viewModel.deleteGift(gift.id),
      message: '${quote(gift.name)} a été supprimé.',
      onCancel: () => viewModel.addGift(GiftUpsert.fromGift(gift)),
    );
  }

  /// Opens the link of a gift in the browser.
  Future<void> openLink(Gift gift) async {
    final webLink = parseWebLink(gift.link ?? '');
    final isOpened =
        webLink != null &&
        await launchUrl(webLink, mode: LaunchMode.externalApplication);
    if (isOpened || !context.mounted) return;

    showMessage(context, 'Impossible d\'ouvrir ce lien.');
  }

  /// Copies the link of a gift.
  Future<void> copyLink(Gift gift) async {
    final link = gift.link;
    if (link == null) return;

    await Clipboard.setData(ClipboardData(text: link));
    if (!context.mounted) return;
    showMessage(context, 'Lien copié.');
  }

  void _closeThen(BuildContext sheetContext, VoidCallback action) {
    Navigator.of(sheetContext).pop();
    action();
  }

  /// Runs an action on the server, then tells the user how it went.
  Future<void> _run(
    Future<Object?> Function() action, {
    required String message,
    Future<Object?> Function()? onCancel,
  }) async {
    try {
      await action();
      if (!context.mounted) return;
      showMessage(
        context,
        message,
        action: onCancel == null
            ? null
            : SnackBarAction(label: 'Annuler', onPressed: onCancel),
      );
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }
}
