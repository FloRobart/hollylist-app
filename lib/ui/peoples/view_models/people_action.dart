import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/domain/models/peoples/upsert/people_upsert.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/pluralize.dart';
import 'package:hollylist_app/ui/core/ui/utils/show_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/confirm_dialog.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/peoples/view_models/people_viewmodel.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Actions of the user on its people: forms, confirmations and messages.
class PeopleAction {
  PeopleAction({
    required this.context,
    required this.ref,
    required this.userData,
  });

  final BuildContext context;
  final WidgetRef ref;
  final UserData userData;

  /// Opens the form of a new person, adds it, then opens its page: the first ideas can be noted at once.
  Future<void> openCreateForm() async {
    final viewModel = ref.read(peopleViewModelProvider.notifier);
    final router = GoRouter.of(context);
    final peopleUpsert = await showFormSheet<PeopleUpsert>(
      context,
      PeopleForm(userData: userData),
    );
    if (peopleUpsert == null) return;

    try {
      final createdPeople = await viewModel.addPeople(peopleUpsert);
      if (!context.mounted) return;
      showMessage(context, '${createdPeople.firstName} a été ajouté(e).');
      router.push(AppRoutes.peopleDetailsOf(createdPeople.id));
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }

  /// Opens the form of an existing person, then saves the changes.
  Future<void> openEditForm(People people) async {
    final viewModel = ref.read(peopleViewModelProvider.notifier);
    final peopleUpsert = await showFormSheet<PeopleUpsert>(
      context,
      PeopleForm(userData: userData, initialPeople: people),
    );
    if (peopleUpsert == null) return;

    try {
      await viewModel.editPeople(people.id, peopleUpsert);
      if (!context.mounted) return;
      showMessage(context, 'Modifications enregistrées.');
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }

  /// Deletes a person and all its gifts after a confirmation, then goes back to the list of the people.
  Future<void> confirmAndDelete(People people) async {
    final viewModel = ref.read(peopleViewModelProvider.notifier);
    final router = GoRouter.of(context);
    final isConfirmed = await showConfirmDialog(
      context,
      title: 'Supprimer ${people.fullName} ?',
      message: _writeDeletionMessage(people),
    );
    if (!isConfirmed) return;

    try {
      await viewModel.deletePeople(people.id);
      if (!context.mounted) return;
      showMessage(context, '${people.fullName} a été supprimé(e).');
      router.go(AppRoutes.peoples);
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }

  String _writeDeletionMessage(People people) {
    final giftsCount = userData.gifts
        .where((gift) => gift.peopleId == people.id)
        .length;
    if (giftsCount == 0) {
      return 'Cette personne sera supprimée définitivement.';
    }

    final gifts = pluralize(giftsCount, 'cadeau', 'cadeaux');
    return 'Cette personne, ses idées et ses cadeaux ($gifts en tout) seront supprimés définitivement.';
  }
}
