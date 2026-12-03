import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/events/upsert/event_upsert.dart';
import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/ui/utils/show_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/confirm_dialog.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/event_viewmodel.dart';
import 'package:hollylist_app/ui/events/widgets/event_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Actions of the user on the events: forms, confirmations and messages.
class EventAction {
  EventAction({required this.context, required this.ref});

  final BuildContext context;
  final WidgetRef ref;

  /// Opens the form of a new event, then adds it.
  Future<void> openCreateForm(
    UserData userData, {
    List<int> peopleIds = const [],
  }) async {
    final viewModel = ref.read(eventViewModelProvider.notifier);
    final eventUpsert = await showFormSheet<EventUpsert>(
      context,
      EventForm(userData: userData, initialPeopleIds: peopleIds),
    );
    if (eventUpsert == null) return;

    try {
      final createdEvent = await viewModel.addEvent(eventUpsert);
      if (!context.mounted) return;
      showMessage(context, '${quote(createdEvent.label)} a été ajouté.');
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }

  /// Opens the form of an existing event, then saves the changes.
  Future<void> openEditForm(UserData userData, Event event) async {
    final viewModel = ref.read(eventViewModelProvider.notifier);
    final eventUpsert = await showFormSheet<EventUpsert>(
      context,
      EventForm(userData: userData, initialEvent: event),
    );
    if (eventUpsert == null) return;

    try {
      await viewModel.editEvent(event.id, eventUpsert);
      if (!context.mounted) return;
      showMessage(context, 'Modifications enregistrées.');
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }

  /// Deletes an event after a confirmation, then leaves its page.
  Future<void> confirmAndDelete(Event event) async {
    final viewModel = ref.read(eventViewModelProvider.notifier);
    final router = GoRouter.of(context);
    final isConfirmed = await showConfirmDialog(
      context,
      title: 'Supprimer ${quote(event.label)} ?',
      message: 'Vous ne recevrez plus de rappel pour cet événement. Ses cadeaux sont gardés, sans événement.',
    );
    if (!isConfirmed) return;

    try {
      await viewModel.deleteEvent(event.id);
      if (!context.mounted) return;
      showMessage(context, '${quote(event.label)} a été supprimé.');
      if (router.canPop()) router.pop();
    } catch (error) {
      if (!context.mounted) return;
      showMessage(context, describeError(error));
    }
  }
}
