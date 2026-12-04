import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/ui/core/ui/widgets/selectable_chip.dart';
import 'package:hollylist_app/ui/events/widgets/event_type_icon.dart';
import 'package:flutter/material.dart';

/// Field of the events that concern a person: one chip for each event.
class PeopleEventsField extends StatelessWidget {
  const PeopleEventsField({
    super.key,
    required this.events,
    required this.selectedIds,
    required this.onChanged,
  });

  final List<Event> events;
  final Set<int> selectedIds;
  final ValueChanged<Set<int>> onChanged;

  void _selectEvent(int eventId, bool isSelected) {
    final otherIds = selectedIds.where((id) => id != eventId);
    onChanged({...otherIds, if (isSelected) eventId});
  }

  @override
  Widget build(BuildContext context) {
    final eventsToCome = events.where((event) => !event.isOver);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pour quels événements ?',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final event in eventsToCome)
              SelectableChip(
                label: event.label,
                icon: event.type.icon,
                isSelected: selectedIds.contains(event.id),
                onSelected: (isSelected) => _selectEvent(event.id, isSelected),
              ),
          ],
        ),
      ],
    );
  }
}
