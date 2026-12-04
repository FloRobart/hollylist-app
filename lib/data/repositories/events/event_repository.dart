import 'package:hollylist_app/data/repositories/events/event_repository_impl.dart';
import 'package:hollylist_app/data/repositories/events/event_repository_remote.dart';
import 'package:hollylist_app/data/services/api/events/event_api_client.dart';
import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/events/upsert/event_upsert.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides an [EventRepository].
final eventRepositoryProvider = Provider<EventRepository>((ref) {
  final remote = EventRepositoryRemote(
    eventApiClient: ref.read(eventApiClientProvider),
  );

  return EventRepositoryImpl(remote: remote);
});

/// Repository interface for the events of the user.
abstract class EventRepository {
  Future<List<Event>> getEvents();
  Future<Event> addEvent(EventUpsert event);
  Future<Event> updateEvent(int id, EventUpsert event);
  Future<void> deleteEvent(int id);
}
