import 'package:hollylist_app/utils/calendar_days.dart';
import 'package:intl/intl.dart';

/* Beyond this number of days, a number of months is easier to grasp */
const int _maxDaysLeftInDays = 45;
const double _averageDaysPerMonth = 30.44;

/// Writes a date with its numbers, such as "12/05/1990".
String? formatDate(DateTime? date, {String? customFormat}) {
  if (date == null) return null;

  return _writeFirstDay(DateFormat(customFormat ?? 'dd/MM/yyyy').format(date));
}

/// Writes a date in full, such as "samedi 12 décembre". The year is only written when it is not
/// the one of [today].
String formatLongDate(DateTime date, {required DateTime today}) {
  final format = date.year == today.year ? 'EEEE d MMMM' : 'EEEE d MMMM yyyy';

  return _writeFirstDay(DateFormat(format).format(date));
}

/// Writes the time left before a date: "aujourd'hui", "demain", "dans 10 jours", "dans 3 mois".
String formatTimeLeft(DateTime date, {required DateTime today}) {
  final daysLeft = countDaysBetween(today, date);
  if (daysLeft == 0) return 'aujourd\'hui';
  if (daysLeft == 1) return 'demain';
  if (daysLeft <= _maxDaysLeftInDays) return 'dans $daysLeft jours';

  return 'dans ${(daysLeft / _averageDaysPerMonth).round()} mois';
}

/// In French, the first day of a month is written "1er".
String _writeFirstDay(String date) {
  return date.replaceFirstMapped(
    RegExp(r'(^| )1 (?=\p{L})', unicode: true),
    (match) => '${match[1]}1er ',
  );
}
