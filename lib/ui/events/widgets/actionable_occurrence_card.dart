import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/ui/events/widgets/occurrence_card.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_action.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_occasion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// An event to come. For a single person, its button does what comes next: choose a gift,
/// or mark the chosen one as purchased.
class ActionableOccurrenceCard extends ConsumerWidget {
  const ActionableOccurrenceCard({
    super.key,
    required this.occurrence,
    required this.userData,
    this.isInPeoplePage = false,
  });

  final Occurrence occurrence;
  final UserData userData;

  /// Whether the card is already in the page of the person.
  final bool isInPeoplePage;

  /// The page of the person, or the one of the event when it concerns several people.
  String get _path {
    final onlyParticipant = occurrence.onlyParticipant;

    return onlyParticipant == null || isInPeoplePage
        ? AppRoutes.eventDetailsOf(occurrence.event.id)
        : AppRoutes.peopleDetailsOf(onlyParticipant.people.id);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final onlyParticipant = occurrence.onlyParticipant;
    final giftAction = GiftAction(
      context: context,
      ref: ref,
      userData: userData,
    );

    return OccurrenceCard(
      occurrence: occurrence,
      today: userData.today,
      onTap: () => context.push(_path),
      action: onlyParticipant == null
          ? null
          : _buildAction(onlyParticipant, giftAction),
    );
  }

  Widget? _buildAction(
    OccurrenceParticipant participant,
    GiftAction giftAction,
  ) {
    return switch (participant.progress) {
      GiftProgress.missing => _ChooseGiftButton(
        onPressed: () => giftAction.chooseGift(
          peopleId: participant.people.id,
          occasion: GiftOccasion(
            event: occurrence.event,
            year: occurrence.date?.year,
          ),
        ),
      ),
      GiftProgress.toBuy => _GiftsToBuy(
        gifts: participant.gifts.where((gift) => !gift.isPurchased).toList(),
        onPurchased: (gift) => giftAction.markAsPurchased(gift, true),
      ),
      GiftProgress.ready => null,
    };
  }
}

class _ChooseGiftButton extends StatelessWidget {
  const _ChooseGiftButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.card_giftcard),
      label: const Text('Choisir un cadeau'),
    );
  }
}

/// The gifts chosen but not purchased yet, each with the button that marks it as purchased.
class _GiftsToBuy extends StatelessWidget {
  const _GiftsToBuy({required this.gifts, required this.onPurchased});

  final List<Gift> gifts;
  final ValueChanged<Gift> onPurchased;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final gift in gifts)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: OutlinedButton.icon(
              onPressed: () => onPurchased(gift),
              icon: const Icon(Icons.check),
              label: Text('J\'ai acheté ${quote(gift.name)}'),
            ),
          ),
      ],
    );
  }
}
