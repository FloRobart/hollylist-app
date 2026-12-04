import 'package:hollylist_app/domain/models/peoples/people.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'people_upsert.freezed.dart';

/// What the user enters in the form of a person, to create it or to change it.
@freezed
abstract class PeopleUpsert with _$PeopleUpsert {
  const factory PeopleUpsert({
    required String firstName,
    required String? lastName,
    required DateTime? dateOfBirth,
    required bool isBirthYearKnown,
    required String? description,
    required List<String> interests,
    required List<String> dislikes,

    /// The events that concern the person.
    required List<int> eventIds,
  }) = _PeopleUpsert;

  /// The content of an existing person, to change a part of it.
  factory PeopleUpsert.fromPeople(
    People people, {
    required List<int> eventIds,
  }) {
    return PeopleUpsert(
      firstName: people.firstName,
      lastName: people.lastName,
      dateOfBirth: people.dateOfBirth,
      isBirthYearKnown: people.isBirthYearKnown,
      description: people.description,
      interests: people.interests,
      dislikes: people.dislikes,
      eventIds: eventIds,
    );
  }
}
