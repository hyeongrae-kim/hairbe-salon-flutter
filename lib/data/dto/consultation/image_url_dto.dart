import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_url_dto.g.dart';
part 'image_url_dto.freezed.dart';

@freezed
class ImageUrlDto with _$ImageUrlDto {
  factory ImageUrlDto({
    required String imageUrl,
    bool? isFaceSwap,
  }) = _ImageUrlDto;

  factory ImageUrlDto.fromJson(Map<String, dynamic> json) => _$ImageUrlDtoFromJson(json);
}
