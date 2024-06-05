import 'package:freezed_annotation/freezed_annotation.dart';

part 'editor_single_image_request_dto.g.dart';
part 'editor_single_image_request_dto.freezed.dart';

@freezed
class EditorSingleImageRequestDto with _$EditorSingleImageRequestDto {
  factory EditorSingleImageRequestDto({
    required String imgName,
    required String userName,
    required String token,
    required String thumbnailName,
  }) = _EditorSingleImageRequestDto;

  factory EditorSingleImageRequestDto.fromJson(Map<String, dynamic> json) => _$EditorSingleImageRequestDtoFromJson(json);
}