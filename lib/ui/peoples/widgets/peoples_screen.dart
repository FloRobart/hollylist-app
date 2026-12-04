import 'package:hollylist_app/ui/core/ui/utils/refresh_user_data.dart';
import 'package:hollylist_app/ui/core/ui/widgets/base_app.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/peoples/view_models/people_action.dart';
import 'package:hollylist_app/ui/peoples/widgets/peoples_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Page of all the people of the user.
class PeoplesScreen extends ConsumerWidget {
  const PeoplesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userData = ref.watch(userDataProvider).value;

    return BaseApp(
      onRefresh: () => refreshUserData(context, ref),
      body: const PeoplesBody(),
      floatingActionButton: userData == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => PeopleAction(
                context: context,
                ref: ref,
                userData: userData,
              ).openCreateForm(),
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('Ajouter un proche'),
            ),
    );
  }
}
