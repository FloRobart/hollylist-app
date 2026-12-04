// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_wish_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SharedWishDto _$SharedWishDtoFromJson(Map<String, dynamic> json) =>
    _SharedWishDto(
      id: (json['id'] as num).toInt(),
      name: json['wish_name'] as String,
      description: json['wish_description'] as String?,
      price: (json['price'] as num).toDouble(),
      link: json['link'] as String?,
      isReserved: json['is_reserved'] as bool,
      reservedBy: json['reserved_by'] as String?,
    );

Map<String, dynamic> _$SharedWishDtoToJson(_SharedWishDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'wish_name': instance.name,
      'wish_description': instance.description,
      'price': instance.price,
      'link': instance.link,
      'is_reserved': instance.isReserved,
      'reserved_by': instance.reservedBy,
    };
