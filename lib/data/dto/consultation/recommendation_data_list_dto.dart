import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/consultation/recommendation_data_dto.dart';

part 'recommendation_data_list_dto.g.dart';

part 'recommendation_data_list_dto.freezed.dart';

@freezed
class RecommendationDataListDto with _$RecommendationDataListDto {
  factory RecommendationDataListDto({
    required List<RecommendationDataDto> recommendationDataList,
  }) = _RecommendationDataListDto;

  factory RecommendationDataListDto.fromJson(Map<String, dynamic> json) => _$RecommendationDataListDtoFromJson(json);
}
