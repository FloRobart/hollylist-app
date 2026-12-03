import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/core/ui/widgets/empty_list_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/core/ui/widgets/user_data_builder.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/ui/events/widgets/actionable_occurrence_card.dart';
import 'package:hollylist_app/ui/home/view_models/home_sections.dart';
import 'package:hollylist_app/ui/home/widgets/welcome_card.dart';
import 'package:hollylist_app/ui/reminders/widgets/reminders_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Content of the home page: the events of the coming month first, then the other ones.
class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return UserDataBuilder(
      builder: (context, userData) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: userData.peoples.isEmpty
                ? [WelcomeCard(userData: userData)]
                : _buildSections(userData),
          ),
        );
      },
    );
  }

  List<Widget> _buildSections(UserData userData) {
    final sections = HomeSections(userData);

    return [
      const RemindersCard(),

      _OccurrencesSection(
        icon: Icons.notifications_active_outlined,
        title: 'Dans le mois',
        occurrences: sections.close,
        userData: userData,
        emptyMessage:
            'Aucun événement dans le mois qui vient.\nVous pouvez souffler !',
      ),

      _OccurrencesSection(
        icon: Icons.calendar_month_outlined,
        title: 'Plus tard',
        occurrences: sections.later,
        userData: userData,
      ),

      _OccurrencesSection(
        icon: Icons.event_busy_outlined,
        title: 'Sans date pour l\'instant',
        occurrences: sections.withoutDate,
        userData: userData,
      ),

      const _AllEventsButton(),
    ];
  }
}

/// Some events under a title. Without any event, only a message, if there is one.
class _OccurrencesSection extends StatelessWidget {
  const _OccurrencesSection({
    required this.icon,
    required this.title,
    required this.occurrences,
    required this.userData,
    this.emptyMessage,
  });

  final IconData icon;
  final String title;
  final List<Occurrence> occurrences;
  final UserData userData;
  final String? emptyMessage;

  @override
  Widget build(BuildContext context) {
    final message = emptyMessage;
    if (occurrences.isEmpty && message == null) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionTitle(icon: icon, title: title),

          if (occurrences.isEmpty && message != null)
            EmptyListMessage(
              icon: Icons.celebration_outlined,
              message: message,
            ),

          for (final occurrence in occurrences)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ActionableOccurrenceCard(
                occurrence: occurrence,
                userData: userData,
              ),
            ),
        ],
      ),
    );
  }
}

/// Opens the page where the events are managed.
class _AllEventsButton extends StatelessWidget {
  const _AllEventsButton();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton.icon(
        onPressed: () => context.push(AppRoutes.events),
        icon: const Icon(Icons.edit_calendar_outlined),
        label: const Text('Gérer les événements'),
      ),
    );
  }
}
