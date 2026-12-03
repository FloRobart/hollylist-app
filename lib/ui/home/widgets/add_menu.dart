import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/event_action.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_action.dart';
import 'package:hollylist_app/ui/peoples/view_models/people_action.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Asks what to add, then opens the right form.
Future<void> showAddMenu(
  BuildContext context,
  WidgetRef ref,
  UserData userData,
) async {
  final openForm = await showSheet<VoidCallback>(
    context,
    (_) => _AddMenu(
      onAddGift: GiftAction(
        context: context,
        ref: ref,
        userData: userData,
      ).openCreateForm,
      onAddPeople: () => PeopleAction(
        context: context,
        ref: ref,
        userData: userData,
      ).openCreateForm(),
      onAddEvent: () =>
          EventAction(context: context, ref: ref).openCreateForm(userData),
    ),
  );

  openForm?.call();
}

class _AddMenu extends StatelessWidget {
  const _AddMenu({
    required this.onAddGift,
    required this.onAddPeople,
    required this.onAddEvent,
  });

  final VoidCallback onAddGift;
  final VoidCallback onAddPeople;
  final VoidCallback onAddEvent;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _AddMenuTile(
          icon: Icons.card_giftcard,
          title: 'Un cadeau ou une idée',
          subtitle: 'À offrir, ou juste à noter pour plus tard',
          openForm: onAddGift,
        ),
        _AddMenuTile(
          icon: Icons.person_add_alt_1,
          title: 'Un proche',
          subtitle: 'Famille, amis, collègues...',
          openForm: onAddPeople,
        ),
        _AddMenuTile(
          icon: Icons.event_outlined,
          title: 'Un événement',
          subtitle: 'Mariage, naissance, crémaillère, fête des mères...',
          openForm: onAddEvent,
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

/// One thing to add. Closes the menu, which then opens the form.
class _AddMenuTile extends StatelessWidget {
  const _AddMenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.openForm,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback openForm;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      onTap: () => Navigator.of(context).pop(openForm),
    );
  }
}
