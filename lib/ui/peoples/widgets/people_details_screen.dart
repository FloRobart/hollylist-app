import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/ui/utils/refresh_user_data.dart';
import 'package:hollylist_app/ui/core/ui/widgets/base_app.dart';
import 'package:hollylist_app/ui/core/ui/widgets/empty_list_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/user_data_builder.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_action.dart';
import 'package:hollylist_app/ui/peoples/view_models/people_action.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_details_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Page of a person: everything that is known of it.
class PeopleDetailsScreen extends ConsumerWidget {
  const PeopleDetailsScreen({super.key, required this.peopleId});

  /// The identifier read in the address, null if it is not a number.
  final int? peopleId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userData = ref.watch(userDataProvider).value;
    final people = userData?.findPeople(peopleId);

    return BaseApp(
      title: people?.fullName ?? 'Proche',
      actions: userData == null || people == null
          ? const []
          : _buildActions(context, ref, userData, people),
      onRefresh: () => refreshUserData(context, ref),
      body: UserDataBuilder(builder: (_, userData) => _buildBody(userData)),

      /* No gift can be added to a person that does not exist */
      floatingActionButton: userData == null || people == null
          ? null
          : FloatingActionButton.extended(
              onPressed: () => GiftAction(
                context: context,
                ref: ref,
                userData: userData,
              ).openCreateForm(peopleId: people.id),
              icon: const Icon(Icons.add),
              label: const Text('Ajouter un cadeau'),
            ),
    );
  }

  Widget _buildBody(UserData userData) {
    final people = userData.findPeople(peopleId);
    if (people == null) {
      return const EmptyListMessage(
        icon: Icons.person_off_outlined,
        message: 'Ce proche n\'existe pas, ou a été supprimé.',
      );
    }

    return PeopleDetailsBody(people: people, userData: userData);
  }

  List<Widget> _buildActions(
    BuildContext context,
    WidgetRef ref,
    UserData userData,
    People people,
  ) {
    final peopleAction = PeopleAction(
      context: context,
      ref: ref,
      userData: userData,
    );

    return [
      IconButton(
        onPressed: () => peopleAction.openEditForm(people),
        tooltip: 'Modifier ${people.firstName}',
        icon: const Icon(Icons.edit_outlined),
      ),
      IconButton(
        onPressed: () => peopleAction.confirmAndDelete(people),
        tooltip: 'Supprimer ${people.firstName}',
        icon: const Icon(Icons.delete_outline),
      ),
    ];
  }
}
