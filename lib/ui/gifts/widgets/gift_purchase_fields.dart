import 'package:hollylist_app/ui/core/ui/forms/date_field.dart';
import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:flutter/material.dart';

/// The purchase of a gift: whether it is done, and its date.
typedef GiftPurchase = ({bool isPurchased, DateTime? date});

/// Fields of the purchase of a gift. The date follows the switch, and the other way around: a
/// purchase that is done has a past date, a planned one has a future date.
class GiftPurchaseFields extends StatelessWidget {
  const GiftPurchaseFields({
    super.key,
    required this.purchase,
    required this.onChanged,
  });

  final GiftPurchase purchase;
  final ValueChanged<GiftPurchase> onChanged;

  void _changeSwitch(bool isPurchased) {
    onChanged((
      isPurchased: isPurchased,
      date: isPurchased ? getToday() : null,
    ));
  }

  void _changeDate(DateTime? date) {
    if (date == null) {
      onChanged((isPurchased: purchase.isPurchased, date: null));
      return;
    }

    onChanged((isPurchased: !date.isAfter(getToday()), date: date));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SwitchListTile(
          value: purchase.isPurchased,
          onChanged: _changeSwitch,
          title: const Text('Déjà acheté'),
          secondary: const Icon(Icons.shopping_bag_outlined),
          contentPadding: EdgeInsets.zero,
        ),
        const SizedBox(height: 8),
        DateField(
          label: purchase.isPurchased
              ? 'Date d\'achat'
              : 'Achat prévu le (facultatif)',
          date: purchase.date,
          onChanged: _changeDate,
          emptyText: purchase.isPurchased ? 'Date inconnue' : 'Pas de date',
        ),
      ],
    );
  }
}
