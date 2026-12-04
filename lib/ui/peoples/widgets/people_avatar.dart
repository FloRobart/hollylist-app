import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:flutter/material.dart';

/// Avatar of a person: the first letter of its first name. Its color only tells people apart.
class PeopleAvatar extends StatelessWidget {
  const PeopleAvatar({super.key, required this.people, this.radius = 22});

  final People people;
  final double radius;

  String get _initial {
    final firstName = people.firstName.trim();
    if (firstName.isEmpty) return '?';

    return firstName.characters.first.toUpperCase();
  }

  /// One color of the theme for each person, always the same one.
  (Color, Color) _pickColors(ColorScheme colorScheme) {
    final colorPairs = [
      (colorScheme.primaryContainer, colorScheme.onPrimaryContainer),
      (colorScheme.secondaryContainer, colorScheme.onSecondaryContainer),
      (colorScheme.tertiaryContainer, colorScheme.onTertiaryContainer),
      (colorScheme.surfaceContainerHighest, colorScheme.onSurface),
    ];

    return colorPairs[people.id % colorPairs.length];
  }

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = _pickColors(Theme.of(context).colorScheme);

    /* The name is always written next to the avatar: a screen reader must not spell the letter */
    return ExcludeSemantics(
      child: CircleAvatar(
        radius: radius,
        backgroundColor: background,
        foregroundColor: foreground,
        child: Text(
          _initial,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: radius * 0.8),
        ),
      ),
    );
  }
}
