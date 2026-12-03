import 'package:flutter/material.dart';

/// Goes from a year to another one, to see the gifts of the former years.
class YearSelector extends StatelessWidget {
  const YearSelector({super.key, required this.year, required this.onChanged});

  final int year;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () => onChanged(year - 1),
          tooltip: 'Année précédente',
          icon: const Icon(Icons.chevron_left),
        ),
        Text('$year', style: Theme.of(context).textTheme.titleMedium),
        IconButton(
          onPressed: () => onChanged(year + 1),
          tooltip: 'Année suivante',
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}
