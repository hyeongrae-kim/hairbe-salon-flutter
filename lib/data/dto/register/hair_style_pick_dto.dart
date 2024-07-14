import 'package:freezed_annotation/freezed_annotation.dart';

part 'hair_style_pick_dto.g.dart';
part 'hair_style_pick_dto.freezed.dart';

@freezed
class HairStylePickDto with _$HairStylePickDto {
  factory HairStylePickDto({
    required int hairStyleId,
    required String category,
    required String styleName,
    required String thumbnailUrl,
  }) = _HairStylePickDto;

  factory HairStylePickDto.fromJson(Map<String, dynamic> json) => _$HairStylePickDtoFromJson(json);
}
