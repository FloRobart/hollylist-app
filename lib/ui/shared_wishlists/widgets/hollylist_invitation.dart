import 'package:hollylist_app/config/app_config.dart';
import 'package:hollylist_app/routing/routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Discreet invitation, at the bottom of a shared wishlist, for a relative to create its own.
/// It stays small and below the wishes: the relative came to choose a gift, not to sign up.
class HollyListInvitation extends StatelessWidget {
  const HollyListInvitation({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        children: [
          const Divider(),
          const SizedBox(height: 12),
          Text(
            'Vous voulez partager votre liste d\'envies, vous aussi ?',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),

          /* Not logged in, the route guard leads to the login first */
          TextButton.icon(
            onPressed: () => context.go(AppRoutes.wishlists),
            icon: const Icon(Icons.favorite_outline),
            label: Text('Créer ma liste sur ${AppConfig.appName}'),
          ),
        ],
      ),
    );
  }
}
