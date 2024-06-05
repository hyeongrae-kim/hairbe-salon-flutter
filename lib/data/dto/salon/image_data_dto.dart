import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_data_dto.g.dart';
part 'image_data_dto.freezed.dart';

@freezed
class ImageDataDto with _$ImageDataDto {
  factory ImageDataDto({
    required int id,
    required String url,
  }) = _ImageDataDto;

  factory ImageDataDto.fromJson(Map<String, dynamic> json) => _$ImageDataDtoFromJson(json);
}
