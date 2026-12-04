import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/core/ui/utils/pluralize.dart';
import 'package:hollylist_app/ui/core/ui/utils/refresh_user_data.dart';
import 'package:hollylist_app/ui/core/ui/widgets/base_app.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_list.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/core/ui/widgets/user_data_builder.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/event_action.dart';
import 'package:hollylist_app/ui/events/widgets/event_type_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Page where the events are managed: every event, also the ones that are over.
class EventsScreen extends ConsumerWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userData = ref.watch(userDataProvider).value;

    return BaseApp(
      title: 'Mes événements',
      onRefresh: () => refreshUserData(context, ref),
      body: UserDataBuilder(
        builder: (_, userData) => _EventsBody(userData: userData),
      ),
      floatingActionButton: userData == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => EventAction(
                context: context,
                ref: ref,
              ).openCreateForm(userData),
              icon: const Icon(Icons.add),
              label: const Text('Ajouter un événement'),
            ),
    );
  }
}

class _EventsBody extends StatelessWidget {
  const _EventsBody({required this.userData});

  final UserData userData;

  @override
  Widget build(BuildContext context) {
    final yearlyEvents = userData.events.where((event) => event.isYearly);
    final singleEvents = userData.events.where(
      (event) => !event.isYearly && !event.isOver,
    );
    final eventsOver = userData.events.where((event) => event.isOver);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _EventsSection(
            icon: Icons.event_repeat_outlined,
            title: 'Chaque année',
            events: yearlyEvents.toList(),
            userData: userData,
          ),
          _EventsSection(
            icon: Icons.event_outlined,
            title: 'Une seule fois',
            events: singleEvents.toList(),
            userData: userData,
          ),
          _EventsSection(
            icon: Icons.history,
            title: 'Passés',
            events: eventsOver.toList(),
            userData: userData,
          ),
        ],
      ),
    );
  }
}

/// Some events under a title, nothing without any event.
class _EventsSection extends StatelessWidget {
  const _EventsSection({
    required this.icon,
    required this.title,
    required this.events,
    required this.userData,
  });

  final IconData icon;
  final String title;
  final List<Event> events;
  final UserData userData;

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionTitle(icon: icon, title: title),
          CardList(
            children: [
              for (final event in events)
                _EventTile(event: event, today: userData.today),
            ],
          ),
        ],
      ),
    );
  }
}

/// An event in the list. A tap opens its page.
class _EventTile extends StatelessWidget {
  const _EventTile({required this.event, required this.today});

  final Event event;
  final DateTime today;

  String get _dateText {
    if (event.isBirthday) return 'À la date de naissance de chacun';

    final date = event.nextDate ?? event.date;
    return date == null
        ? 'Date à préciser'
        : formatLongDate(date, today: today);
  }

  String get _peoplesText {
    final peoplesCount = event.participants.length;
    if (peoplesCount == 0) return 'Pour personne';

    return 'Pour ${pluralize(peoplesCount, 'personne', 'personnes')}';
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () => context.push(AppRoutes.eventDetailsOf(event.id)),
      leading: EventTypeAvatar(type: event.type, radius: 20),
      title: Text(event.label),
      subtitle: Text('$_dateText\n$_peoplesText'),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}
