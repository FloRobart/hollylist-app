import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/ui/core/themes/status_colors.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/core/ui/widgets/card_container.dart';
import 'package:hollylist_app/ui/core/ui/widgets/section_title.dart';
import 'package:hollylist_app/ui/core/ui/widgets/status_pill.dart';
import 'package:hollylist_app/ui/wishes/view_models/share_link.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_share_action.dart';
import 'package:hollylist_app/ui/wishes/view_models/wishlist_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/* What the relatives can do with the link, told wherever the user decides to share it */
const String _sharingExplanation =
    'Vos proches voient cette liste sans créer de compte, et peuvent réserver '
    'un cadeau pour ne pas l\'acheter à deux. Vous ne saurez pas lequel : '
    'la surprise est gardée.';

/// Shares a wishlist with a secret link: creates it, copies it, sets until when it works,
/// replaces it or stops it.
class WishlistShareCard extends ConsumerWidget {
  const WishlistShareCard({
    super.key,
    required this.wishlist,
    required this.today,
  });

  final Wishlist wishlist;
  final DateTime today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shareAction = WishlistShareAction(context: context, ref: ref);

    return CardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionTitle(
            icon: Icons.share_outlined,
            title: 'Partager cette liste',
          ),
          _buildContent(shareAction),
        ],
      ),
    );
  }

  Widget _buildContent(WishlistShareAction shareAction) {
    final shareToken = wishlist.shareToken;
    if (shareToken == null) {
      return _NotShared(wishlist: wishlist, shareAction: shareAction);
    }

    if (wishlist.isLinkExpired(today)) {
      return _Expired(
        wishlist: wishlist,
        today: today,
        shareAction: shareAction,
      );
    }

    return _Shared(
      wishlist: wishlist,
      shareToken: shareToken,
      today: today,
      shareAction: shareAction,
    );
  }
}

/// The wishlist is not shared yet: explains what sharing does, and offers to do it.
class _NotShared extends StatelessWidget {
  const _NotShared({required this.wishlist, required this.shareAction});

  final Wishlist wishlist;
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
          onPressed: () => shareAction.createLink(wishlist),
          icon: const Icon(Icons.link),
          label: const Text('Créer le lien de partage'),
        ),
      ],
    );
  }
}

/// The link works: the link itself, until when it works, and what can be done with it.
class _Shared extends StatelessWidget {
  const _Shared({
    required this.wishlist,
    required this.shareToken,
    required this.today,
    required this.shareAction,
  });

  final Wishlist wishlist;
  final String shareToken;
  final DateTime today;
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
            label: 'Cette liste est partagée',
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

        const SizedBox(height: 8),
        _LinkExpiryLine(
          wishlist: wishlist,
          today: today,
          shareAction: shareAction,
        ),

        Wrap(
          spacing: 8,
          children: [
            TextButton.icon(
              onPressed: () => shareAction.confirmAndRenewLink(wishlist),
              icon: const Icon(Icons.autorenew),
              label: const Text('Nouveau lien'),
            ),
            TextButton.icon(
              onPressed: () => shareAction.confirmAndStopSharing(wishlist),
              icon: const Icon(Icons.link_off),
              label: const Text('Arrêter le partage'),
            ),
          ],
        ),
      ],
    );
  }
}

/// Until when the link works, and the button to change it.
class _LinkExpiryLine extends StatelessWidget {
  const _LinkExpiryLine({
    required this.wishlist,
    required this.today,
    required this.shareAction,
  });

  final Wishlist wishlist;
  final DateTime today;
  final WishlistShareAction shareAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(
          Icons.timer_outlined,
          size: 20,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            writeLinkExpiry(wishlist.shareExpiresOn, today: today),
            style: theme.textTheme.bodyMedium,
          ),
        ),
        TextButton(
          onPressed: () => shareAction.changeExpiry(wishlist),
          child: const Text('Modifier'),
        ),
      ],
    );
  }
}

/// The last day of the link is over: the relatives cannot open the wishlist anymore.
class _Expired extends StatelessWidget {
  const _Expired({
    required this.wishlist,
    required this.today,
    required this.shareAction,
  });

  final Wishlist wishlist;
  final DateTime today;
  final WishlistShareAction shareAction;

  @override
  Widget build(BuildContext context) {
    final lastDay = formatLongDate(wishlist.shareExpiresOn!, today: today);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: StatusPill(
            icon: Icons.link_off,
            label: 'Le lien a expiré',
            colors: StatusColors.of(context).missing,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Son dernier jour était le $lastDay : vos proches ne peuvent plus '
          'ouvrir cette liste. Prolongez-le pour qu\'il marche à nouveau, '
          'sans avoir à le renvoyer.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),

        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton.tonalIcon(
              onPressed: () => shareAction.changeExpiry(wishlist),
              icon: const Icon(Icons.update),
              label: const Text('Prolonger le lien'),
            ),
            TextButton.icon(
              onPressed: () => shareAction.confirmAndStopSharing(wishlist),
              icon: const Icon(Icons.link_off),
              label: const Text('Arrêter le partage'),
            ),
          ],
        ),
      ],
    );
  }
}
