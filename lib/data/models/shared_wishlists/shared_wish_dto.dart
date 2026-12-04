import 'package:freezed_annotation/freezed_annotation.dart';

part 'shared_wish_dto.freezed.dart';
part 'shared_wish_dto.g.dart';

/// A wish of a shared wishlist, as the API sends it to the relatives.
@freezed
abstract class SharedWishDto with _$SharedWishDto {
  const factory SharedWishDto({
    required int id,
    @JsonKey(name: 'wish_name') required String name,
    @JsonKey(name: 'wish_description') required String? description,
    required double price,
    required String? link,
    @JsonKey(name: 'is_reserved') required bool isReserved,
    @JsonKey(name: 'reserved_by') required String? reservedBy,
  }) = _SharedWishDto;

  factory SharedWishDto.fromJson(Map<String, dynamic> json) =>
      _$SharedWishDtoFromJson(json);
}
