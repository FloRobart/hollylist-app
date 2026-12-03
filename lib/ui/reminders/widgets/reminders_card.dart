import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/reminders/view_models/reminders_action.dart';
import 'package:hollylist_app/ui/reminders/view_models/reminders_card_controller.dart';
import 'package:hollylist_app/ui/reminders/view_models/reminders_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Offers the reminders on the home page, until the user enables them or hides the card.
class RemindersCard extends ConsumerWidget {
  const RemindersCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(remindersControllerProvider).value;
    final isHidden = ref.watch(remindersCardControllerProvider).value ?? true;
    if (status != RemindersStatus.disabled || isHidden) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: CardContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.notifications_active_outlined,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Ne plus oublier un événement',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Recevez une notification 1 mois et 1 semaine avant, pour avoir le temps de trouver un cadeau.',
            ),
            const SizedBox(height: 12),
            _RemindersButtons(
              onEnable: () =>
                  RemindersAction(context: context, ref: ref).setEnabled(true),
              onHide: ref.read(remindersCardControllerProvider.notifier).hide,
            ),
          ],
        ),
      ),
    );
  }
}

class _RemindersButtons extends StatelessWidget {
  const _RemindersButtons({required this.onEnable, required this.onHide});

  final VoidCallback onEnable;
  final VoidCallback onHide;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        FilledButton(
          onPressed: onEnable,
          child: const Text('Activer les rappels'),
        ),
        TextButton(onPressed: onHide, child: const Text('Non merci')),
      ],
    );
  }
}
