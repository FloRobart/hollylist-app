import 'package:hollylist_app/domain/models/reminders/reminders_status.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/reminders/view_models/reminders_action.dart';
import 'package:hollylist_app/ui/reminders/view_models/reminders_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Section of the profile where the reminders are enabled or disabled on this device.
class RemindersSection extends ConsumerWidget {
  const RemindersSection({super.key});

  String _describe(RemindersStatus status) {
    return switch (status) {
      RemindersStatus.enabled || RemindersStatus.disabled => 'Une notification sur cet appareil, 1 mois et 1 semaine avant chaque événement.',
      RemindersStatus.blocked => 'Les notifications de HollyList sont bloquées : autorisez-les dans les réglages de votre appareil ou de votre navigateur.',
      RemindersStatus.unsupported => 'Non disponibles sur cet appareil. Sur iPhone, ajoutez d\'abord HollyList à l\'écran d\'accueil.',
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status =
        ref.watch(remindersControllerProvider).value ??
        RemindersStatus.disabled;
    final canBeChanged =
        status == RemindersStatus.enabled || status == RemindersStatus.disabled;

    return CardContainer(
      padding: EdgeInsets.zero,
      child: MergeSemantics(
        child: ListTile(
          leading: const Icon(Icons.notifications_active_outlined),
          title: const Text('Rappels des événements'),

          /* Not in the switch: its texts would be grey, and hard to read, when it cannot be changed */
          subtitle: Text(_describe(status)),
          trailing: Switch(
            value: status == RemindersStatus.enabled,
            onChanged: canBeChanged
                ? RemindersAction(context: context, ref: ref).setEnabled
                : null,
          ),
        ),
      ),
    );
  }
}
