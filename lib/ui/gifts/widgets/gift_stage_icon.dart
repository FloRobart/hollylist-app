import 'package:hollylist_app/ui/core/themes/status_colors.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:flutter/material.dart';

extension GiftStageIcon on GiftStage {
  IconData get icon {
    return switch (this) {
      GiftStage.idea => Icons.lightbulb_outline,
      GiftStage.toBuy => Icons.shopping_cart_outlined,
      GiftStage.purchased => Icons.check_circle_outline,
      GiftStage.given => Icons.redeem,
    };
  }

  /// The name of the stage, for one gift.
  String get label {
    return switch (this) {
      GiftStage.idea => 'Idée',
      GiftStage.toBuy => 'À acheter',
      GiftStage.purchased => 'Acheté',
      GiftStage.given => 'Offert',
    };
  }

  /// The name of the stage, for a list of gifts.
  String get pluralLabel {
    return switch (this) {
      GiftStage.idea => 'Idées',
      GiftStage.toBuy => 'À acheter',
      GiftStage.purchased => 'Achetés',
      GiftStage.given => 'Offerts',
    };
  }

  /// The colors of the stage, the neutral ones of the theme once the gift is given.
  StatusColorPair colors(BuildContext context) {
    final statusColors = StatusColors.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return switch (this) {
      GiftStage.idea => statusColors.idea,
      GiftStage.toBuy => statusColors.toBuy,
      GiftStage.purchased => statusColors.ready,
      GiftStage.given => StatusColorPair(
        background: colorScheme.surfaceContainerHighest,
        foreground: colorScheme.onSurfaceVariant,
      ),
    };
  }
}

/// The icon of the stage of a gift, in a disc of its color.
class GiftStageAvatar extends StatelessWidget {
  const GiftStageAvatar({super.key, required this.stage});

  final GiftStage stage;

  @override
  Widget build(BuildContext context) {
    final colors = stage.colors(context);

    return CircleAvatar(
      radius: 18,
      backgroundColor: colors.background,
      foregroundColor: colors.foreground,
      child: Icon(stage.icon, size: 20, semanticLabel: stage.label),
    );
  }
}
