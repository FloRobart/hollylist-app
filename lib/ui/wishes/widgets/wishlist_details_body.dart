import 'package:hollylist_app/domain/models/wishes/wish.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert.dart';
import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/ui/core/ui/utils/pluralize.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_list.dart';
import 'package:hollylist_app/ui/core/ui/widgets/empty_list_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/wishes/view_models/wish_action.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_action.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_texts.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlists_data.dart';
import 'package:hollylist_app/ui/wishes/widgets/wish_tile.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_avatar.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_share_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Content of the page of a wishlist: its occasion, the way to reuse it the year after once it is
/// over, the link that shares it, then its wishes.
class WishlistDetailsBody extends ConsumerWidget {
  const WishlistDetailsBody({
    super.key,
    required this.wishlist,
    required this.wishlistsData,
  });

  final Wishlist wishlist;
  final WishlistsData wishlistsData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = wishlistsData.today;
    final wishes = wishlistsData.wishesOf(wishlist.id);
    final wishlistAction = WishlistAction(context: context, ref: ref);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _WishlistSummaryCard(
            wishlist: wishlist,
            wishesCount: wishes.length,
            today: today,
          ),

          if (wishlistsData.isOver(wishlist)) ...[
            const SizedBox(height: 12),
            _NextYearCard(
              wishlist: wishlist,
              onMoveToNextYear: () => wishlistAction.moveToNextYear(
                wishlist,
                wishesCount: wishes.length,
              ),
            ),
          ],

          const SizedBox(height: 16),
          WishlistShareCard(wishlist: wishlist, today: today),

          const SizedBox(height: 24),
          _WishList(
            wishlistId: wishlist.id,
            wishes: wishes,
            wishAction: WishAction(context: context, ref: ref),
          ),
        ],
      ),
    );
  }
}

/// What the wishlist is for, when, and how many wishes it holds.
class _WishlistSummaryCard extends StatelessWidget {
  const _WishlistSummaryCard({
    required this.wishlist,
    required this.wishesCount,
    required this.today,
  });

  final Wishlist wishlist;
  final int wishesCount;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final occasion = wishlist.occasion;
    final isNamed = wishlist.name != null;

    return CardContainer(
      child: Row(
        children: [
          WishlistAvatar(occasion: occasion, radius: 26),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(wishlist.title, style: theme.textTheme.titleLarge),
                if (isNamed && occasion != null) Text(occasion.label),
                Text(
                  writeOccasionDate(occasion, today: today),
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  pluralize(wishesCount, 'envie', 'envies'),
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The occasion is over: offers to keep the wishes for the same occasion the year after.
class _NextYearCard extends StatelessWidget {
  const _NextYearCard({required this.wishlist, required this.onMoveToNextYear});

  final Wishlist wishlist;
  final VoidCallback onMoveToNextYear;

  @override
  Widget build(BuildContext context) {
    final nextOccasion = WishlistUpsert.fromWishlist(wishlist)
        .forNextYear()
        .occasion!;

    return CardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            children: [
              Icon(Icons.history),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Cette occasion est passée. Gardez vos envies pour l\'année '
                  'prochaine : il suffit de changer d\'année, le lien reste le même.',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FilledButton.tonalIcon(
            onPressed: onMoveToNextYear,
            icon: const Icon(Icons.redo),
            label: Text('Passer à ${nextOccasion.label}'),
          ),
        ],
      ),
    );
  }
}

/// The wishes of the wishlist, or how to add the first one.
class _WishList extends StatelessWidget {
  const _WishList({
    required this.wishlistId,
    required this.wishes,
    required this.wishAction,
  });

  final int wishlistId;
  final List<Wish> wishes;
  final WishAction wishAction;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          icon: Icons.favorite_outline,
          title: 'Mes envies (${wishes.length})',
        ),
        if (wishes.isEmpty)
          EmptyListMessage(
            icon: Icons.favorite_outline,
            message:
                'Aucune envie pour le moment.\n'
                'Notez ce qui vous ferait plaisir : vos proches sauront quoi vous offrir.',
            action: ElevatedButton.icon(
              onPressed: () => wishAction.openCreateForm(wishlistId),
              icon: const Icon(Icons.add),
              label: const Text('Ajouter une envie'),
            ),
          ),
        if (wishes.isNotEmpty)
          CardList(
            children: [
              for (final wish in wishes)
                WishTile(wish: wish, onTap: () => wishAction.openDetails(wish)),
            ],
          ),
      ],
    );
  }
}
