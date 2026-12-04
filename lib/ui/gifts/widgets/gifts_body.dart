import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_price.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/core/ui/widgets/empty_list_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/selectable_chip.dart';
import 'package:hollylist_app/ui/core/ui/widgets/user_data_builder.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_action.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_group.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_stage.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_totals.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_group_section.dart';
import 'package:hollylist_app/ui/gifts/widgets/gift_stage_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Content of the page of the gifts: one stage at a time, so that the list stays short.
class GiftsBody extends ConsumerStatefulWidget {
  const GiftsBody({super.key});

  @override
  ConsumerState<GiftsBody> createState() => _GiftsBodyState();
}

class _GiftsBodyState extends ConsumerState<GiftsBody> {
  GiftStage _stage = GiftStage.toBuy;

  @override
  Widget build(BuildContext context) {
    return UserDataBuilder(
      builder: (context, userData) {
        final gifts = userData.gifts
            .where((gift) => userData.stageOf(gift) == _stage)
            .toList();

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _StageChips(
                userData: userData,
                stage: _stage,
                onChanged: (stage) => setState(() => _stage = stage),
              ),
              const SizedBox(height: 16),
              ..._buildGifts(userData, gifts),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _buildGifts(UserData userData, List<Gift> gifts) {
    if (gifts.isEmpty) return [_EmptyStage(stage: _stage)];

    final giftAction = GiftAction(
      context: context,
      ref: ref,
      userData: userData,
    );

    return [
      if (sumGiftPrices(gifts) > 0) ...[
        _StageTotal(stage: _stage, total: sumGiftPrices(gifts)),
        const SizedBox(height: 16),
      ],
      for (final group in _group(gifts, userData))
        GiftGroupSection(
          group: group,
          userData: userData,
          giftAction: giftAction,
          isPeopleShown: _stage != GiftStage.idea,
        ),
    ];
  }

  List<GiftGroup> _group(List<Gift> gifts, UserData userData) {
    return switch (_stage) {
      GiftStage.idea => groupGiftsByPeople(gifts, userData),
      GiftStage.given => groupGiftsByYear(gifts),
      GiftStage.toBuy ||
      GiftStage.purchased => groupGiftsByOccasion(gifts, userData),
    };
  }
}

/// The stages of the gifts, with the number of gifts at each of them.
class _StageChips extends StatelessWidget {
  const _StageChips({
    required this.userData,
    required this.stage,
    required this.onChanged,
  });

  static const List<GiftStage> _orderedStages = [
    GiftStage.toBuy,
    GiftStage.idea,
    GiftStage.purchased,
    GiftStage.given,
  ];

  final UserData userData;
  final GiftStage stage;
  final ValueChanged<GiftStage> onChanged;

  int _count(GiftStage countedStage) {
    return userData.gifts
        .where((gift) => userData.stageOf(gift) == countedStage)
        .length;
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final choice in _orderedStages)
          SelectableChip(
            label: '${choice.pluralLabel} (${_count(choice)})',
            icon: choice.icon,
            isSelected: choice == stage,
            onSelected: (_) => onChanged(choice),
          ),
      ],
    );
  }
}

/// The total price of the gifts of a stage.
class _StageTotal extends StatelessWidget {
  const _StageTotal({required this.stage, required this.total});

  final GiftStage stage;
  final double total;

  String get _label {
    return switch (stage) {
      GiftStage.idea => 'Si vous achetiez tout',
      GiftStage.toBuy => 'Reste à acheter',
      GiftStage.purchased => 'Déjà acheté',
      GiftStage.given => 'Déjà offert',
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CardContainer(
      child: Row(
        children: [
          Expanded(child: Text(_label, style: theme.textTheme.bodyLarge)),
          Text(
            formatPrice(total),
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/// Explains how to fill a stage that has no gift.
class _EmptyStage extends StatelessWidget {
  const _EmptyStage({required this.stage});

  final GiftStage stage;

  @override
  Widget build(BuildContext context) {
    return EmptyListMessage(
      icon: stage.icon,
      message: switch (stage) {
        GiftStage.idea => 'Aucune idée notée.\nDès que vous en avez une, notez-la ici pour ne pas l\'oublier.',
        GiftStage.toBuy => 'Rien à acheter pour le moment.\nUn cadeau choisi pour un événement apparaîtra ici.',
        GiftStage.purchased => 'Aucun cadeau acheté en attente.',
        GiftStage.given => 'Aucun cadeau offert pour le moment.\nLes cadeaux arrivent ici après leur événement.',
      },
    );
  }
}
