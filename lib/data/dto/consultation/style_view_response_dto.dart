import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/consultation/image_url_dto.dart';
import 'package:hbsalon/data/dto/consultation/style_default_images_dto.dart';

part 'style_view_response_dto.g.dart';
part 'style_view_response_dto.freezed.dart';

@freezed
class StyleViewResponseDto with _$StyleViewResponseDto {
  factory StyleViewResponseDto({
    required StyleDefaultImagesDto defaultImages,
    required List<ImageUrlDto> customerImages,
  }) = _StyleViewResponseDto;

  factory StyleViewResponseDto.fromJson(Map<String, dynamic> json) => _$StyleViewResponseDtoFromJson(json);
}
