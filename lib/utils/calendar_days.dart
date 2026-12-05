import 'dart:math';

/// The current day, at midnight in the time zone of the device.
DateTime getToday() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

/// Counts the days from a day to another one, negative if the second day is before the first one.
/// Computed in UTC, where every day lasts 24 hours: a day of 23 or 25 hours would shift the count.
int countDaysBetween(DateTime from, DateTime to) {
  final fromInUtc = DateTime.utc(from.year, from.month, from.day);
  final toInUtc = DateTime.utc(to.year, to.month, to.day);

  return toInUtc.difference(fromInUtc).inDays;
}

/// Moves a day to another year. The 29th of February becomes the 28th in a common year.
DateTime moveToYear(DateTime date, int year) {
  /* The day 0 of a month is the last day of the month before */
  final lastDayOfMonth = DateTime(year, date.month + 1, 0).day;

  return DateTime(year, date.month, min(date.day, lastDayOfMonth));
}
