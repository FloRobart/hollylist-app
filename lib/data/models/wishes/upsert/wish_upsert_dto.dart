import 'package:freezed_annotation/freezed_annotation.dart';

part 'wish_upsert_dto.freezed.dart';
part 'wish_upsert_dto.g.dart';

/// A wish, as the API expects it to create it or to change it.
@freezed
abstract class WishUpsertDto with _$WishUpsertDto {
  const factory WishUpsertDto({
    @JsonKey(name: 'wish_name') required String name,
    @JsonKey(name: 'wish_description') required String? description,
    required double price,
    required String? link,

    /// The wishlist of a new wish. Not sent for a change: a wish never moves to another wishlist.
    @JsonKey(name: 'wishlist_id', includeIfNull: false) int? wishlistId,
  }) = _WishUpsertDto;

  factory WishUpsertDto.fromJson(Map<String, dynamic> json) =>
      _$WishUpsertDtoFromJson(json);
}
