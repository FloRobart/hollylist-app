import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/themes/status_colors.dart';
import 'package:hollylist_app/ui/core/ui/utils/pluralize.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/core/ui/widgets/status_pill.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/ui/events/widgets/gift_progress_pills.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:hollylist_app/ui/peoples/widgets/next_event_line.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_avatar.dart';
import 'package:flutter/material.dart';

/// A person in the list: its next event, whether it has a gift for it, and whether there are ideas.
class PeopleCard extends StatelessWidget {
  const PeopleCard({
    super.key,
    required this.people,
    required this.userData,
    required this.onTap,
  });

  final People people;
  final UserData userData;
  final VoidCallback onTap;

  /// The next event whose date is known.
  Occurrence? get _nextOccurrence {
    return userData
        .occurrencesOf(people.id)
        .where((occurrence) => occurrence.date != null)
        .firstOrNull;
  }

  @override
  Widget build(BuildContext context) {
    final nextOccurrence = _nextOccurrence;

    return CardContainer(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PeopleAvatar(people: people),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  people.fullName,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                if (nextOccurrence != null) ...[
                  NextEventLine(
                    occurrence: nextOccurrence,
                    today: userData.today,
                  ),
                  const SizedBox(height: 8),
                  ParticipantPills(
                    participant: nextOccurrence.participants.single,
                  ),
                ],
                if (nextOccurrence == null)
                  _WithoutEvent(people: people, userData: userData),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

/// A person without any event to come: only its ideas are shown.
class _WithoutEvent extends StatelessWidget {
  const _WithoutEvent({required this.people, required this.userData});

  final People people;
  final UserData userData;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ideasCount = userData.giftsOf(people.id, GiftStage.idea).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Aucun événement prévu',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        if (ideasCount > 0) ...[
          const SizedBox(height: 8),
          StatusPill(
            icon: Icons.lightbulb_outline,
            label: pluralize(ideasCount, 'idée', 'idées'),
            colors: StatusColors.of(context).idea,
          ),
        ],
      ],
    );
  }
}
