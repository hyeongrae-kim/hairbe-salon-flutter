import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/consultation/hair_style_dto.dart';

part 'hair_styles_dto.g.dart';
part 'hair_styles_dto.freezed.dart';

@freezed
class HairStylesDto with _$HairStylesDto {
  factory HairStylesDto({
    required String category,
    required List<HairStyleDto> styleList,
}) = _HairStylesDto;

  factory HairStylesDto.fromJson(Map<String, dynamic> json) => _$HairStylesDtoFromJson(json);
}