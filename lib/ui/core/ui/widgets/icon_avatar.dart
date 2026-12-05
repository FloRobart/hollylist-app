import 'package:flutter/material.dart';

/// An icon in a colored disc, to find an element of a list at a glance.
class IconAvatar extends StatelessWidget {
  const IconAvatar({super.key, required this.icon, this.radius = 22});

  final IconData icon;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CircleAvatar(
      radius: radius,
      backgroundColor: colorScheme.primaryContainer,
      foregroundColor: colorScheme.onPrimaryContainer,
      child: Icon(icon, size: radius * 1.1),
    );
  }
}
