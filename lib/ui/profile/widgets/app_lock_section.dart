import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:flutter/material.dart';

/// Section of the code of the application: change it, or lock the application now.
class AppLockSection extends StatelessWidget {
  const AppLockSection({
    super.key,
    required this.onChangeCode,
    required this.onLockNow,
  });

  final VoidCallback onChangeCode;
  final VoidCallback onLockNow;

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
            'Le même sur tous vos appareils. Il est demandé à chaque ouverture, pour que vos proches ne voient pas leurs cadeaux.',
            style: theme.textTheme.bodySmall,
          ),

          const SizedBox(height: 8),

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
        ],
      ),
    );
  }
}
