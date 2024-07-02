import 'package:freezed_annotation/freezed_annotation.dart';

part 'photo_upload_url_dto.g.dart';
part 'photo_upload_url_dto.freezed.dart';

@freezed
class PhotoUploadUrlDto with _$PhotoUploadUrlDto {
  factory PhotoUploadUrlDto({
    required String presignedUrl,
  }) = _PhotoUploadUrlDto;

  factory PhotoUploadUrlDto.fromJson(Map<String, dynamic> json) => _$PhotoUploadUrlDtoFromJson(json);
}
