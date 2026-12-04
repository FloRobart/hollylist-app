import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/ui/core/ui/utils/refresh_user_data.dart';
import 'package:hollylist_app/ui/core/ui/widgets/base_app.dart';
import 'package:hollylist_app/ui/core/ui/widgets/empty_list_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/user_data_builder.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/event_action.dart';
import 'package:hollylist_app/ui/events/widgets/event_details_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Page of an event: its date, and the gift of each person.
class EventDetailsScreen extends ConsumerWidget {
  const EventDetailsScreen({super.key, required this.eventId});

  /// The identifier read in the address, null if it is not a number.
  final int? eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userData = ref.watch(userDataProvider).value;
    final event = userData?.findEvent(eventId);

    return BaseApp(
      title: event?.label ?? 'Événement',
      actions: userData == null || event == null
          ? const []
          : _buildActions(context, ref, userData, event),
      onRefresh: () => refreshUserData(context, ref),
      body: UserDataBuilder(builder: (_, userData) => _buildBody(userData)),
    );
  }

  Widget _buildBody(UserData userData) {
    final event = userData.findEvent(eventId);
    if (event == null) {
      return const EmptyListMessage(
        icon: Icons.event_busy_outlined,
        message: 'Cet événement n\'existe pas, ou a été supprimé.',
      );
    }

    return EventDetailsBody(event: event, userData: userData);
  }

  List<Widget> _buildActions(
    BuildContext context,
    WidgetRef ref,
    UserData userData,
    Event event,
  ) {
    final eventAction = EventAction(context: context, ref: ref);

    return [
      IconButton(
        onPressed: () => eventAction.openEditForm(userData, event),
        tooltip: 'Modifier l\'événement',
        icon: const Icon(Icons.edit_outlined),
      ),

      /* The birthdays always exist: they belong to the people */
      if (!event.isBirthday)
        IconButton(
          onPressed: () => eventAction.confirmAndDelete(event),
          tooltip: 'Supprimer l\'événement',
          icon: const Icon(Icons.delete_outline),
        ),
    ];
  }
}
