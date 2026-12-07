import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:flutter/material.dart';

/// Section of the code of the application. With a code: change it, lock the application now, or
/// remove the code. Without a code: choose one.
class AppLockSection extends StatelessWidget {
  const AppLockSection({
    super.key,
    required this.hasCode,
    required this.onChangeCode,
    required this.onLockNow,
    required this.onRemoveCode,
    required this.onChooseCode,
  });

  final bool hasCode;
  final VoidCallback onChangeCode;
  final VoidCallback onLockNow;
  final VoidCallback onRemoveCode;
  final VoidCallback onChooseCode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Code de l\'application', style: theme.textTheme.titleMedium),

          const SizedBox(height: 4),

          Text(
            hasCode
                ? 'Le même sur tous vos appareils. Il est demandé à chaque ouverture, pour que vos proches ne voient pas leurs cadeaux.'
                : 'Aucun code : HollyList s\'ouvre directement, sur tous vos appareils. Un code à 4 chiffres évite que vos proches tombent sur leurs cadeaux.',
            style: theme.textTheme.bodySmall,
          ),

          const SizedBox(height: 8),

          if (hasCode) ...[
            TextButton.icon(
              onPressed: onChangeCode,
              icon: const Icon(Icons.pin_outlined),
              label: const Text('Changer le code'),
            ),
            TextButton.icon(
              onPressed: onLockNow,
              icon: const Icon(Icons.lock_outline),
              label: const Text('Verrouiller maintenant'),
            ),
            TextButton.icon(
              onPressed: onRemoveCode,
              icon: const Icon(Icons.lock_open_outlined),
              label: const Text('Supprimer le code'),
            ),
          ],

          if (!hasCode)
            TextButton.icon(
              onPressed: onChooseCode,
              icon: const Icon(Icons.pin_outlined),
              label: const Text('Choisir un code'),
            ),
        ],
      ),
    );
  }
}
