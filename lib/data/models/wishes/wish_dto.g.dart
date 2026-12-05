// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wish_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WishDto _$WishDtoFromJson(Map<String, dynamic> json) => _WishDto(
  id: (json['id'] as num).toInt(),
  name: json['wish_name'] as String,
  description: json['wish_description'] as String?,
  price: (json['price'] as num).toDouble(),
  link: json['link'] as String?,
  wishlistId: (json['wishlist_id'] as num).toInt(),
  userId: (json['user_id'] as num).toInt(),
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
);

Map<String, dynamic> _$WishDtoToJson(_WishDto instance) => <String, dynamic>{
  'id': instance.id,
  'wish_name': instance.name,
  'wish_description': instance.description,
  'price': instance.price,
  'link': instance.link,
  'wishlist_id': instance.wishlistId,
  'user_id': instance.userId,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};
