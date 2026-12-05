import 'package:hollylist_app/ui/core/ui/widgets/error_retry_widget.dart';
import 'package:hollylist_app/ui/core/ui/widgets/loading_widget.dart';
import 'package:hollylist_app/ui/wishes/view_models/wish_viewmodel.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_viewmodel.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlists_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Waits for the wishlists of the user and their wishes, then builds the content of the page.
/// Meanwhile, shows a loading indicator, or an error with a button to try again.
class WishlistsDataBuilder extends ConsumerWidget {
  const WishlistsDataBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, WishlistsData wishlistsData)
  builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishlistsDataAsync = ref.watch(wishlistsDataProvider);

    final wishlistsData = wishlistsDataAsync.value;
    if (wishlistsData != null) return builder(context, wishlistsData);

    final error = wishlistsDataAsync.error;
    if (error == null) return const LoadingWidget();

    return ErrorRetryWidget(
      error: error,
      onRetry: () {
        ref.invalidate(wishlistViewModelProvider);
        ref.invalidate(wishViewModelProvider);
      },
    );
  }
}
