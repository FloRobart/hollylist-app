import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:hollylist_app/ui/core/ui/utils/format_date.dart';
import 'package:hollylist_app/ui/core/ui/utils/pluralize.dart';

/// Writes the date of birth and the age, such as "12 mai 1990 · 36 ans", or null when nobody
/// knows the date. Without the year, only the day and the month are written.
String? writeBirth(People people, {required DateTime today}) {
  final dateOfBirth = people.dateOfBirth;
  if (dateOfBirth == null) return null;

  final age = people.ageAt(today);
  if (age == null) return formatDate(dateOfBirth, customFormat: 'd MMMM');

  final birthDate = formatDate(dateOfBirth, customFormat: 'd MMMM yyyy');
  return '$birthDate · ${pluralize(age, 'an', 'ans')}';
}
