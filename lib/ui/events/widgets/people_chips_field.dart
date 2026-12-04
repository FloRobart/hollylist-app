import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/ui/widgets/selectable_chip.dart';
import 'package:flutter/material.dart';

/// Field of the people concerned by an event: one chip for each person, and one for everyone.
class PeopleChipsField extends StatelessWidget {
  const PeopleChipsField({
    super.key,
    required this.peoples,
    required this.selectedIds,
    required this.onChanged,
  });

  final List<People> peoples;
  final Set<int> selectedIds;
  final ValueChanged<Set<int>> onChanged;

  bool get _isEveryoneSelected => selectedIds.length == peoples.length;

  void _selectEveryone(bool isSelected) {
    onChanged({
      if (isSelected)
        for (final people in peoples) people.id,
    });
  }

  void _selectPeople(int peopleId, bool isSelected) {
    final otherIds = selectedIds.where((id) => id != peopleId);
    onChanged({...otherIds, if (isSelected) peopleId});
  }

  @override
  Widget build(BuildContext context) {
    if (peoples.isEmpty) {
      return const Text('Ajoutez d\'abord vos proches.');
    }

    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        if (peoples.length > 1)
          SelectableChip(
            label: 'Tout le monde',
            icon: Icons.groups_outlined,
            isSelected: _isEveryoneSelected,
            onSelected: _selectEveryone,
          ),
        for (final people in peoples)
          SelectableChip(
            label: people.fullName,
            isSelected: selectedIds.contains(people.id),
            onSelected: (isSelected) => _selectPeople(people.id, isSelected),
          ),
      ],
    );
  }
}
