import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/ui/core/ui/widgets/selectable_chip.dart';
import 'package:hollylist_app/ui/events/widgets/event_type_icon.dart';
import 'package:flutter/material.dart';

/// Field of the type of a new event: one chip for each type, with its icon.
/// The types of the calendar that the user already has are left out: they exist once.
class EventTypeField extends StatelessWidget {
  const EventTypeField({
    super.key,
    required this.selectedType,
    required this.existingEvents,
    required this.onChanged,
  });

  final EventType? selectedType;
  final List<Event> existingEvents;
  final ValueChanged<EventType> onChanged;

  bool _isAvailable(EventType type) {
    if (!type.isFromCalendar) return true;

    return existingEvents.every((event) => event.type != type);
  }

  @override
  Widget build(BuildContext context) {
    final availableTypes = EventType.values.where(_isAvailable);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quel événement ?', style: Theme.of(context).textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final type in availableTypes)
              SelectableChip(
                label: type.label,
                icon: type.icon,
                isSelected: type == selectedType,
                onSelected: (_) => onChanged(type),
              ),
          ],
        ),
      ],
    );
  }
}
