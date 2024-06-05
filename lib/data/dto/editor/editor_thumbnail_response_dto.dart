import 'package:freezed_annotation/freezed_annotation.dart';

part 'editor_thumbnail_response_dto.g.dart';
part 'editor_thumbnail_response_dto.freezed.dart';

@freezed
class EditorThumbnailResponseDto with _$EditorThumbnailResponseDto {
  factory EditorThumbnailResponseDto({
    required String thumbnailPath,
    required String thumbnailName,
    required String thumbnailDisplayName,
    required String? hairStyleBangsDisplayName,
    required String? hairStyleLengthDisplayName,
    required String? hairStyleColorDisplayName,
    required String? hairStyleCategoryDisplayName,
    required bool active,
    required List<String>? hairStyleSubCategoryDisplayName,

  }) = _EditorThumbnailResponseDto;

  factory EditorThumbnailResponseDto.fromJson(Map<String, dynamic> json) => _$EditorThumbnailResponseDtoFromJson(json);
}