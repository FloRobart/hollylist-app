import 'package:hollylist_app/ui/core/ui/widgets/base_app.dart';
import 'package:hollylist_app/ui/shared_wishlists/view_models/shared_wishlist_action.dart';
import 'package:hollylist_app/ui/shared_wishlists/widgets/shared_wishlist_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Page of a wishlist opened with its secret link, by a relative of its owner: no session nor code
/// is needed. Its owner can open it too, to see it as its relatives do.
class SharedWishlistScreen extends ConsumerWidget {
  const SharedWishlistScreen({super.key, required this.shareToken});

  final String shareToken;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /* A relative arrives here from its link: a way back would lead to the login of HollyList.
       The owner comes from its own list, and goes back to it. */
    final canGoBack = GoRouter.of(context).canPop();

    return BaseApp(
      isPublicPage: true,
      title: canGoBack ? 'Vue par vos proches' : null,
      onRefresh: SharedWishlistAction(
        context: context,
        ref: ref,
        shareToken: shareToken,
      ).refresh,
      body: SharedWishlistBody(shareToken: shareToken),
    );
  }
}
