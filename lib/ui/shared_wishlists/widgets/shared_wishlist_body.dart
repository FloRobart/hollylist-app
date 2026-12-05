import 'package:hollylist_app/domain/models/shared_wishlists/shared_wish.dart';
import 'package:hollylist_app/domain/models/shared_wishlists/shared_wishlist.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/core/ui/widgets/empty_list_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/error_retry_widget.dart';
import 'package:hollylist_app/ui/core/ui/widgets/loading_widget.dart';
import 'package:hollylist_app/ui/shared_wishlists/view_models/shared_wishlist_action.dart';
import 'package:hollylist_app/ui/shared_wishlists/view_models/shared_wishlist_errors.dart';
import 'package:hollylist_app/ui/shared_wishlists/view_models/shared_wishlist_viewmodel.dart';
import 'package:hollylist_app/ui/shared_wishlists/widgets/hollylist_invitation.dart';
import 'package:hollylist_app/ui/shared_wishlists/widgets/shared_wish_card.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_texts.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_avatar.dart';
import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Content of a wishlist opened with its secret link.
class SharedWishlistBody extends ConsumerWidget {
  const SharedWishlistBody({super.key, required this.shareToken});

  final String shareToken;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sharedWishlistAsync = ref.watch(
      sharedWishlistViewModelProvider(shareToken),
    );
    final isOwnWishlist = ref.watch(isOwnWishlistProvider(shareToken)).value;

    final sharedWishlist = sharedWishlistAsync.value;
    if (sharedWishlist != null && isOwnWishlist != null) {
      return _SharedWishlistContent(
        sharedWishlist: sharedWishlist,
        isOwnWishlist: isOwnWishlist,
        sharedWishlistAction: SharedWishlistAction(
          context: context,
          ref: ref,
          shareToken: shareToken,
        ),
      );
    }

    final error = sharedWishlistAsync.error;
    if (error == null) return const LoadingWidget();
    if (isLinkNotWorking(error)) return const _LinkNotWorking();

    return ErrorRetryWidget(
      error: error,
      onRetry: () =>
          ref.invalidate(sharedWishlistViewModelProvider(shareToken)),
    );
  }
}

/// The name of the owner, what to do, then the wishes.
class _SharedWishlistContent extends StatelessWidget {
  const _SharedWishlistContent({
    required this.sharedWishlist,
    required this.isOwnWishlist,
    required this.sharedWishlistAction,
  });

  final SharedWishlist sharedWishlist;
  final bool isOwnWishlist;
  final SharedWishlistAction sharedWishlistAction;

  /// For the relatives, the wishes still free come first: they are the ones a relative looks for.
  /// For the owner, the order of its own list: any other order would reveal the reservations.
  List<SharedWish> get _orderedWishes {
    final wishes = sharedWishlist.wishes;
    if (isOwnWishlist) return wishes;

    return [
      ...wishes.where((wish) => !wish.isReserved),
      ...wishes.where((wish) => wish.isReserved),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ownerName = sharedWishlist.ownerName;
    final orderedWishes = _orderedWishes;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              'La liste d\'envies ${writeOf(ownerName)}',
              style: theme.textTheme.headlineSmall,
            ),
          ),
          if (sharedWishlist.hasTitle) ...[
            const SizedBox(height: 4),
            _WishlistTitle(sharedWishlist: sharedWishlist),
            const SizedBox(height: 8),
          ],
          const SizedBox(height: 8),
          if (isOwnWishlist) const _OwnerNotice(),
          if (!isOwnWishlist)
            Text(
              'Choisissez un cadeau, puis appuyez sur « Je l\'offre » : les autres '
              'proches verront qu\'il est pris. $ownerName ne le saura pas.',
              style: theme.textTheme.bodyLarge,
            ),
          const SizedBox(height: 16),

          if (orderedWishes.isEmpty)
            EmptyListMessage(
              icon: Icons.favorite_outline,
              message: '$ownerName n\'a encore rien ajouté à sa liste.',
            ),
          for (final wish in orderedWishes)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SharedWishCard(
                wish: wish,
                isReservationShown: !isOwnWishlist,
                onReserve: () =>
                    sharedWishlistAction.reserve(wish, ownerName: ownerName),
                onCancelReservation: () =>
                    sharedWishlistAction.confirmAndCancelReservation(wish),
                onOpenLink: () => sharedWishlistAction.openLink(wish),
              ),
            ),

          /* The owner already has its list */
          if (!isOwnWishlist) const HollyListInvitation(),
        ],
      ),
    );
  }
}

/// What the wishlist is for, such as "Noël 2026", and when it happens.
class _WishlistTitle extends StatelessWidget {
  const _WishlistTitle({required this.sharedWishlist});

  final SharedWishlist sharedWishlist;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final occasion = sharedWishlist.occasion;

    return Row(
      children: [
        Icon(wishlistIconOf(occasion), color: theme.colorScheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(sharedWishlist.title, style: theme.textTheme.titleMedium),
              if (occasion != null)
                Text(
                  writeOccasionDate(occasion, today: getToday()),
                  style: theme.textTheme.bodyMedium,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Tells the owner who opens its own link that the reservations are hidden from it.
class _OwnerNotice extends StatelessWidget {
  const _OwnerNotice();

  @override
  Widget build(BuildContext context) {
    return const CardContainer(
      child: Row(
        children: [
          Icon(Icons.visibility_off_outlined),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'C\'est votre liste, telle que vos proches la voient. '
              'Leurs réservations vous sont cachées, pour garder la surprise.',
            ),
          ),
        ],
      ),
    );
  }
}

/// The link shares no wishlist anymore: says whom to ask for the new one.
class _LinkNotWorking extends StatelessWidget {
  const _LinkNotWorking();

  @override
  Widget build(BuildContext context) {
    return const EmptyListMessage(
      icon: Icons.link_off,
      message:
          'Ce lien ne fonctionne plus.\n'
          'Demandez le nouveau lien à la personne qui vous l\'a envoyé.',
    );
  }
}
