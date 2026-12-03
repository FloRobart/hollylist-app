import 'package:hollylist_app/data/models/events/upsert/event_upsert_dto.dart';
import 'package:hollylist_app/domain/models/events/upsert/event_upsert.dart';
import 'package:hollylist_app/utils/iso_date.dart';

extension EventUpsertMapper on EventUpsert {
  EventUpsertDto toDto() {
    return EventUpsertDto(
      type: type.apiName,
      name: name,
      description: description,
      date: formatNullableIsoDate(date),
      isYearly: isYearly,
      peopleIds: peopleIds,
    );
  }
}
