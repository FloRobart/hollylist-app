import 'package:hollylist_app/domain/models/events/event_type.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_upsert.freezed.dart';

/// What the user enters in the form of an event, to create it or to change it.
@freezed
abstract class EventUpsert with _$EventUpsert {
  const factory EventUpsert({
    required EventType type,
    required String? name,
    required String? description,
    required DateTime? date,
    required bool isYearly,
    required List<int> peopleIds,
  }) = _EventUpsert;
}
