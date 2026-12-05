import 'package:flutter/material.dart';

/// Tells that the date of an occasion of the calendar does not have to be entered:
/// the one of an event, or the one of a wishlist.
class KnownDateHint extends StatelessWidget {
  const KnownDateHint({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          Icon(
            Icons.event_available_outlined,
            size: 20,
            color: theme.colorScheme.onSurfaceVariant,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text('HollyList trouve la date tout seul, chaque année.'),
          ),
        ],
      ),
    );
  }
}
