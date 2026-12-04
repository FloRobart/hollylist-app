import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/core/ui/utils/pluralize.dart';
import 'package:hollylist_app/ui/events/view_models/occurrence.dart';

/// Writes the date of an event, such as "samedi 12 décembre".
String writeOccurrenceDate(Occurrence occurrence, {required DateTime today}) {
  final date = occurrence.date;

  return date == null ? 'Date à préciser' : formatLongDate(date, today: today);
}

/// Writes the time left before an event, such as "dans 10 jours", or null while nobody knows its date.
String? writeOccurrenceTimeLeft(
  Occurrence occurrence, {
  required DateTime today,
}) {
  final date = occurrence.date;

  return date == null ? null : formatTimeLeft(date, today: today);
}

/// Writes the age reached on a birthday, such as "36 ans", or null for any other event.
String? writeReachedAge(Occurrence occurrence) {
  final date = occurrence.date;
  if (!occurrence.event.isBirthday || date == null) return null;

  final age = occurrence.onlyParticipant?.people.ageReachedIn(date.year);
  return age == null ? null : pluralize(age, 'an', 'ans');
}
