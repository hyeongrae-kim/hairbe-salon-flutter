import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/consultation/ai_image_url_dto.dart';
import 'package:hbsalon/data/dto/consultation/image_url_dto.dart';

part 'recommendation_data_dto.g.dart';
part 'recommendation_data_dto.freezed.dart';

@freezed
class RecommendationDataDto with _$RecommendationDataDto {
  factory RecommendationDataDto({
    required int hairStyleId,
    required String styleName,
    required String category,
    required List<AiImageUrlDto> imageDataList,
  }) = _RecommendationDataDto;

  factory RecommendationDataDto.fromJson(Map<String, dynamic> json) => _$RecommendationDataDtoFromJson(json);
}
