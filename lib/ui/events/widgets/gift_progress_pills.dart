import 'package:hollylist_app/ui/core/themes/status_colors.dart';
import 'package:hollylist_app/ui/core/ui/utils/pluralize.dart';
import 'package:hollylist_app/ui/core/ui/widgets/status_pill.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:flutter/material.dart';

/// Where the gifts of a person stand for an event, and whether there are ideas.
class ParticipantPills extends StatelessWidget {
  const ParticipantPills({super.key, required this.participant});

  final OccurrenceParticipant participant;

  @override
  Widget build(BuildContext context) {
    final ideasCount = participant.ideas.length;

    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: [
        GiftProgressPill(progress: participant.progress),
        if (ideasCount > 0)
          StatusPill(
            icon: Icons.lightbulb_outline,
            label: pluralize(ideasCount, 'idée', 'idées'),
            colors: StatusColors.of(context).idea,
          ),
      ],
    );
  }
}

/// Where the gifts of a person stand for an event.
class GiftProgressPill extends StatelessWidget {
  const GiftProgressPill({super.key, required this.progress});

  final GiftProgress progress;

  @override
  Widget build(BuildContext context) {
    final colors = StatusColors.of(context);

    return switch (progress) {
      GiftProgress.missing => StatusPill(
        icon: Icons.error_outline,
        label: 'Pas encore de cadeau',
        colors: colors.missing,
      ),
      GiftProgress.toBuy => StatusPill(
        icon: Icons.shopping_cart_outlined,
        label: 'Cadeau à acheter',
        colors: colors.toBuy,
      ),
      GiftProgress.ready => StatusPill(
        icon: Icons.check_circle_outline,
        label: 'Cadeau prêt',
        colors: colors.ready,
      ),
    };
  }
}

/// Where the gifts of a person stand for an event, in a place too small for a text.
class GiftProgressIcon extends StatelessWidget {
  const GiftProgressIcon({super.key, required this.progress});

  final GiftProgress progress;

  @override
  Widget build(BuildContext context) {
    final colors = StatusColors.of(context);

    final (icon, label, color) = switch (progress) {
      GiftProgress.missing => (
        Icons.error_outline,
        'Pas encore de cadeau',
        colors.missing.foreground,
      ),
      GiftProgress.toBuy => (
        Icons.shopping_cart_outlined,
        'Cadeau à acheter',
        colors.toBuy.foreground,
      ),
      GiftProgress.ready => (
        Icons.check_circle_outline,
        'Cadeau prêt',
        colors.ready.foreground,
      ),
    };

    return Tooltip(
      message: label,
      child: Icon(icon, color: color, semanticLabel: label),
    );
  }
}

/// Where the gifts of several people stand for an event.
class GroupPills extends StatelessWidget {
  const GroupPills({super.key, required this.occurrence});

  final Occurrence occurrence;

  @override
  Widget build(BuildContext context) {
    final colors = StatusColors.of(context);
    final missingCount = occurrence.participantsAt(GiftProgress.missing).length;
    final toBuyCount = occurrence.participantsAt(GiftProgress.toBuy).length;
    final readyCount = occurrence.participantsAt(GiftProgress.ready).length;

    return Wrap(
      spacing: 8,
      runSpacing: 6,
      children: [
        if (missingCount > 0)
          StatusPill(
            icon: Icons.error_outline,
            label: '$missingCount sans cadeau',
            colors: colors.missing,
          ),
        if (toBuyCount > 0)
          StatusPill(
            icon: Icons.shopping_cart_outlined,
            label: '$toBuyCount à acheter',
            colors: colors.toBuy,
          ),
        if (readyCount > 0)
          StatusPill(
            icon: Icons.check_circle_outline,
            label: '$readyCount ${readyCount > 1 ? 'prêts' : 'prêt'}',
            colors: colors.ready,
          ),
      ],
    );
  }
}
