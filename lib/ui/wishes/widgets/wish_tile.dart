import 'package:hollylist_app/domain/models/wishes/wish.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_price.dart';
import 'package:flutter/material.dart';

/// A wish in the wishlist of the user. A tap opens its details.
class WishTile extends StatelessWidget {
  const WishTile({super.key, required this.wish, required this.onTap});

  final Wish wish;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final description = wish.description;

    return ListTile(
      onTap: onTap,
      leading: const Icon(Icons.favorite_outline),
      title: Text(wish.name),
      subtitle: description == null
          ? null
          : Text(description, maxLines: 2, overflow: TextOverflow.ellipsis),

      /* A wish without price is shown without it, rather than with a misleading 0 */
      trailing: wish.price > 0
          ? Text(
              formatPrice(wish.price),
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            )
          : null,
    );
  }
}
