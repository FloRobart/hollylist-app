import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:flutter/material.dart';

/// Field of an optional date, chosen in a calendar. It can be emptied.
class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.date,
    required this.onChanged,
    this.emptyText = 'Pas encore de date',
    this.icon = Icons.event_outlined,
    this.firstDate,
    this.lastDate,
  });

  final String label;
  final DateTime? date;
  final ValueChanged<DateTime?> onChanged;

  /// What the field shows while there is no date.
  final String emptyText;
  final IconData icon;

  /// The first and the last day that can be chosen. Without them, any day from 1900 to 2200.
  final DateTime? firstDate;
  final DateTime? lastDate;

  Future<void> _pickDate(BuildContext context) async {
    final first = firstDate ?? Constantes.oldestDate;
    final last = lastDate ?? Constantes.latestDate;

    /* The calendar opens on a day that can be chosen, or it would not open at all */
    final initialDate = _clamp(date ?? getToday(), first, last);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: first,
      lastDate: last,
      helpText: label,
    );
    if (pickedDate == null) return;

    onChanged(pickedDate);
  }

  DateTime _clamp(DateTime day, DateTime first, DateTime last) {
    if (day.isBefore(first)) return first;
    if (day.isAfter(last)) return last;

    return day;
  }

  @override
  Widget build(BuildContext context) {
    final chosenDate = date;

    return InkWell(
      onTap: () => _pickDate(context),
      borderRadius: BorderRadius.circular(12),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          suffixIcon: chosenDate == null
              ? const Icon(Icons.arrow_drop_down)
              : IconButton(
                  onPressed: () => onChanged(null),
                  tooltip: 'Effacer la date',
                  icon: const Icon(Icons.clear),
                ),
        ),
        child: Text(
          chosenDate == null
              ? emptyText
              : formatLongDate(chosenDate, today: getToday()),
        ),
      ),
    );
  }
}
