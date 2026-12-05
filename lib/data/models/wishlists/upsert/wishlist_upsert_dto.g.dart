// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_upsert_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WishlistUpsertDto _$WishlistUpsertDtoFromJson(Map<String, dynamic> json) =>
    _WishlistUpsertDto(
      name: json['wishlist_name'] as String?,
      occasionType: json['occasion_type'] as String?,
      occasionYear: (json['occasion_year'] as num?)?.toInt(),
      occasionDate: json['occasion_date'] as String?,
    );

Map<String, dynamic> _$WishlistUpsertDtoToJson(_WishlistUpsertDto instance) =>
    <String, dynamic>{
      'wishlist_name': instance.name,
      'occasion_type': instance.occasionType,
      'occasion_year': instance.occasionYear,
      'occasion_date': instance.occasionDate,
    };
