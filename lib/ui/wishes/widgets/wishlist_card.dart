import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/ui/core/ui/utils/pluralize.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_texts.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_avatar.dart';
import 'package:flutter/material.dart';

/// A wishlist among the others: its occasion, its date, its wishes and whether it is shared.
/// A tap opens it.
class WishlistCard extends StatelessWidget {
  const WishlistCard({
    super.key,
    required this.wishlist,
    required this.wishesCount,
    required this.today,
    required this.onTap,
  });

  final Wishlist wishlist;
  final int wishesCount;
  final DateTime today;
  final VoidCallback onTap;

  /// The occasion, when the title is the name the user gave: "Crémaillère 2026".
  String? get _occasionText {
    final occasion = wishlist.occasion;
    if (wishlist.name == null || occasion == null) return null;

    return occasion.label;
  }

  String get _shareText {
    if (!wishlist.isShared) return 'Non partagée';
    if (wishlist.isLinkExpired(today)) return 'Lien expiré';

    return 'Partagée';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final occasionText = _occasionText;
    final wishesText = pluralize(wishesCount, 'envie', 'envies');

    return CardContainer(
      onTap: onTap,
      child: Row(
        children: [
          WishlistAvatar(occasion: wishlist.occasion),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  wishlist.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (occasionText != null) Text(occasionText),
                Text(
                  writeOccasionDate(wishlist.occasion, today: today),
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  '$wishesText · $_shareText',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
