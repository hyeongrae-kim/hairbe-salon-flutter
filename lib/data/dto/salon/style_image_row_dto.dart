import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/salon/hair_style_criteria_dto.dart';
import 'package:hbsalon/data/dto/salon/image_data_dto.dart';

part 'style_image_row_dto.g.dart';
part 'style_image_row_dto.freezed.dart';

@freezed
class StyleImageRowDto with _$StyleImageRowDto {
  factory StyleImageRowDto({
    required List<HairStyleCriteriaDto> hairStyleCriteria,
    required String? description,
    required List<ImageDataDto> imageDataList,
  }) = _StyleImageRowDto;

  factory StyleImageRowDto.fromJson(Map<String, dynamic> json) => _$StyleImageRowDtoFromJson(json);
}