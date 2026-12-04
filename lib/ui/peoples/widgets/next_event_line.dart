import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/ui/events/widgets/event_type_icon.dart';
import 'package:flutter/material.dart';

/// The next event of a person on a line, such as "Anniversaire dans 10 jours".
class NextEventLine extends StatelessWidget {
  const NextEventLine({
    super.key,
    required this.occurrence,
    required this.today,
  });

  final Occurrence occurrence;
  final DateTime today;

  String get _text {
    final date = occurrence.date;
    final label = occurrence.event.label;
    if (date == null) return '$label : date à préciser';

    return '$label ${formatTimeLeft(date, today: today)}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(
          occurrence.event.type.icon,
          size: 18,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 6),
        Flexible(child: Text(_text, style: theme.textTheme.bodyMedium)),
      ],
    );
  }
}
