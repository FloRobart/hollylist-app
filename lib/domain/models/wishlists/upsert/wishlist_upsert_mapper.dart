import 'package:hollylist_app/data/models/wishlists/upsert/wishlist_upsert_dto.dart';
import 'package:hollylist_app/domain/models/wishlists/upsert/wishlist_upsert.dart';
import 'package:hollylist_app/utils/iso_date.dart';

extension WishlistUpsertMapper on WishlistUpsert {
  /// The date of an occasion of the calendar is not sent: the API computes it from the year.
  WishlistUpsertDto toDto() {
    final type = occasion?.type;
    final isDateChosenByUser = type != null && !type.isDatedByCalendar;

    return WishlistUpsertDto(
      name: name,
      occasionType: type?.apiName,
      occasionYear: occasion?.year,
      occasionDate: isDateChosenByUser
          ? formatNullableIsoDate(occasion?.date)
          : null,
    );
  }
}
