import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/utils/show_message.dart';
import 'package:hollylist_app/ui/events/view_models/event_viewmodel.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_viewmodel.dart';
import 'package:hollylist_app/ui/peoples/view_models/people_viewmodel.dart';
import 'package:hollylist_app/ui/wishes/view_models/wish_viewmodel.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_share_viewmodel.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Loads again everything the user has entered (pulling the page down).
/// After a failure, the former content stays on the screen, with a message.
Future<void> refreshUserData(BuildContext context, WidgetRef ref) async {
  try {
    await Future.wait([
      ref.read(peopleViewModelProvider.notifier).refresh(),
      ref.read(giftViewModelProvider.notifier).refresh(),
      ref.read(eventViewModelProvider.notifier).refresh(),
    ]);
  } catch (error) {
    if (!context.mounted) return;
    showMessage(context, describeError(error));
  }
}

/// Starts to load again everything the user has entered, after a first failure, or when the user
/// comes back a while later. The former content, if any, stays on the screen meanwhile.
void retryLoadingUserData(WidgetRef ref) {
  ref.invalidate(peopleViewModelProvider);
  ref.invalidate(giftViewModelProvider);
  ref.invalidate(eventViewModelProvider);
  ref.invalidate(wishViewModelProvider);
  ref.invalidate(wishlistShareViewModelProvider);
}
