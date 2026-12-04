import 'package:hollylist_app/data/models/events/event_dto.dart';
import 'package:hollylist_app/data/models/events/upsert/event_upsert_dto.dart';
import 'package:hollylist_app/data/services/api/events/event_api_client.dart';

class EventRepositoryRemote {
  const EventRepositoryRemote({required this.eventApiClient});

  final EventApiClient eventApiClient;

  /// Gets every event of the user from the API.
  Future<List<EventDto>> getEvents() async {
    final events = await eventApiClient.getEvents();
    return events.map(EventDto.fromJson).toList();
  }

  /// Adds an event with the API.
  Future<EventDto> addEvent(EventUpsertDto body) async {
    final event = await eventApiClient.addEvent(body.toJson());
    return EventDto.fromJson(event);
  }

  /// Changes an event with the API.
  Future<EventDto> updateEvent(int id, EventUpsertDto body) async {
    final event = await eventApiClient.updateEvent(id, body.toJson());
    return EventDto.fromJson(event);
  }

  /// Deletes an event with the API.
  Future<void> deleteEvent(int id) {
    return eventApiClient.deleteEvent(id);
  }
}
