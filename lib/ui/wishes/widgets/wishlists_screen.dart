import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/core/ui/widgets/base_app.dart';
import 'package:hollylist_app/ui/core/ui/widgets/empty_list_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_action.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlists_data.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_card.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlists_data_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Page of the wishlists of the user: one for each occasion, such as Christmas 2026 or a
/// housewarming, or one for the whole year.
class WishlistsScreen extends ConsumerWidget {
  const WishlistsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlistsData = ref.watch(wishlistsDataProvider).value;
    final wishlistAction = WishlistAction(context: context, ref: ref);

    return BaseApp(
      onRefresh: wishlistAction.refresh,
      body: WishlistsDataBuilder(
        builder: (_, wishlistsData) => _WishlistsBody(
          wishlistsData: wishlistsData,
          wishlistAction: wishlistAction,
        ),
      ),

      /* The empty page already shows this button in its middle: a single main action at a time */
      floatingActionButton:
          wishlistsData == null || wishlistsData.wishlists.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: wishlistAction.openCreateForm,
              icon: const Icon(Icons.add),
              label: const Text('Nouvelle liste'),
            ),
    );
  }
}

/// The wishlists to come or for the whole year, then the ones that are over.
class _WishlistsBody extends StatelessWidget {
  const _WishlistsBody({
    required this.wishlistsData,
    required this.wishlistAction,
  });

  final WishlistsData wishlistsData;
  final WishlistAction wishlistAction;

  @override
  Widget build(BuildContext context) {
    if (wishlistsData.wishlists.isEmpty) {
      return EmptyListMessage(
        icon: Icons.favorite_outline,
        message:
            'Aucune liste d\'envies pour le moment.\n'
            'Créez-en une pour Noël, votre anniversaire, votre crémaillère… '
            'ou pour toute l\'année : vos proches sauront quoi vous offrir.',
        action: ElevatedButton.icon(
          onPressed: wishlistAction.openCreateForm,
          icon: const Icon(Icons.add),
          label: const Text('Créer ma liste'),
        ),
      );
    }

    final currentWishlists = wishlistsData.currentWishlists;
    final pastWishlists = wishlistsData.pastWishlists;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (currentWishlists.isNotEmpty) ...[
            const SectionTitle(
              icon: Icons.favorite_outline,
              title: 'Mes listes d\'envies',
            ),
            ..._buildCards(context, currentWishlists),
            const SizedBox(height: 16),
          ],

          if (pastWishlists.isNotEmpty) ...[
            const SectionTitle(icon: Icons.history, title: 'Passées'),
            ..._buildCards(context, pastWishlists),
          ],
        ],
      ),
    );
  }

  List<Widget> _buildCards(BuildContext context, List<Wishlist> wishlists) {
    return [
      for (final wishlist in wishlists)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: WishlistCard(
            wishlist: wishlist,
            wishesCount: wishlistsData.wishesOf(wishlist.id).length,
            today: wishlistsData.today,
            onTap: () => context.push(AppRoutes.wishlistDetailsOf(wishlist.id)),
          ),
        ),
    ];
  }
}
