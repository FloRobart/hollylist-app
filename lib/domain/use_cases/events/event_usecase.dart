import 'package:hollylist_app/data/repositories/events/event_repository.dart';
import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/events/upsert/event_upsert.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides an [EventUseCase].
final eventUseCaseProvider = Provider<EventUseCase>((ref) {
  return EventUseCase(repository: ref.read(eventRepositoryProvider));
});

/// Use cases of the events.
class EventUseCase {
  EventUseCase({required this.repository});

  final EventRepository repository;

  /*=====*/
  /* GET */
  /*=====*/
  Future<List<Event>> getEvents() {
    return repository.getEvents();
  }

  /*======*/
  /* POST */
  /*======*/
  Future<Event> addEvent(EventUpsert event) {
    return repository.addEvent(event);
  }

  /*=====*/
  /* PUT */
  /*=====*/
  Future<Event> updateEvent(int id, EventUpsert event) {
    return repository.updateEvent(id, event);
  }

  /*========*/
  /* DELETE */
  /*========*/
  Future<void> deleteEvent(int id) {
    return repository.deleteEvent(id);
  }
}
