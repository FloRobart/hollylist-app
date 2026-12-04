// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wish_upsert_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WishUpsertDto _$WishUpsertDtoFromJson(Map<String, dynamic> json) =>
    _WishUpsertDto(
      name: json['wish_name'] as String,
      description: json['wish_description'] as String?,
      price: (json['price'] as num).toDouble(),
      link: json['link'] as String?,
    );

Map<String, dynamic> _$WishUpsertDtoToJson(_WishUpsertDto instance) =>
    <String, dynamic>{
      'wish_name': instance.name,
      'wish_description': instance.description,
      'price': instance.price,
      'link': instance.link,
    };
