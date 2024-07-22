import 'package:freezed_annotation/freezed_annotation.dart';

part 'designer_image_dto.g.dart';
part 'designer_image_dto.freezed.dart';

@freezed
class DesignerImageDto with _$DesignerImageDto {
  factory DesignerImageDto({
    required String imageUrl,
    required String description,
}) = _DesignerImageDto;

  factory DesignerImageDto.fromJson(Map<String, dynamic> json) => _$DesignerImageDtoFromJson(json);
}