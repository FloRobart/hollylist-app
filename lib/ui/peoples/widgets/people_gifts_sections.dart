import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_action.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_group.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_group_section.dart';
import 'package:flutter/material.dart';

/// The gifts of a person: the ones to give by event, then the ones already given by year.
class PeopleGiftsSections extends StatelessWidget {
  const PeopleGiftsSections({
    super.key,
    required this.people,
    required this.userData,
    required this.giftAction,
  });

  final People people;
  final UserData userData;
  final GiftAction giftAction;

  @override
  Widget build(BuildContext context) {
    final giftsToGive = [
      ...userData.giftsOf(people.id, GiftStage.toBuy),
      ...userData.giftsOf(people.id, GiftStage.purchased),
    ];
    final givenGifts = userData.giftsOf(people.id, GiftStage.given);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (giftsToGive.isNotEmpty) ...[
          const SectionTitle(
            icon: Icons.card_giftcard,
            title: 'Cadeaux à offrir',
          ),
          for (final group in groupGiftsByOccasion(giftsToGive, userData))
            _buildGroup(group),
          const SizedBox(height: 8),
        ],

        /* Folded: the past must not hide what remains to do */
        if (givenGifts.isNotEmpty)
          ExpansionTile(
            title: Text('Déjà offerts (${givenGifts.length})'),
            leading: const Icon(Icons.redeem),
            tilePadding: EdgeInsets.zero,
            shape: const Border(),
            childrenPadding: const EdgeInsets.only(top: 8),
            children: [
              for (final group in groupGiftsByYear(givenGifts))
                _buildGroup(group),
            ],
          ),
      ],
    );
  }

  Widget _buildGroup(GiftGroup group) {
    return GiftGroupSection(
      group: group,
      userData: userData,
      giftAction: giftAction,
    );
  }
}
