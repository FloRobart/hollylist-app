// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reservation_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReservationDto _$ReservationDtoFromJson(Map<String, dynamic> json) =>
    _ReservationDto(
      wish: SharedWishDto.fromJson(json['wish'] as Map<String, dynamic>),
      reservationKey: json['reservation_key'] as String,
    );

Map<String, dynamic> _$ReservationDtoToJson(_ReservationDto instance) =>
    <String, dynamic>{
      'wish': instance.wish,
      'reservation_key': instance.reservationKey,
    };
