import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_price.dart';
import 'package:hollylist_app/ui/core/ui/widgets/status_pill.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_occasion.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_stage_icon.dart';
import 'package:flutter/material.dart';

/// Details of a gift, and what can be done with it.
class GiftDetails extends StatelessWidget {
  const GiftDetails({
    super.key,
    required this.gift,
    required this.userData,
    required this.onPurchasedChanged,
    required this.onOpenLink,
    required this.onCopyLink,
    required this.onEdit,
    required this.onDelete,
  });

  final Gift gift;
  final UserData userData;
  final ValueChanged<bool> onPurchasedChanged;
  final VoidCallback onOpenLink;
  final VoidCallback onCopyLink;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stage = userData.stageOf(gift);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(gift.name, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: StatusPill(
              icon: stage.icon,
              label: stage.label,
              colors: stage.colors(context),
            ),
          ),

          const SizedBox(height: 16),
          _GiftInformation(gift: gift, userData: userData),

          const SizedBox(height: 8),
          if (stage != GiftStage.given)
            _PurchaseButton(
              isPurchased: gift.isPurchased,
              onChanged: onPurchasedChanged,
            ),
          if (gift.link != null)
            _LinkButtons(onOpen: onOpenLink, onCopy: onCopyLink),
          _EditButtons(onEdit: onEdit, onDelete: onDelete),
        ],
      ),
    );
  }
}

/// What is known of a gift: the person, the occasion, the price, the purchase...
class _GiftInformation extends StatelessWidget {
  const _GiftInformation({required this.gift, required this.userData});

  final Gift gift;
  final UserData userData;

  /// When the gift was purchased, or will be.
  String? get _purchaseText {
    final purchaseDate = gift.purchaseDate;
    if (purchaseDate == null) return null;

    final dateText = formatLongDate(purchaseDate, today: userData.today);
    return gift.isPurchased
        ? 'Acheté le $dateText'
        : 'Achat prévu le $dateText';
  }

  @override
  Widget build(BuildContext context) {
    final people = userData.findPeople(gift.peopleId);
    final occasion = GiftOccasion.ofGift(gift, userData);
    final purchaseText = _purchaseText;
    final description = gift.description;
    final link = gift.link;

    return Column(
      children: [
        _DetailLine(
          icon: Icons.person_outline,
          text: 'Pour ${people?.fullName ?? 'un proche'}',
        ),
        _DetailLine(icon: Icons.event_outlined, text: occasion.label),
        if (gift.price > 0)
          _DetailLine(icon: Icons.sell_outlined, text: formatPrice(gift.price)),
        if (purchaseText != null)
          _DetailLine(icon: Icons.shopping_bag_outlined, text: purchaseText),
        if (description != null)
          _DetailLine(icon: Icons.notes, text: description),
        if (link != null) _DetailLine(icon: Icons.link, text: link),
      ],
    );
  }
}

/// One information of the gift, with its icon.
class _DetailLine extends StatelessWidget {
  const _DetailLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 12),
          Expanded(
            child: SelectableText(
              text,
              minLines: 1,
              maxLines: 6,
              style: theme.textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}

/// Marks the gift as purchased, or as still to buy.
class _PurchaseButton extends StatelessWidget {
  const _PurchaseButton({required this.isPurchased, required this.onChanged});

  final bool isPurchased;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    if (isPurchased) {
      return OutlinedButton.icon(
        onPressed: () => onChanged(false),
        icon: const Icon(Icons.undo),
        label: const Text('Finalement, pas encore acheté'),
      );
    }

    return ElevatedButton.icon(
      onPressed: () => onChanged(true),
      icon: const Icon(Icons.check_circle_outline),
      label: const Text('Je l\'ai acheté'),
    );
  }
}

/// Opens or copies the link of the gift.
class _LinkButtons extends StatelessWidget {
  const _LinkButtons({required this.onOpen, required this.onCopy});

  final VoidCallback onOpen;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: onOpen,
              icon: const Icon(Icons.open_in_new),
              label: const Text('Ouvrir le lien'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: onCopy,
              icon: const Icon(Icons.copy),
              label: const Text('Copier le lien'),
            ),
          ),
        ],
      ),
    );
  }
}

/// Changes or deletes the gift.
class _EditButtons extends StatelessWidget {
  const _EditButtons({required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final errorColor = Theme.of(context).colorScheme.error;

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: onDelete,
              style: OutlinedButton.styleFrom(
                foregroundColor: errorColor,
                side: BorderSide(color: errorColor),
              ),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Supprimer'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: onEdit,
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Modifier'),
            ),
          ),
        ],
      ),
    );
  }
}
