import 'package:hollylist_app/config/constantes.dart';
import 'package:hollylist_app/ui/core/view_models/user_data.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';
import 'package:hollylist_app/utils/calendar_days.dart';

/// The events to come, sorted by how soon they are.
class HomeSections {
  HomeSections(this.userData);

  final UserData userData;

  /// The events of the coming month: the ones to take care of now.
  late final List<Occurrence> close = _datedOccurrences
      .where(
        (occurrence) => _daysBefore(occurrence) <= Constantes.closeEventDays,
      )
      .toList();

  /// The other events with a date.
  late final List<Occurrence> later = _datedOccurrences
      .where(
        (occurrence) => _daysBefore(occurrence) > Constantes.closeEventDays,
      )
      .toList();

  /// The events whose date nobody knows yet. The birthdays are left out: they are asked for in
  /// the page of each person, and would fill the home page.
  late final List<Occurrence> withoutDate = userData.occurrences
      .where(
        (occurrence) => occurrence.date == null && !occurrence.event.isBirthday,
      )
      .toList();

  Iterable<Occurrence> get _datedOccurrences {
    return userData.occurrences.where((occurrence) => occurrence.date != null);
  }

  int _daysBefore(Occurrence occurrence) {
    return countDaysBetween(userData.today, occurrence.date!);
  }
}
