import 'package:json_annotation/json_annotation.dart';

part 'editor_multiple_image_request_dto.g.dart';

@JsonSerializable()
class EditorMultipleImageRequestDto {
  final String imgName;
  final String userName;
  final String token;
  final List<String> thumbnailNameList;
  final bool freeGeneration;
  final int imageWidth;
  final int imageHeight;

  EditorMultipleImageRequestDto({
    required this.imgName,
    required this.userName,
    required this.token,
    required this.thumbnailNameList,
    required this.freeGeneration,
    required this.imageWidth,
    required this.imageHeight,
  });

  factory EditorMultipleImageRequestDto.fromJson(Map<String, dynamic> json)
  => _$EditorMultipleImageRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$EditorMultipleImageRequestDtoToJson(this);
}