import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/ui/events/widgets/gift_progress_pills.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_action.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_occasion.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_tile.dart';
import 'package:hollylist_app/ui/peoples/widgets/people_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// A person in the page of an event, with its gifts for this event and a button to add one.
class EventParticipantCard extends ConsumerWidget {
  const EventParticipantCard({
    super.key,
    required this.event,
    required this.year,
    required this.participant,
    required this.userData,
  });

  final Event event;
  final int year;
  final OccurrenceParticipant participant;
  final UserData userData;

  /// The date of the birthday of the person, or null for an event that has the same date for everyone.
  String? get _birthdayText {
    if (!event.isBirthday) return null;

    final date = event.nextDateOf(participant.people.id);
    if (date == null) return 'Date de naissance inconnue';

    return formatLongDate(date, today: userData.today);
  }

  /// A gift added here is for the event and the year of the page. The year of an event that
  /// happens once is the one of its date.
  GiftOccasion get _occasion {
    return GiftOccasion(
      event: event,
      year: event.isYearly ? year : event.date?.year,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final people = participant.people;
    final birthdayText = _birthdayText;
    final giftAction = GiftAction(
      context: context,
      ref: ref,
      userData: userData,
    );

    return CardContainer(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            onTap: () => context.push(AppRoutes.peopleDetailsOf(people.id)),
            minVerticalPadding: 12,
            leading: PeopleAvatar(people: people),
            title: Text(people.fullName),
            subtitle: birthdayText == null ? null : Text(birthdayText),
            trailing: IconButton(
              onPressed: () => giftAction.chooseGift(
                peopleId: people.id,
                occasion: _occasion,
              ),
              tooltip: 'Ajouter un cadeau pour ${people.firstName}',
              icon: const Icon(Icons.add_circle_outline),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: ParticipantPills(participant: participant),
          ),
          for (final gift in participant.gifts)
            GiftTile(
              gift: gift,
              userData: userData,
              onTap: () => giftAction.openDetails(gift),
              onPurchased: () => giftAction.markAsPurchased(gift, true),
            ),
        ],
      ),
    );
  }
}
