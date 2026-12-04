import 'package:hollylist_app/domain/models/wishes/wish.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_list.dart';
import 'package:hollylist_app/ui/core/ui/widgets/empty_list_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/error_retry_widget.dart';
import 'package:hollylist_app/ui/core/ui/widgets/loading_widget.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/wishes/view_models/wish_action.dart';
import 'package:hollylist_app/ui/wishes/view_models/wish_viewmodel.dart';
import 'package:hollylist_app/ui/wishes/widgets/wish_tile.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_share_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Content of the page of the wishlist of the user: how it is shared, then its wishes.
class WishlistBody extends ConsumerWidget {
  const WishlistBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const WishlistShareCard(),
          const SizedBox(height: 24),
          _buildWishes(context, ref),
        ],
      ),
    );
  }

  /// The wishes, once they are loaded. Meanwhile, a loading indicator, or an error with a button
  /// to try again.
  Widget _buildWishes(BuildContext context, WidgetRef ref) {
    final wishesAsync = ref.watch(wishViewModelProvider);

    final wishes = wishesAsync.value;
    if (wishes != null) {
      return _WishList(
        wishes: wishes,
        wishAction: WishAction(context: context, ref: ref),
      );
    }

    final error = wishesAsync.error;
    if (error == null) return const LoadingWidget();

    return ErrorRetryWidget(
      error: error,
      onRetry: () => ref.invalidate(wishViewModelProvider),
    );
  }
}

/// The wishes of the user, or how to add the first one.
class _WishList extends StatelessWidget {
  const _WishList({required this.wishes, required this.wishAction});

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
              onPressed: wishAction.openCreateForm,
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
