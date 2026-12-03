/// Writes a date as "YYYY-MM-DD" for the API, without time nor time zone: a date of birth is a
/// day of the calendar, which must not change from one time zone to another.
String formatIsoDate(DateTime date) {
  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');

  return '$year-$month-$day';
}

/// Writes a date that can be missing as "YYYY-MM-DD" for the API.
String? formatNullableIsoDate(DateTime? date) {
  return date == null ? null : formatIsoDate(date);
}

/// Reads a "YYYY-MM-DD" date of the API, at midnight in the time zone of the device.
DateTime parseIsoDate(String isoDate) {
  final parts = isoDate.split('-').map(int.parse).toList();
  return DateTime(parts[0], parts[1], parts[2]);
}

/// Reads a "YYYY-MM-DD" date of the API that can be missing.
DateTime? parseNullableIsoDate(String? isoDate) {
  return isoDate == null ? null : parseIsoDate(isoDate);
}
