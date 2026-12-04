import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_price.dart';
import 'package:hollylist_app/ui/core/ui/utils/pluralize.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/core/ui/widgets/empty_list_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/event_action.dart';
import 'package:hollylist_app/ui/events/view_models/event_year.dart';
import 'package:hollylist_app/ui/events/widgets/event_participant_card.dart';
import 'package:hollylist_app/ui/events/widgets/event_type_icon.dart';
import 'package:hollylist_app/ui/events/widgets/year_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Content of the page of an event: its date, its budget, then the gift of each person.
class EventDetailsBody extends ConsumerStatefulWidget {
  const EventDetailsBody({
    super.key,
    required this.event,
    required this.userData,
  });

  final Event event;
  final UserData userData;

  @override
  ConsumerState<EventDetailsBody> createState() => _EventDetailsBodyState();
}

class _EventDetailsBodyState extends ConsumerState<EventDetailsBody> {
  late int _year = _currentYear;

  Event get _event => widget.event;

  /// The year of the next date of the event.
  int get _currentYear => (_event.nextDate ?? widget.userData.today).year;

  @override
  Widget build(BuildContext context) {
    final eventYear = EventYear(
      event: _event,
      year: _year,
      userData: widget.userData,
    );

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _EventSummaryCard(eventYear: eventYear, userData: widget.userData),

          if (_event.isYearly) ...[
            const SizedBox(height: 8),
            YearSelector(
              year: _year,
              onChanged: (year) => setState(() => _year = year),
            ),
          ],

          const SizedBox(height: 16),
          SectionTitle(
            icon: Icons.groups_outlined,
            title: 'Pour qui ?',
            action: TextButton.icon(
              onPressed: () => EventAction(
                context: context,
                ref: ref,
              ).openEditForm(widget.userData, _event),
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: const Text('Choisir'),
            ),
          ),

          if (eventYear.participants.isEmpty)
            const EmptyListMessage(
              icon: Icons.group_add_outlined,
              message: 'Cet événement ne concerne encore personne.',
            ),

          for (final participant in eventYear.participants)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: EventParticipantCard(
                event: _event,
                year: _year,
                participant: participant,
                userData: widget.userData,
              ),
            ),
        ],
      ),
    );
  }
}

/// When the event happens, and what its gifts cost.
class _EventSummaryCard extends StatelessWidget {
  const _EventSummaryCard({required this.eventYear, required this.userData});

  final EventYear eventYear;
  final UserData userData;

  Event get _event => eventYear.event;

  String get _dateText {
    if (_event.isBirthday) return 'À la date de naissance de chacun';

    final date = _event.nextDate ?? _event.date;
    if (date == null) return 'Date à préciser';

    final longDate = formatLongDate(date, today: userData.today);
    if (_event.isOver) return longDate;

    return '$longDate · ${formatTimeLeft(date, today: userData.today)}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final description = _event.description;
    final giftsText = pluralize(eventYear.giftsCount, 'cadeau', 'cadeaux');

    return CardContainer(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EventTypeAvatar(type: _event.type, radius: 26),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _event.isYearly
                      ? '${_event.label} ${eventYear.year}'
                      : _event.label,
                  style: theme.textTheme.titleLarge,
                ),
                Text(_dateText, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 8),
                Text(
                  '$giftsText · ${formatPrice(eventYear.totalPrice)}',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (description != null) ...[
                  const SizedBox(height: 8),
                  Text(description),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
