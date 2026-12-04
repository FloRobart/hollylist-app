import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_price.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_list.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_action.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_group.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_tile.dart';
import 'package:flutter/material.dart';

/// Gifts under a title, with their total price.
class GiftGroupSection extends StatelessWidget {
  const GiftGroupSection({
    super.key,
    required this.group,
    required this.userData,
    required this.giftAction,
    this.isPeopleShown = false,
  });

  final GiftGroup group;
  final UserData userData;
  final GiftAction giftAction;

  /// Whether each gift names its person: in a group of gifts for several people.
  final bool isPeopleShown;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 6),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    writeGroupTitle(group, today: userData.today),
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (group.totalPrice > 0) Text(formatPrice(group.totalPrice)),
              ],
            ),
          ),
          CardList(
            children: [for (final gift in group.gifts) _buildTile(gift)],
          ),
        ],
      ),
    );
  }

  Widget _buildTile(Gift gift) {
    return GiftTile(
      gift: gift,
      userData: userData,
      isPeopleShown: isPeopleShown,
      onTap: () => giftAction.openDetails(gift),
      onPurchased: () => giftAction.markAsPurchased(gift, true),
    );
  }
}
