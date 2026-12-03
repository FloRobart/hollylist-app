import 'package:freezed_annotation/freezed_annotation.dart';

part 'people.freezed.dart';

/// A person close to the user, who gives it gifts.
@freezed
abstract class People with _$People {
  const People._();

  const factory People({
    required int id,
    required String firstName,
    required String? lastName,
    required DateTime? dateOfBirth,

    /// When false, only the day and the month of [dateOfBirth] are right.
    required bool isBirthYearKnown,
    required String? description,

    /// What the person likes.
    required List<String> interests,

    /// What the person does not like.
    required List<String> dislikes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _People;

  /// First name and last name, or the first name alone.
  String get fullName {
    final name = lastName;
    if (name == null || name.isEmpty) return firstName;

    return '$firstName $name';
  }

  /// Age in full years on a day, or null when nobody knows the year of birth.
  int? ageAt(DateTime day) {
    final birthDate = dateOfBirth;
    if (birthDate == null || !isBirthYearKnown) return null;

    final hasHadBirthdayThisYear =
        day.month > birthDate.month ||
        (day.month == birthDate.month && day.day >= birthDate.day);
    final age = day.year - birthDate.year;

    return hasHadBirthdayThisYear ? age : age - 1;
  }

  /// Age reached during a year, or null when nobody knows the year of birth.
  int? ageReachedIn(int year) {
    final birthDate = dateOfBirth;
    if (birthDate == null || !isBirthYearKnown) return null;

    return year - birthDate.year;
  }
}
