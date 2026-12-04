import 'package:hollylist_app/ui/core/ui/widgets/base_app.dart';
import 'package:hollylist_app/ui/wishes/view_models/wish_action.dart';
import 'package:hollylist_app/ui/wishes/view_models/wish_viewmodel.dart';
import 'package:hollylist_app/ui/wishes/widgets/wishlist_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Page of the wishlist of the user: what it would like to be given, and the link that shares it
/// with its relatives.
class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishes = ref.watch(wishViewModelProvider).value;
    final wishAction = WishAction(context: context, ref: ref);

    return BaseApp(
      onRefresh: wishAction.refresh,
      body: const WishlistBody(),

      /* The empty list already shows this button in its middle: a single main action at a time */
      floatingActionButton: wishes == null || wishes.isEmpty
          ? null
          : FloatingActionButton.extended(
              onPressed: wishAction.openCreateForm,
              icon: const Icon(Icons.add),
              label: const Text('Ajouter une envie'),
            ),
    );
  }
}
