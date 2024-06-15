import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/view/hair_style_filter_dto.dart';
import 'package:hbsalon/data/dto/view/hair_style_image_dto.dart';

part 'style_image_dto.g.dart';
part 'style_image_dto.freezed.dart';

@freezed
class StyleImageDto with _$StyleImageDto {
  factory StyleImageDto({
    required HairStyleFilterDto hairStyleFilterDto,
    required String? description,
    required List<HairStyleImageDto> hairStyleImageDtoList,
  }) = _StyleImageDto;

  factory StyleImageDto.fromJson(Map<String, dynamic> json) => _$StyleImageDtoFromJson(json);
}