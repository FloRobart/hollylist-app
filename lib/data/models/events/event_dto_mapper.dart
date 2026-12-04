import 'package:hollylist_app/data/models/events/event_dto.dart';
import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:hollylist_app/utils/iso_date.dart';

extension EventDtoMapper on EventDto {
  Event toDomain() {
    return Event(
      id: id,
      type: EventType.fromApiName(type),
      name: name,
      description: description,
      date: parseNullableIsoDate(date),
      isYearly: isYearly,
      nextDate: parseNullableIsoDate(nextDate),
      participants: participants
          .map((participant) => participant.toDomain())
          .toList(),
    );
  }
}

extension EventParticipantDtoMapper on EventParticipantDto {
  EventParticipant toDomain() {
    return EventParticipant(
      peopleId: peopleId,
      nextDate: parseNullableIsoDate(nextDate),
    );
  }
}
