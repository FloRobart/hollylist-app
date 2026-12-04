import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:hollylist_app/ui/core/themes/status_colors.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_price.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/core/ui/widgets/status_pill.dart';
import 'package:flutter/material.dart';

/// A wish of a shared wishlist: what it is, and whether a relative already gives it.
class SharedWishCard extends StatelessWidget {
  const SharedWishCard({
    super.key,
    required this.wish,
    required this.isReservationShown,
    required this.onReserve,
    required this.onCancelReservation,
    required this.onOpenLink,
  });

  final SharedWish wish;

  /// False for the owner of the wishlist: the reservations stay a surprise.
  final bool isReservationShown;

  final VoidCallback onReserve;
  final VoidCallback onCancelReservation;
  final VoidCallback onOpenLink;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final description = wish.description;

    return CardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  wish.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (wish.price > 0) ...[
                const SizedBox(width: 12),
                Text(
                  formatPrice(wish.price),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),

          if (description != null) ...[
            const SizedBox(height: 4),
            Text(
              description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],

          if (wish.link != null)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: onOpenLink,
                icon: const Icon(Icons.open_in_new),
                label: const Text('Voir le lien'),
              ),
            ),

          if (isReservationShown) ...[
            const SizedBox(height: 8),
            _ReservationStatus(
              wish: wish,
              onReserve: onReserve,
              onCancelReservation: onCancelReservation,
            ),
          ],
        ],
      ),
    );
  }
}

/// Whether the wish is free, reserved from this device, or reserved by another relative.
/// Always told by an icon and a text, never by the color alone.
class _ReservationStatus extends StatelessWidget {
  const _ReservationStatus({
    required this.wish,
    required this.onReserve,
    required this.onCancelReservation,
  });

  final SharedWish wish;
  final VoidCallback onReserve;
  final VoidCallback onCancelReservation;

  @override
  Widget build(BuildContext context) {
    final statusColors = StatusColors.of(context);

    if (wish.isReservedByMe) {
      return Wrap(
        spacing: 8,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          StatusPill(
            icon: Icons.check_circle_outline,
            label: 'Vous l\'offrez',
            colors: statusColors.ready,
          ),
          TextButton(
            onPressed: onCancelReservation,
            child: const Text('Je ne l\'offre plus'),
          ),
        ],
      );
    }

    if (wish.isReserved) {
      final reservedBy = wish.reservedBy;

      return Align(
        alignment: Alignment.centerLeft,
        child: StatusPill(
          icon: Icons.lock_outline,
          label: reservedBy == null
              ? 'Déjà réservé par un proche'
              : 'Déjà réservé par $reservedBy',
          colors: statusColors.idea,
        ),
      );
    }

    return ElevatedButton.icon(
      onPressed: onReserve,
      icon: const Icon(Icons.card_giftcard),
      label: const Text('Je l\'offre'),
    );
  }
}
