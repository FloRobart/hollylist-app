import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_price.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_stage_icon.dart';
import 'package:flutter/material.dart';

/// A gift in a list. A tap opens its details, and a gift to buy can be marked as purchased at once.
class GiftTile extends StatelessWidget {
  const GiftTile({
    super.key,
    required this.gift,
    required this.userData,
    required this.onTap,
    required this.onPurchased,
    this.isPeopleShown = false,
  });

  final Gift gift;
  final UserData userData;
  final VoidCallback onTap;
  final VoidCallback onPurchased;

  /// Whether the person is named: in a list of gifts for several people.
  final bool isPeopleShown;

  /// The person, the planned date of the purchase, then the description.
  String? _subtitle(GiftStage stage) {
    final people = userData.findPeople(gift.peopleId);
    final purchaseDate = gift.purchaseDate;

    final parts = [
      if (isPeopleShown && people != null) 'Pour ${people.firstName}',
      if (stage == GiftStage.toBuy && purchaseDate != null)
        'Achat prévu le ${formatDate(purchaseDate, customFormat: 'd MMMM')}',
      ?gift.description,
    ];

    return parts.isEmpty ? null : parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final stage = userData.stageOf(gift);
    final subtitle = _subtitle(stage);

    return ListTile(
      onTap: onTap,
      leading: GiftStageAvatar(stage: stage),
      title: Text(gift.name),
      subtitle: subtitle == null
          ? null
          : Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (gift.price > 0) _GiftPrice(price: gift.price),
          if (stage == GiftStage.toBuy)
            IconButton(
              onPressed: onPurchased,
              tooltip: 'Marquer comme acheté',
              icon: const Icon(Icons.check_circle_outline),
            ),
        ],
      ),
    );
  }
}

/// The price of a gift. A gift without price is shown without it, rather than with a misleading 0.
class _GiftPrice extends StatelessWidget {
  const _GiftPrice({required this.price});

  final double price;

  @override
  Widget build(BuildContext context) {
    return Text(
      formatPrice(price),
      style: Theme.of(context).textTheme.titleSmall
          ?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}
