import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'event.freezed.dart';

/// Something that happens to the people of the user: a birthday, Christmas, a wedding...
/// Its date can be unknown.
@freezed
abstract class Event with _$Event {
  const Event._();

  const factory Event({
    required int id,
    required EventType type,
    required String? name,
    required String? description,

    /// The date chosen by the user. Null for the types of the calendar, and while nobody knows it.
    required DateTime? date,
    required bool isYearly,

    /// Today or the closest day to come. Null while nobody knows it, when the event is over, and
    /// for the birthdays: each participant then has its own.
    required DateTime? nextDate,
    required List<EventParticipant> participants,
  }) = _Event;

  /// The name given by the user, or the label of the type.
  String get label => name ?? type.label;

  bool get isBirthday => type == EventType.birthday;

  /// Whether the event happened once, on a date that is over.
  bool get isOver => date != null && !isYearly && nextDate == null;

  bool concerns(int peopleId) {
    return participants.any((participant) => participant.peopleId == peopleId);
  }

  /// The next date of the event for a person, or null if it has none.
  DateTime? nextDateOf(int peopleId) {
    return participants
        .where((participant) => participant.peopleId == peopleId)
        .firstOrNull
        ?.nextDate;
  }
}

/// A person concerned by an event, with the next date of the event for this person.
@freezed
abstract class EventParticipant with _$EventParticipant {
  const factory EventParticipant({
    required int peopleId,
    required DateTime? nextDate,
  }) = _EventParticipant;
}
