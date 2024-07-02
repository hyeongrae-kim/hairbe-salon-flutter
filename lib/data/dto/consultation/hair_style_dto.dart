import 'package:freezed_annotation/freezed_annotation.dart';

part 'hair_style_dto.g.dart';
part 'hair_style_dto.freezed.dart';

@freezed
class HairStyleDto with _$HairStyleDto {
  factory HairStyleDto({
    required int hairStyleId,
    required String styleName,
    required int imageCount,
    required String thumbnailUrl,
  }) = _HairStyleDto;

  factory HairStyleDto.fromJson(Map<String, dynamic> json) => _$HairStyleDtoFromJson(json);
}
