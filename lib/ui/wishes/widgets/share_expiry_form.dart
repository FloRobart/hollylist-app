import 'package:hollylist_app/domain/models/wishlists/wishlist.dart';
import 'package:hollylist_app/ui/core/ui/forms/date_field.dart';
import 'package:hollylist_app/ui/core/ui/forms/submit_button.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/ui/widgets/form_sheet.dart';
import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:flutter/material.dart';

/// What the user chooses for the link of a wishlist: its last day, null if it never expires.
typedef ShareExpiry = ({DateTime? expiresOn});

/// Form of the last day of the link of a wishlist, when it is created or later.
/// Gives back a [ShareExpiry]. The last day is optional: without it, the link never expires.
class ShareExpiryForm extends StatefulWidget {
  const ShareExpiryForm({
    super.key,
    required this.wishlist,
    required this.isNewLink,
  });

  final Wishlist wishlist;

  /// Whether the link is created, rather than only its last day changed.
  final bool isNewLink;

  @override
  State<ShareExpiryForm> createState() => _ShareExpiryFormState();
}

class _ShareExpiryFormState extends State<ShareExpiryForm> {
  final DateTime _today = getToday();
  DateTime? _expiresOn;

  @override
  void initState() {
    super.initState();
    final currentExpiry = widget.wishlist.shareExpiresOn;

    /* A day that is over cannot be kept: the API refuses it, the link would not work anymore */
    final isCurrentExpiryToCome =
        currentExpiry != null && !currentExpiry.isBefore(_today);
    _expiresOn = isCurrentExpiryToCome ? currentExpiry : null;
  }

  /// The day after the occasion, once the gifts are given: suggested while it is to come.
  DateTime? get _dayAfterOccasion {
    final occasionDate = widget.wishlist.occasion?.date;
    if (occasionDate == null) return null;

    final dayAfter = DateTime(
      occasionDate.year,
      occasionDate.month,
      occasionDate.day + 1,
    );
    if (dayAfter.isBefore(_today)) return null;

    return dayAfter;
  }

  void _submit() {
    Navigator.of(context).pop<ShareExpiry>((expiresOn: _expiresOn));
  }

  @override
  Widget build(BuildContext context) {
    final suggestedDay = _dayAfterOccasion;

    return FormSheetBody(
      title: widget.isNewLink
          ? 'Partager ${quote(widget.wishlist.title)}'
          : 'Durée du lien',
      submitButton: SubmitButton(
        onPressed: _submit,
        label: widget.isNewLink ? 'Créer le lien' : 'Enregistrer',
      ),
      children: [
        const Text(
          'Le lien peut s\'arrêter tout seul après l\'occasion : vos proches '
          'ne pourront plus ouvrir votre liste. Vous pourrez le prolonger.',
        ),
        const SizedBox(height: 16),
        DateField(
          label: 'Dernier jour du lien (facultatif)',
          date: _expiresOn,
          onChanged: (date) => setState(() => _expiresOn = date),
          emptyText: 'Jamais',
          icon: Icons.timer_outlined,
          firstDate: _today,
        ),

        if (suggestedDay != null && suggestedDay != _expiresOn)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ActionChip(
                avatar: const Icon(Icons.event_available_outlined),
                label: Text(
                  'Le lendemain : ${formatLongDate(suggestedDay, today: _today)}',
                ),
                onPressed: () => setState(() => _expiresOn = suggestedDay),
              ),
            ),
          ),
      ],
    );
  }
}
