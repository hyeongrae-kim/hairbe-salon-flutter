import 'package:freezed_annotation/freezed_annotation.dart';

part 'hair_style_image_dto.g.dart';
part 'hair_style_image_dto.freezed.dart';

@freezed
class HairStyleImageDto with _$HairStyleImageDto {
  factory HairStyleImageDto({
    required int id,
    required String url,
  }) = _HairStyleImageDto;

  factory HairStyleImageDto.fromJson(Map<String, dynamic> json) => _$HairStyleImageDtoFromJson(json);
}
