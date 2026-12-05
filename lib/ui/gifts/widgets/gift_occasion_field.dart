import 'package:hollylist_app/ui/core/ui/widgets/selectable_chip.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/widgets/event_type_icon.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_occasion.dart';
import 'package:hollylist_app/ui/gifts/widgets/other_occasion_dialog.dart';
import 'package:flutter/material.dart';

/// Field of what a gift is given for: an idea for later, the next events of the person, another
/// event or year, or an event that does not exist yet. Everything is visible at once: one tap is
/// enough.
class GiftOccasionField extends StatelessWidget {
  const GiftOccasionField({
    super.key,
    required this.userData,
    required this.peopleId,
    required this.occasion,
    required this.onChanged,
    required this.onAddEvent,
    this.errorText,
  });

  final UserData userData;
  final int peopleId;
  final GiftOccasion occasion;
  final ValueChanged<GiftOccasion> onChanged;

  /// Creates a new event for the gift. Null while an event is being created: one at a time.
  final VoidCallback? onAddEvent;

  /// Why the last event could not be created, or null.
  final String? errorText;

  Future<void> _chooseOtherOccasion(BuildContext context) async {
    final otherOccasion = await showOtherOccasionDialog(
      context,
      userData: userData,
      initialOccasion: occasion,
    );
    if (otherOccasion == null) return;

    onChanged(otherOccasion);
  }

  @override
  Widget build(BuildContext context) {
    final occasions = findGiftOccasions(
      userData: userData,
      peopleId: peopleId,
      chosenOccasion: occasion,
    );
    final error = errorText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Pour quelle occasion ?',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final choice in occasions)
              SelectableChip(
                label: choice.label,
                icon: _iconOf(choice),
                isSelected: choice == occasion,
                onSelected: (_) => onChanged(choice),
              ),
            ActionChip(
              label: const Text('Autre…'),
              avatar: const Icon(Icons.more_horiz),
              onPressed: () => _chooseOtherOccasion(context),
            ),
            ActionChip(
              label: const Text('Nouvel événement'),
              avatar: const Icon(Icons.add),
              onPressed: onAddEvent,
            ),
          ],
        ),

        if (error != null) ...[
          const SizedBox(height: 8),
          Text(
            error,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ],
      ],
    );
  }

  IconData _iconOf(GiftOccasion choice) {
    if (choice == GiftOccasion.idea) return Icons.lightbulb_outline;

    return choice.event?.type.icon ?? Icons.event_outlined;
  }
}
