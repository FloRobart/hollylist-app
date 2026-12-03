import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_price.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_stage_icon.dart';
import 'package:flutter/material.dart';

/// Offers the ideas already noted for a person, before entering a new gift.
class ChooseGiftSheet extends StatelessWidget {
  const ChooseGiftSheet({
    super.key,
    required this.occasionLabel,
    required this.ideas,
    required this.onIdeaChosen,
    required this.onNewGift,
  });

  /// What the gift is chosen for.
  final String occasionLabel;
  final List<Gift> ideas;
  final ValueChanged<Gift> onIdeaChosen;
  final VoidCallback onNewGift;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Choisir un cadeau', style: theme.textTheme.titleLarge),
                Text(occasionLabel, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          for (final idea in ideas)
            ListTile(
              onTap: () => onIdeaChosen(idea),
              leading: const GiftStageAvatar(stage: GiftStage.idea),
              title: Text(idea.name),
              trailing: idea.price > 0 ? Text(formatPrice(idea.price)) : null,
            ),
          const Divider(),
          ListTile(
            onTap: onNewGift,
            leading: CircleAvatar(
              radius: 18,
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: theme.colorScheme.onPrimary,
              child: const Icon(Icons.add, size: 20),
            ),
            title: const Text('Un autre cadeau'),
          ),
        ],
      ),
    );
  }
}
