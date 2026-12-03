import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_action.dart';
import 'package:hollylist_app/ui/peoples/view_models/people_action.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_events_section.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_gifts_sections.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_ideas_section.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_knowledge_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Content of the page of a person: what comes next, what is known of it, its ideas, its gifts.
class PeopleDetailsBody extends ConsumerWidget {
  const PeopleDetailsBody({
    super.key,
    required this.people,
    required this.userData,
  });

  final People people;
  final UserData userData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final giftAction = GiftAction(
      context: context,
      ref: ref,
      userData: userData,
    );
    final peopleAction = PeopleAction(
      context: context,
      ref: ref,
      userData: userData,
    );

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PeopleEventsSection(
            people: people,
            userData: userData,
            onEdit: () => peopleAction.openEditForm(people),
          ),

          PeopleKnowledgeCard(
            people: people,
            today: userData.today,
            onEdit: () => peopleAction.openEditForm(people),
          ),
          const SizedBox(height: 24),

          PeopleIdeasSection(
            people: people,
            userData: userData,
            giftAction: giftAction,
          ),

          PeopleGiftsSections(
            people: people,
            userData: userData,
            giftAction: giftAction,
          ),
        ],
      ),
    );
  }
}
