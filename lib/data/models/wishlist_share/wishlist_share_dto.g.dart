// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_share_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WishlistShareDto _$WishlistShareDtoFromJson(Map<String, dynamic> json) =>
    _WishlistShareDto(
      wishlistId: (json['wishlist_id'] as num).toInt(),
      shareToken: json['share_token'] as String?,
      expiresOn: json['expires_on'] as String?,
    );

Map<String, dynamic> _$WishlistShareDtoToJson(_WishlistShareDto instance) =>
    <String, dynamic>{
      'wishlist_id': instance.wishlistId,
      'share_token': instance.shareToken,
      'expires_on': instance.expiresOn,
    };
