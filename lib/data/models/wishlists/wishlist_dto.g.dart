// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WishlistDto _$WishlistDtoFromJson(Map<String, dynamic> json) => _WishlistDto(
  id: (json['id'] as num).toInt(),
  name: json['wishlist_name'] as String?,
  occasionType: json['occasion_type'] as String?,
  occasionYear: (json['occasion_year'] as num?)?.toInt(),
  occasionDate: json['occasion_date'] as String?,
  shareToken: json['share_token'] as String?,
  shareExpiresOn: json['share_expires_on'] as String?,
  userId: (json['user_id'] as num).toInt(),
  createdAt: json['created_at'] as String,
  updatedAt: json['updated_at'] as String,
);

Map<String, dynamic> _$WishlistDtoToJson(_WishlistDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'wishlist_name': instance.name,
      'occasion_type': instance.occasionType,
      'occasion_year': instance.occasionYear,
      'occasion_date': instance.occasionDate,
      'share_token': instance.shareToken,
      'share_expires_on': instance.shareExpiresOn,
      'user_id': instance.userId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
