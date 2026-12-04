import 'package:hollylist_app/domain/models/wishes/wish.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_price.dart';
import 'package:hollylist_app/ui/core/ui/widgets/detail_line.dart';
import 'package:hollylist_app/ui/core/ui/widgets/edit_buttons.dart';
import 'package:hollylist_app/ui/core/ui/widgets/link_buttons.dart';
import 'package:flutter/material.dart';

/// Details of a wish of the user, and what can be done with it.
class WishDetails extends StatelessWidget {
  const WishDetails({
    super.key,
    required this.wish,
    required this.onOpenLink,
    required this.onCopyLink,
    required this.onEdit,
    required this.onDelete,
  });

  final Wish wish;
  final VoidCallback onOpenLink;
  final VoidCallback onCopyLink;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final description = wish.description;
    final link = wish.link;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(wish.name, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),

          if (wish.price > 0)
            DetailLine(
              icon: Icons.sell_outlined,
              text: formatPrice(wish.price),
            ),
          if (description != null)
            DetailLine(icon: Icons.notes, text: description),
          if (link != null) DetailLine(icon: Icons.link, text: link),

          const SizedBox(height: 8),
          if (link != null) LinkButtons(onOpen: onOpenLink, onCopy: onCopyLink),
          EditButtons(onEdit: onEdit, onDelete: onDelete),
        ],
      ),
    );
  }
}
