import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/view/style_image_dto.dart';

part 'style_image_list_dto.g.dart';
part 'style_image_list_dto.freezed.dart';

@freezed
class StyleImageListDto with _$StyleImageListDto {
  factory StyleImageListDto ({
    required List<StyleImageDto> styleImageLists
}) = _StyleImageListDto;

  factory StyleImageListDto.fromJson(Map<String, dynamic> json) => _$StyleImageListDtoFromJson(json);
}