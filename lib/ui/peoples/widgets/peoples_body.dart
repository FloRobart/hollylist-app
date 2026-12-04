import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/core/ui/widgets/empty_list_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/user_data_builder.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/* Below this number of people, the whole list is visible: a search field would only be in the way */
const int _minPeoplesForSearch = 8;

/// Content of the page of the people: a search field when they are many, then each person.
class PeoplesBody extends StatefulWidget {
  const PeoplesBody({super.key});

  @override
  State<PeoplesBody> createState() => _PeoplesBodyState();
}

class _PeoplesBodyState extends State<PeoplesBody> {
  String _searchedText = '';

  List<People> _findPeoples(UserData userData) {
    final searchedName = _searchedText.trim().toLowerCase();

    return userData.peoples
        .where((people) => people.fullName.toLowerCase().contains(searchedName))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return UserDataBuilder(
      builder: (context, userData) {
        final hasSearchField = userData.peoples.length >= _minPeoplesForSearch;

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (hasSearchField) ...[
                TextField(
                  onChanged: (text) => setState(() => _searchedText = text),
                  decoration: const InputDecoration(
                    labelText: 'Chercher un proche',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              ..._buildPeoples(context, userData),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildPeoples(BuildContext context, UserData userData) {
    if (userData.peoples.isEmpty) {
      return const [
        EmptyListMessage(
          icon: Icons.person_add_alt_1,
          message: 'Aucun proche pour le moment.\nAjoutez-en un avec le bouton en bas de l\'écran.',
        ),
      ];
    }

    final peoples = _findPeoples(userData);
    if (peoples.isEmpty) {
      return const [
        EmptyListMessage(
          icon: Icons.search_off,
          message: 'Aucun proche ne porte ce nom.',
        ),
      ];
    }

    return [
      for (final people in peoples)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: PeopleCard(
            people: people,
            userData: userData,
            onTap: () => context.push(AppRoutes.peopleDetailsOf(people.id)),
          ),
        ),
    ];
  }
}
