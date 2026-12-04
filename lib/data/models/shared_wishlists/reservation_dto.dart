import 'package:hollylist_app/data/models/shared_wishlists/shared_wish_dto.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'reservation_dto.freezed.dart';
part 'reservation_dto.g.dart';

/// A reservation, as the API sends it back to the relative who made it.
@freezed
abstract class ReservationDto with _$ReservationDto {
  const factory ReservationDto({
    required SharedWishDto wish,

    /// The only way to cancel the reservation: the API cannot give it again.
    @JsonKey(name: 'reservation_key') required String reservationKey,
  }) = _ReservationDto;

  factory ReservationDto.fromJson(Map<String, dynamic> json) =>
      _$ReservationDtoFromJson(json);
}
