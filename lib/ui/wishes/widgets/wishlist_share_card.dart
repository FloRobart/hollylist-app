import 'package:hollylist_app/ui/core/themes/status_colors.dart';
import 'package:hollylist_app/ui/core/ui/utils/error_message.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/core/ui/widgets/status_pill.dart';
import 'package:hollylist_app/ui/wishes/view_models/share_link.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_share_action.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_share_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/* What the relatives can do with the link, told wherever the user decides to share it */
const String _sharingExplanation =
    'Vos proches voient votre liste sans créer de compte, et peuvent réserver '
    'un cadeau pour ne pas l\'acheter à deux. Vous ne saurez pas lequel : '
    'la surprise est gardée.';

/// Shares the wishlist with a secret link: creates it, copies it, replaces it or stops it.
class WishlistShareCard extends ConsumerWidget {
  const WishlistShareCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shareTokenAsync = ref.watch(wishlistShareViewModelProvider);
    final shareAction = WishlistShareAction(context: context, ref: ref);

    return CardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionTitle(
            icon: Icons.share_outlined,
            title: 'Partager ma liste',
          ),
          _buildContent(context, ref, shareTokenAsync, shareAction),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<String?> shareTokenAsync,
    WishlistShareAction shareAction,
  ) {
    if (shareTokenAsync.hasValue) {
      final shareToken = shareTokenAsync.value;
      if (shareToken == null) return _NotShared(shareAction: shareAction);

      return _Shared(shareToken: shareToken, shareAction: shareAction);
    }

    final error = shareTokenAsync.error;
    if (error == null) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(describeError(error)),
        TextButton.icon(
          onPressed: () => ref.invalidate(wishlistShareViewModelProvider),
          icon: const Icon(Icons.refresh),
          label: const Text('Réessayer'),
        ),
      ],
    );
  }
}

/// The wishlist is not shared yet: explains what sharing does, and offers to do it.
class _NotShared extends StatelessWidget {
  const _NotShared({required this.shareAction});

  final WishlistShareAction shareAction;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Envoyez un lien à vos proches. $_sharingExplanation',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: shareAction.createLink,
          icon: const Icon(Icons.link),
          label: const Text('Créer le lien de partage'),
        ),
      ],
    );
  }
}

/// The wishlist is shared: the link, and what can be done with it.
class _Shared extends StatelessWidget {
  const _Shared({required this.shareToken, required this.shareAction});

  final String shareToken;
  final WishlistShareAction shareAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: StatusPill(
            icon: Icons.check_circle_outline,
            label: 'Votre liste est partagée',
            colors: StatusColors.of(context).ready,
          ),
        ),
        const SizedBox(height: 8),
        Text(_sharingExplanation, style: theme.textTheme.bodyMedium),

        const SizedBox(height: 12),
        SelectableText(
          buildShareLink(shareToken),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),

        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton.tonalIcon(
              onPressed: () => shareAction.copyShareLink(shareToken),
              icon: const Icon(Icons.copy),
              label: const Text('Copier le lien'),
            ),
            OutlinedButton.icon(
              onPressed: () => shareAction.openAsRelative(shareToken),
              icon: const Icon(Icons.visibility_outlined),
              label: const Text('Voir comme un proche'),
            ),
          ],
        ),

        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          children: [
            TextButton.icon(
              onPressed: shareAction.confirmAndRenewLink,
              icon: const Icon(Icons.autorenew),
              label: const Text('Nouveau lien'),
            ),
            TextButton.icon(
              onPressed: shareAction.confirmAndStopSharing,
              icon: const Icon(Icons.link_off),
              label: const Text('Arrêter le partage'),
            ),
          ],
        ),
      ],
    );
  }
}
