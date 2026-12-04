import 'package:hollylist_app/domain/models/gifts/gift.dart';
import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/core/ui/utils/french_text.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_occasion.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_totals.dart';

/// Gifts shown together under a title.
class GiftGroup {
  const GiftGroup({required this.title, required this.gifts, this.date});

  final String title;
  final List<Gift> gifts;

  /// The date of the event of the gifts, if somebody knows it.
  final DateTime? date;

  double get totalPrice => sumGiftPrices(gifts);
}

/// Groups gifts by person, in alphabetical order.
List<GiftGroup> groupGiftsByPeople(Iterable<Gift> gifts, UserData userData) {
  return [
    for (final people in userData.peoples)
      GiftGroup(
        title: people.fullName,
        gifts: gifts.where((gift) => gift.peopleId == people.id).toList(),
      ),
  ].where((group) => group.gifts.isNotEmpty).toList();
}

/// Groups gifts by occasion: the closest event first, the gifts without date last.
List<GiftGroup> groupGiftsByOccasion(Iterable<Gift> gifts, UserData userData) {
  final giftsByTitle = <String, List<Gift>>{};
  for (final gift in gifts) {
    giftsByTitle
        .putIfAbsent(_writeOccasion(gift, userData), () => [])
        .add(gift);
  }

  return [
    for (final MapEntry(key: title, value: giftsOfTitle)
        in giftsByTitle.entries)
      GiftGroup(
        title: title,
        gifts: giftsOfTitle,
        date: _findDate(giftsOfTitle.first, userData),
      ),
  ]..sort(_compareDates);
}

/// Groups gifts by year, from the latest to the oldest.
List<GiftGroup> groupGiftsByYear(Iterable<Gift> gifts) {
  final years = gifts.map(_findYear).nonNulls.toSet().toList()
    ..sort((first, second) => second.compareTo(first));

  return [
    for (final year in years)
      GiftGroup(
        title: '$year',
        gifts: gifts.where((gift) => _findYear(gift) == year).toList(),
      ),
  ];
}

/// Writes the title of a group with the time left before its event: "Noël 2026 · dans 23 jours".
String writeGroupTitle(GiftGroup group, {required DateTime today}) {
  final date = group.date;
  if (date == null) return group.title;

  return '${group.title} · ${formatTimeLeft(date, today: today)}';
}

/// The year of a gift, or the one of its purchase.
int? _findYear(Gift gift) => gift.year ?? gift.purchaseDate?.year;

/// Writes the occasion of a gift. Each birthday has its own date: the person is then named.
String _writeOccasion(Gift gift, UserData userData) {
  final occasion = GiftOccasion.ofGift(gift, userData);
  if (occasion == GiftOccasion.idea) return 'Sans événement';

  final People? people = userData.findPeople(gift.peopleId);
  final isBirthday = occasion.event?.isBirthday ?? false;
  if (!isBirthday || people == null) return occasion.label;

  return '${occasion.event!.label} ${writeOf(people.firstName)}';
}

DateTime? _findDate(Gift gift, UserData userData) {
  return userData
      .occurrencesOf(gift.peopleId)
      .where(
        (occurrence) =>
            isGiftPlannedFor(gift, occurrence.event, occurrence.date),
      )
      .firstOrNull
      ?.date;
}

/// Order of the groups: the closest date first, the ones without date last.
int _compareDates(GiftGroup first, GiftGroup second) {
  final firstDate = first.date;
  final secondDate = second.date;
  if (firstDate == null && secondDate == null) return 0;
  if (firstDate == null) return 1;
  if (secondDate == null) return -1;

  return firstDate.compareTo(secondDate);
}
