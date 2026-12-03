import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:flutter/material.dart';

extension EventTypeIcon on EventType {
  /// The icon of the type, always the same one, so that an event is found at a glance.
  IconData get icon {
    return switch (this) {
      EventType.birthday => Icons.cake_outlined,
      EventType.christmas => Icons.park_outlined,
      EventType.valentinesDay => Icons.favorite_outline,
      EventType.easter => Icons.egg_outlined,
      EventType.grandmothersDay => Icons.elderly_woman,
      EventType.mothersDay => Icons.local_florist_outlined,
      EventType.fathersDay => Icons.man_outlined,
      EventType.grandfathersDay => Icons.elderly,
      EventType.nameDay => Icons.badge_outlined,
      EventType.weddingAnniversary => Icons.diamond_outlined,
      EventType.wedding => Icons.diversity_1_outlined,
      EventType.birth => Icons.child_friendly_outlined,
      EventType.baptism => Icons.water_drop_outlined,
      EventType.housewarming => Icons.cottage_outlined,
      EventType.graduation => Icons.school_outlined,
      EventType.retirement => Icons.beach_access_outlined,
      EventType.party => Icons.celebration_outlined,
      EventType.other => Icons.event_outlined,
    };
  }
}

/// The icon of an event in a colored disc.
class EventTypeAvatar extends StatelessWidget {
  const EventTypeAvatar({super.key, required this.type, this.radius = 22});

  final EventType type;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CircleAvatar(
      radius: radius,
      backgroundColor: colorScheme.primaryContainer,
      foregroundColor: colorScheme.onPrimaryContainer,
      child: Icon(type.icon, size: radius * 1.1),
    );
  }
}
