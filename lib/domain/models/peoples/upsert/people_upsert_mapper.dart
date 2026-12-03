import 'package:hollylist_app/data/models/peoples/upsert/people_upsert_dto.dart';
import 'package:hollylist_app/domain/models/peoples/upsert/people_upsert.dart';
import 'package:hollylist_app/utils/iso_date.dart';

extension PeopleUpsertMapper on PeopleUpsert {
  PeopleUpsertDto toDto() {
    return PeopleUpsertDto(
      firstName: firstName,
      lastName: lastName,
      dateOfBirth: formatNullableIsoDate(dateOfBirth),
      isBirthYearKnown: isBirthYearKnown,
      description: description,
      interests: interests,
      dislikes: dislikes,
      eventIds: eventIds,
    );
  }
}
