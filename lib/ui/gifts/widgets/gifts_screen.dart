import 'package:hollylist_app/ui/core/ui/utils/refresh_user_data.dart';
import 'package:hollylist_app/ui/core/ui/widgets/base_app.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_action.dart';
import 'package:hollylist_app/ui/gifts/widgets/gifts_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Page of every gift: the ideas, the shopping list, and what is already purchased or given.
class GiftsScreen extends ConsumerWidget {
  const GiftsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userData = ref.watch(userDataProvider).value;

    return BaseApp(
      onRefresh: () => refreshUserData(context, ref),
      body: const GiftsBody(),
      floatingActionButton: userData == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => GiftAction(
                context: context,
                ref: ref,
                userData: userData,
              ).openCreateForm(),
              icon: const Icon(Icons.add),
              label: const Text('Cadeau ou idée'),
            ),
    );
  }
}
