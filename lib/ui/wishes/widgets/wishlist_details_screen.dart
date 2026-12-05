import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/ui/core/ui/widgets/base_app.dart';
import 'package:hollylist_app/ui/core/ui/widgets/empty_list_message.dart';
import 'package:hollylist_app/ui/wishes/view_models/wish_action.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_action.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlists_data.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_details_body.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlists_data_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Page of a wishlist: its occasion, the link that shares it, and its wishes.
class WishlistDetailsScreen extends ConsumerWidget {
  const WishlistDetailsScreen({super.key, required this.wishlistId});

  /// The identifier read in the address, null if it is not a number.
  final int? wishlistId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlistsData = ref.watch(wishlistsDataProvider).value;
    final wishlist = wishlistsData?.findWishlist(wishlistId);
    final wishesCount = wishlist == null
        ? 0
        : wishlistsData!.wishesOf(wishlist.id).length;
    final wishlistAction = WishlistAction(context: context, ref: ref);

    return BaseApp(
      title: wishlist?.title ?? 'Liste d\'envies',
      actions: wishlist == null
          ? const []
          : _buildActions(wishlistAction, wishlist, wishesCount: wishesCount),
      onRefresh: wishlistAction.refresh,
      body: WishlistsDataBuilder(builder: (_, data) => _buildBody(data)),

      /* The empty list already shows this button in its middle: a single main action at a time */
      floatingActionButton: wishlist == null || wishesCount == 0
          ? null
          : FloatingActionButton.extended(
              onPressed: () => WishAction(
                context: context,
                ref: ref,
              ).openCreateForm(wishlist.id),
              icon: const Icon(Icons.add),
              label: const Text('Ajouter une envie'),
            ),
    );
  }

  Widget _buildBody(WishlistsData wishlistsData) {
    final wishlist = wishlistsData.findWishlist(wishlistId);
    if (wishlist == null) {
      return const EmptyListMessage(
        icon: Icons.heart_broken_outlined,
        message: 'Cette liste n\'existe pas, ou a été supprimée.',
      );
    }

    return WishlistDetailsBody(
      wishlist: wishlist,
      wishlistsData: wishlistsData,
    );
  }

  List<Widget> _buildActions(
    WishlistAction wishlistAction,
    Wishlist wishlist, {
    required int wishesCount,
  }) {
    return [
      IconButton(
        onPressed: () =>
            wishlistAction.openEditForm(wishlist, wishesCount: wishesCount),
        tooltip: 'Modifier la liste',
        icon: const Icon(Icons.edit_outlined),
      ),
      IconButton(
        onPressed: () =>
            wishlistAction.confirmAndDelete(wishlist, wishesCount: wishesCount),
        tooltip: 'Supprimer la liste',
        icon: const Icon(Icons.delete_outline),
      ),
    ];
  }
}
