import 'package:freezed_annotation/freezed_annotation.dart';

part 'wish_dto.freezed.dart';
part 'wish_dto.g.dart';

/// A wish of the user, as sent by the API.
@freezed
abstract class WishDto with _$WishDto {
  const factory WishDto({
    required int id,
    @JsonKey(name: 'wish_name') required String name,
    @JsonKey(name: 'wish_description') required String? description,
    required double price,
    required String? link,
    @JsonKey(name: 'wishlist_id') required int wishlistId,
    @JsonKey(name: 'user_id') required int userId,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'updated_at') required String updatedAt,
  }) = _WishDto;

  factory WishDto.fromJson(Map<String, dynamic> json) =>
      _$WishDtoFromJson(json);
}
