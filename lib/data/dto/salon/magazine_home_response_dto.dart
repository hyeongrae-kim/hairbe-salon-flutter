import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/salon/style_image_row_dto.dart';

part 'magazine_home_response_dto.g.dart';
part 'magazine_home_response_dto.freezed.dart';

@freezed
class MagazineHomeResponseDto with _$MagazineHomeResponseDto {
  factory MagazineHomeResponseDto({
    required List<StyleImageRowDto> styleImageRows,
  }) = _MagazineHomeResponseDto;

  factory MagazineHomeResponseDto.fromJson(Map<String, dynamic> json) => _$MagazineHomeResponseDtoFromJson(json);
}
