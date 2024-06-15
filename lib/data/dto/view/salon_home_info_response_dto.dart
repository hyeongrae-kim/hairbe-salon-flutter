import 'package:freezed_annotation/freezed_annotation.dart';

part 'salon_home_info_response_dto.g.dart';
part 'salon_home_info_response_dto.freezed.dart';

@freezed
class SalonHomeInfoResponseDto with _$SalonHomeInfoResponseDto{
  factory SalonHomeInfoResponseDto({
    required String backgroudImageUrl,
    required String designerPageThumbnailUrl,
    required String? englishName,
    required String koreanName,
    required String description,
    required String designerDescription,
}) = _SalonHomeInfoResponseDto;

  factory SalonHomeInfoResponseDto.fromJson(Map<String, dynamic> json) => _$SalonHomeInfoResponseDtoFromJson(json);
}