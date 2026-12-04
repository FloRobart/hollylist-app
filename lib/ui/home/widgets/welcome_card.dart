import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/peoples/view_models/people_action.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Shown to a new user: what the application does, and the only thing to do first.
class WelcomeCard extends ConsumerWidget {
  const WelcomeCard({super.key, required this.userData});

  final UserData userData;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return CardContainer(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Bienvenue !',
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 20),

          const _WelcomeLine(
            icon: Icons.groups_outlined,
            text:
                'Notez ce que vos proches aiment, et ce qu\'ils n\'aiment pas.',
          ),
          const _WelcomeLine(
            icon: Icons.lightbulb_outline,
            text: 'Gardez vos idées de cadeaux dès qu\'elles vous viennent.',
          ),
          const _WelcomeLine(
            icon: Icons.notifications_active_outlined,
            text:
                'Recevez un rappel 1 mois et 1 semaine avant chaque événement.',
          ),

          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () => PeopleAction(
              context: context,
              ref: ref,
              userData: userData,
            ).openCreateForm(),
            icon: const Icon(Icons.person_add_alt_1),
            label: const Text('Ajouter mon premier proche'),
          ),
        ],
      ),
    );
  }
}

class _WelcomeLine extends StatelessWidget {
  const _WelcomeLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 14),
          Expanded(child: Text(text, style: theme.textTheme.bodyLarge)),
        ],
      ),
    );
  }
}
