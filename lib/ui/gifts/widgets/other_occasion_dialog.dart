import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_occasion.dart';
import 'package:flutter/material.dart';

/* Years offered around the current one */
const int _yearsAfterCurrent = 2;
const int _yearsBeforeCurrent = 30;

/// Asks for any event and any year, also in the past. Returns null if the user cancels.
Future<GiftOccasion?> showOtherOccasionDialog(
  BuildContext context, {
  required UserData userData,
  required GiftOccasion initialOccasion,
}) {
  return showDialog<GiftOccasion>(
    context: context,
    builder: (_) => _OtherOccasionDialog(
      userData: userData,
      initialOccasion: initialOccasion,
    ),
  );
}

class _OtherOccasionDialog extends StatefulWidget {
  const _OtherOccasionDialog({
    required this.userData,
    required this.initialOccasion,
  });

  final UserData userData;
  final GiftOccasion initialOccasion;

  @override
  State<_OtherOccasionDialog> createState() => _OtherOccasionDialogState();
}

class _OtherOccasionDialogState extends State<_OtherOccasionDialog> {
  late Event? _event = widget.initialOccasion.event;
  late int? _year = widget.initialOccasion.year;

  void _submit() {
    Navigator.of(context).pop(GiftOccasion(event: _event, year: _year));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Autre occasion'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<int?>(
            initialValue: _event?.id,
            isExpanded: true,
            onChanged: (eventId) =>
                setState(() => _event = widget.userData.findEvent(eventId)),
            decoration: const InputDecoration(labelText: 'Événement'),
            items: [
              const DropdownMenuItem<int?>(child: Text('Sans événement')),
              for (final event in widget.userData.events)
                DropdownMenuItem<int?>(
                  value: event.id,
                  child: Text(event.label, overflow: TextOverflow.ellipsis),
                ),
            ],
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<int?>(
            initialValue: _year,
            onChanged: (year) => setState(() => _year = year),
            decoration: const InputDecoration(labelText: 'Année'),
            items: [
              for (final year in giftYearOptions(
                _year,
                widget.userData.today.year,
              ))
                DropdownMenuItem<int?>(
                  value: year,
                  child: Text(year?.toString() ?? 'Sans année (idée)'),
                ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Annuler'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Choisir')),
      ],
    );
  }
}

/// The years offered, from the latest to the oldest, then no year (null).
/// The year already chosen is always offered, even far from the current one.
List<int?> giftYearOptions(int? chosenYear, int currentYear) {
  final years = <int>{
    for (
      var year = currentYear + _yearsAfterCurrent;
      year >= currentYear - _yearsBeforeCurrent;
      year--
    )
      year,
    ?chosenYear,
  }.toList()..sort((first, second) => second.compareTo(first));

  return [...years, null];
}
