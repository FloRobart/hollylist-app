// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_wishlist_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedWishlistDto _$SharedWishlistDtoFromJson(Map<String, dynamic> json) =>
    _SharedWishlistDto(
      ownerName: json['owner_name'] as String,
      wishes: (json['wishes'] as List<dynamic>)
          .map((e) => SharedWishDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SharedWishlistDtoToJson(_SharedWishlistDto instance) =>
    <String, dynamic>{
      'owner_name': instance.ownerName,
      'wishes': instance.wishes,
    };
