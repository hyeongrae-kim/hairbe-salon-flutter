import 'package:freezed_annotation/freezed_annotation.dart';

part 'ai_image_url_dto.g.dart';

part 'ai_image_url_dto.freezed.dart';

@freezed
class AiImageUrlDto with _$AiImageUrlDto {
  factory AiImageUrlDto({
    required String imageUrl,
    required bool? isFaceSwap,
  }) = _AiImageUrlDto;

  factory AiImageUrlDto.fromJson(Map<String, dynamic> json) => _$AiImageUrlDtoFromJson(json);
}
