import 'package:freezed_annotation/freezed_annotation.dart';

part 'hair_style_criteria_dto.g.dart';
part 'hair_style_criteria_dto.freezed.dart';

@freezed
class HairStyleCriteriaDto with _$HairStyleCriteriaDto {
  factory HairStyleCriteriaDto({
    required String categoryName,
    required String styleName,
  }) = _HairStyleCriteriaDto;

  factory HairStyleCriteriaDto.fromJson(Map<String, dynamic> json) => _$HairStyleCriteriaDtoFromJson(json);
}
