import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/register/hair_style_pick_dto.dart';

part 'hair_style_pick_response_dto.g.dart';
part 'hair_style_pick_response_dto.freezed.dart';

@freezed
class HairStylePickResponseDto with _$HairStylePickResponseDto {
  factory HairStylePickResponseDto({
    required List<HairStylePickDto> styleList,
  }) = _HairStylePickResponseDto;

  factory HairStylePickResponseDto.fromJson(Map<String, dynamic> json) => _$HairStylePickResponseDtoFromJson(json);
}
