// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_wishlist_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedWishlistDto _$SharedWishlistDtoFromJson(Map<String, dynamic> json) =>
    _SharedWishlistDto(
      ownerName: json['owner_name'] as String,
      wishlistName: json['wishlist_name'] as String?,
      occasionType: json['occasion_type'] as String?,
      occasionYear: (json['occasion_year'] as num?)?.toInt(),
      occasionDate: json['occasion_date'] as String?,
      wishes: (json['wishes'] as List<dynamic>)
          .map((e) => SharedWishDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SharedWishlistDtoToJson(_SharedWishlistDto instance) =>
    <String, dynamic>{
      'owner_name': instance.ownerName,
      'wishlist_name': instance.wishlistName,
      'occasion_type': instance.occasionType,
      'occasion_year': instance.occasionYear,
      'occasion_date': instance.occasionDate,
      'wishes': instance.wishes,
    };
