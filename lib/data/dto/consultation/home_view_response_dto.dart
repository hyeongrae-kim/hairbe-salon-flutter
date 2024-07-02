import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/consultation/home_default_data_dto.dart';
import 'package:hbsalon/data/dto/consultation/image_url_dto.dart';

part 'home_view_response_dto.g.dart';
part 'home_view_response_dto.freezed.dart';

@freezed
class HomeViewResponseDto with _$HomeViewResponseDto {
  factory HomeViewResponseDto({
    required HomeDefaultDataDto defaultData,
    required List<ImageUrlDto> customerImages,
  }) = _HomeViewResponseDto;

  factory HomeViewResponseDto.fromJson(Map<String, dynamic> json) => _$HomeViewResponseDtoFromJson(json);
}
