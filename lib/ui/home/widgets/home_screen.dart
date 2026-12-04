import 'package:hollylist_app/ui/core/ui/utils/refresh_user_data.dart';
import 'package:hollylist_app/ui/core/ui/widgets/base_app.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/home/widgets/add_menu.dart';
import 'package:hollylist_app/ui/home/widgets/home_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Home page: the events to come, and what remains to do for each of them.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userData = ref.watch(userDataProvider).value;

    return BaseApp(
      onRefresh: () => refreshUserData(context, ref),
      body: const HomeBody(),
      floatingActionButton: userData == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => showAddMenu(context, ref, userData),
              icon: const Icon(Icons.add),
              label: const Text('Ajouter'),
            ),
    );
  }
}
