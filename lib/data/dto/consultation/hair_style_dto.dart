import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/consultation/designer_image_dto.dart';
import 'package:hbsalon/data/dto/consultation/image_url_dto.dart';

part 'hair_style_dto.g.dart';
part 'hair_style_dto.freezed.dart';

@freezed
class HairStyleDto with _$HairStyleDto {
  factory HairStyleDto({
    required int hairStyleId,
    required String category,
    required String styleName,
    required int categoryOrder,
    required int imageCount,
    required List<DesignerImageDto> imageList,
  }) = _HairStyleDto;

  factory HairStyleDto.fromJson(Map<String, dynamic> json) => _$HairStyleDtoFromJson(json);
}
