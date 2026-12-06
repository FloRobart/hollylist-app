import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/ui/core/themes/status_colors.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/core/ui/utils/system_share.dart';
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

/* Height of a button: the box keeps it with or without its copy button */
const double _linkBoxHeight = 48;

/// Shares a wishlist with a secret link: creates it, shares or copies it, sets until when it works,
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
    final shareToken = wishlist.shareToken;
    final isLinkWorking = shareToken != null && !wishlist.isLinkExpired(today);

    return CardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionTitle(
            icon: Icons.share_outlined,
            title: 'Partager cette liste',
            action: isLinkWorking
                ? _MoreLinkActionsMenu(
                    wishlist: wishlist,
                    shareToken: shareToken,
                    shareAction: shareAction,
                  )
                : null,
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

/// The actions done rarely on a link that works, kept in a menu so that sharing stays obvious.
class _MoreLinkActionsMenu extends StatelessWidget {
  const _MoreLinkActionsMenu({
    required this.wishlist,
    required this.shareToken,
    required this.shareAction,
  });

  final Wishlist wishlist;
  final String shareToken;
  final WishlistShareAction shareAction;

  @override
  Widget build(BuildContext context) {
    final errorColor = Theme.of(context).colorScheme.error;

    return PopupMenuButton<VoidCallback>(
      tooltip: 'Autres actions sur le lien',
      icon: const Icon(Icons.more_vert),

      /* Compact, so that the title of the card keeps its height */
      style: IconButton.styleFrom(visualDensity: VisualDensity.compact),
      onSelected: (action) => action(),
      itemBuilder: (context) => [
        PopupMenuItem(
          value: () => shareAction.openAsRelative(shareToken),
          child: const ListTile(
            leading: Icon(Icons.visibility_outlined),
            title: Text('Voir comme un proche'),
          ),
        ),
        PopupMenuItem(
          value: () => shareAction.confirmAndRenewLink(wishlist),
          child: const ListTile(
            leading: Icon(Icons.autorenew),
            title: Text('Créer un nouveau lien'),
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: () => shareAction.confirmAndStopSharing(wishlist),
          child: ListTile(
            leading: Icon(Icons.link_off, color: errorColor),
            title: Text(
              'Arrêter le partage',
              style: TextStyle(color: errorColor),
            ),
          ),
        ),
      ],
    );
  }
}

/// The wishlist is not shared yet: explains what sharing does, and shares it in one tap.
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
          _sharingExplanation,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () => shareAction.createAndShareLink(wishlist),
          icon: Icon(Icons.adaptive.share),
          label: const Text('Partager'),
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
    /* Without a share menu, as in most browsers of computers, copying becomes the main action */
    final canShareWithSystem = isSystemShareAvailable;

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
        Text(
          _sharingExplanation,
          style: Theme.of(context).textTheme.bodyMedium,
        ),

        const SizedBox(height: 12),
        _ShareLinkBox(
          link: buildShareLink(shareToken),
          onCopy: canShareWithSystem
              ? () => shareAction.copyShareLink(shareToken)
              : null,
        ),

        const SizedBox(height: 12),
        if (canShareWithSystem)
          FilledButton.icon(
            onPressed: () => shareAction.shareLink(wishlist, shareToken),
            icon: Icon(Icons.adaptive.share),
            label: const Text('Partager le lien'),
          )
        else
          FilledButton.icon(
            onPressed: () => shareAction.copyShareLink(shareToken),
            icon: const Icon(Icons.copy),
            label: const Text('Copier le lien'),
          ),

        const SizedBox(height: 8),
        _LinkExpiryLine(
          wishlist: wishlist,
          today: today,
          shareAction: shareAction,
        ),
      ],
    );
  }
}

/// The link itself, on one line, with a small button to copy it when copying is not the main action.
class _ShareLinkBox extends StatelessWidget {
  const _ShareLinkBox({required this.link, required this.onCopy});

  final String link;

  /// Null when the main button of the card already copies the link.
  final VoidCallback? onCopy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final copyAction = onCopy;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        constraints: const BoxConstraints(minHeight: _linkBoxHeight),
        padding: EdgeInsets.only(left: 12, right: copyAction == null ? 12 : 4),
        child: Row(
          children: [
            Icon(
              Icons.link,
              size: 20,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                link,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            if (copyAction != null)
              IconButton(
                onPressed: copyAction,
                tooltip: 'Copier le lien',
                icon: const Icon(Icons.copy),
              ),
          ],
        ),
      ),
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
