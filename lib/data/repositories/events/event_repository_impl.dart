import 'package:hollylist_app/data/models/events/event_dto_mapper.dart';
import 'package:hollylist_app/data/repositories/events/event_repository.dart';
import 'package:hollylist_app/data/repositories/events/event_repository_remote.dart';
import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/events/upsert/event_upsert.dart';
import 'package:hollylist_app/domain/models/events/upsert/event_upsert_mapper.dart';

/// Converts the events between the format of the API and the one of the application.
class EventRepositoryImpl implements EventRepository {
  const EventRepositoryImpl({required this.remote});

  final EventRepositoryRemote remote;

  @override
  Future<List<Event>> getEvents() async {
    final eventsDto = await remote.getEvents();
    return eventsDto.map((eventDto) => eventDto.toDomain()).toList();
  }

  @override
  Future<Event> addEvent(EventUpsert event) async {
    final eventDto = await remote.addEvent(event.toDto());
    return eventDto.toDomain();
  }

  @override
  Future<Event> updateEvent(int id, EventUpsert event) async {
    final eventDto = await remote.updateEvent(id, event.toDto());
    return eventDto.toDomain();
  }

  @override
  Future<void> deleteEvent(int id) {
    return remote.deleteEvent(id);
  }
}
