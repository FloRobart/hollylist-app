import 'package:hollylist_app/data/services/auth/auth_manager.dart';
import 'package:hollylist_app/domain/models/events/event.dart';
import 'package:hollylist_app/domain/models/events/upsert/event_upsert.dart';
import 'package:hollylist_app/domain/use_cases/events/event_usecase.dart';
import 'package:hollylist_app/ui/gifts/view_models/gift_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the events of the user.
final eventViewModelProvider =
    AsyncNotifierProvider<EventViewModel, List<Event>>(EventViewModel.new);

/// ViewModel of the list of the events.
class EventViewModel extends AsyncNotifier<List<Event>> {
  EventUseCase get _useCase => ref.read(eventUseCaseProvider);

  List<Event> get _currentEvents => state.value ?? <Event>[];

  @override
  Future<List<Event>> build() async {
    /* Rebuilt at each login and logout: the events of a user never stay after its session */
    final authStatus = ref.watch(authNotifierProvider);
    if (authStatus != AuthStatus.authenticated) return <Event>[];

    return _useCase.getEvents();
  }

  /// Loads the list again, keeping the former one on the screen meanwhile.
  /// After a failure, the error is thrown and the former list stays on the screen.
  Future<void> refresh() async {
    final events = await _useCase.getEvents();
    state = AsyncData(events);
  }

  /// Creates an event on the server, then adds it to the list.
  Future<Event> addEvent(EventUpsert event) async {
    final createdEvent = await _useCase.addEvent(event);
    state = AsyncData([..._currentEvents, createdEvent]);
    return createdEvent;
  }

  /// Changes an event on the server, then replaces it in the list.
  Future<void> editEvent(int id, EventUpsert event) async {
    final updatedEvent = await _useCase.updateEvent(id, event);
    state = AsyncData(
      _currentEvents
          .map((current) => current.id == id ? updatedEvent : current)
          .toList(),
    );
  }

  /// Deletes an event on the server, then removes it from the list and from its gifts.
  Future<void> deleteEvent(int id) async {
    await _useCase.deleteEvent(id);
    state = AsyncData(_currentEvents.where((event) => event.id != id).toList());
    ref.read(giftViewModelProvider.notifier).forgetEvent(id);
  }
}
