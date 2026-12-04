import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_list.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence_texts.dart';
import 'package:hollylist_app/ui/events/widgets/actionable_occurrence_card.dart';
import 'package:hollylist_app/ui/events/widgets/event_type_icon.dart';
import 'package:hollylist_app/ui/events/widgets/gift_progress_pills.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// The events of a person: the next one with what remains to do, then the other ones in short.
class PeopleEventsSection extends StatelessWidget {
  const PeopleEventsSection({
    super.key,
    required this.people,
    required this.userData,
    required this.onEdit,
  });

  final People people;
  final UserData userData;

  /// Opens the form of the person, where its date of birth and its events are chosen.
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final occurrences = userData.occurrencesOf(people.id);
    final nextOccurrence = occurrences
        .where((occurrence) => occurrence.date != null)
        .firstOrNull;
    final otherOccurrences = occurrences
        .where((occurrence) => occurrence != nextOccurrence)
        .toList();

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionTitle(
            icon: Icons.event_outlined,
            title: 'Prochain événement',
          ),

          if (nextOccurrence != null)
            ActionableOccurrenceCard(
              occurrence: nextOccurrence,
              userData: userData,
              isInPeoplePage: true,
            ),

          if (otherOccurrences.isNotEmpty) ...[
            const SizedBox(height: 12),
            CardList(
              children: [
                for (final occurrence in otherOccurrences)
                  _OtherEventTile(
                    occurrence: occurrence,
                    today: userData.today,
                    onAddDateOfBirth: onEdit,
                  ),
              ],
            ),
          ],

          if (occurrences.isEmpty)
            OutlinedButton.icon(
              onPressed: onEdit,
              icon: const Icon(Icons.edit_calendar_outlined),
              label: const Text('Choisir ses événements'),
            ),
        ],
      ),
    );
  }
}

/// Another event of the person. A birthday without date asks for the date of birth.
class _OtherEventTile extends StatelessWidget {
  const _OtherEventTile({
    required this.occurrence,
    required this.today,
    required this.onAddDateOfBirth,
  });

  final Occurrence occurrence;
  final DateTime today;
  final VoidCallback onAddDateOfBirth;

  bool get _needsDateOfBirth =>
      occurrence.event.isBirthday && occurrence.date == null;

  String get _subtitle {
    if (_needsDateOfBirth) return 'Ajouter sa date de naissance';

    return [
      writeOccurrenceDate(occurrence, today: today),
      ?writeOccurrenceTimeLeft(occurrence, today: today),
    ].join('\n');
  }

  @override
  Widget build(BuildContext context) {
    final eventId = occurrence.event.id;

    return ListTile(
      onTap: _needsDateOfBirth
          ? onAddDateOfBirth
          : () => context.push(AppRoutes.eventDetailsOf(eventId)),
      leading: Icon(occurrence.event.type.icon),
      title: Text(occurrence.event.label),
      subtitle: Text(_subtitle),
      trailing: _needsDateOfBirth
          ? const Icon(Icons.add)
          : GiftProgressIcon(progress: occurrence.participants.single.progress),
    );
  }
}
