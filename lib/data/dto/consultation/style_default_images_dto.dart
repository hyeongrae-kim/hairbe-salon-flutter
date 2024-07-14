import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/consultation/designer_image_dto.dart';
import 'package:hbsalon/data/dto/consultation/image_url_dto.dart';

part 'style_default_images_dto.g.dart';
part 'style_default_images_dto.freezed.dart';

@freezed
class StyleDefaultImagesDto with _$StyleDefaultImagesDto {
  factory StyleDefaultImagesDto({
    required List<DesignerImageDto> designerImages,
  }) = _StyleDefaultImagesDto;

  factory StyleDefaultImagesDto.fromJson(Map<String, dynamic> json) => _$StyleDefaultImagesDtoFromJson(json);
}