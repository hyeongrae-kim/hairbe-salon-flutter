import 'package:freezed_annotation/freezed_annotation.dart';

part 'editor_upload_url_response_dto.g.dart';
part 'editor_upload_url_response_dto.freezed.dart';

@freezed
class EditorUploadUrlResponseDto with _$EditorUploadUrlResponseDto {
  factory EditorUploadUrlResponseDto({
    required String objectKey,
    required String presignedUrl,
  }) = _EditorUploadUrlResponseDto;

  factory EditorUploadUrlResponseDto.fromJson(Map<String, dynamic> json) => _$EditorUploadUrlResponseDtoFromJson(json);
}