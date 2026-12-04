import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence_texts.dart';
import 'package:hollylist_app/ui/events/widgets/event_type_icon.dart';
import 'package:hollylist_app/ui/events/widgets/gift_progress_pills.dart';
import 'package:flutter/material.dart';

/// An event to come: when it happens, where the gifts stand, and what to do next.
class OccurrenceCard extends StatelessWidget {
  const OccurrenceCard({
    super.key,
    required this.occurrence,
    required this.today,
    required this.onTap,
    this.action,
  });

  final Occurrence occurrence;
  final DateTime today;
  final VoidCallback? onTap;

  /// The button of what to do next, if there is something to do.
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final onlyParticipant = occurrence.onlyParticipant;

    return CardContainer(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EventTypeAvatar(type: occurrence.event.type),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _OccurrenceHeading(occurrence: occurrence, today: today),

                if (onlyParticipant != null) ...[
                  const SizedBox(height: 10),
                  ParticipantPills(participant: onlyParticipant),
                ],

                if (occurrence.participants.length > 1) ...[
                  const SizedBox(height: 10),
                  GroupPills(occurrence: occurrence),
                ],

                if (action != null) ...[const SizedBox(height: 8), action!],
              ],
            ),
          ),
          if (onTap != null) const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

/// The name of an event, its date, the time left, and the age reached on a birthday.
class _OccurrenceHeading extends StatelessWidget {
  const _OccurrenceHeading({required this.occurrence, required this.today});

  final Occurrence occurrence;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final reachedAge = writeReachedAge(occurrence);
    final dateText = writeOccurrenceDate(occurrence, today: today);
    final timeLeft = writeOccurrenceTimeLeft(occurrence, today: today);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          reachedAge == null
              ? occurrence.title
              : '${occurrence.title} · $reachedAge',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 2),
        Text(dateText, style: theme.textTheme.bodyMedium),
        if (timeLeft != null)
          Text(
            timeLeft,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
      ],
    );
  }
}
