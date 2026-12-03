import 'package:flutter/material.dart';

/// A choice among others. Once selected, its icon becomes a check mark: a color alone would not
/// be seen by everyone.
class SelectableChip extends StatelessWidget {
  const SelectableChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onSelected,
    this.icon,
  });

  final String label;
  final IconData? icon;
  final bool isSelected;
  final ValueChanged<bool> onSelected;

  @override
  Widget build(BuildContext context) {
    final shownIcon = isSelected ? Icons.check : icon;

    return FilterChip(
      label: Text(label),
      avatar: shownIcon == null ? null : Icon(shownIcon),
      showCheckmark: false,
      selected: isSelected,
      onSelected: onSelected,
    );
  }
}
