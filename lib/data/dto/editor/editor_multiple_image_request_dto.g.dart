// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'editor_multiple_image_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditorMultipleImageRequestDto _$EditorMultipleImageRequestDtoFromJson(
        Map<String, dynamic> json) =>
    EditorMultipleImageRequestDto(
      imgName: json['imgName'] as String,
      userName: json['userName'] as String,
      token: json['token'] as String,
      thumbnailNameList: (json['thumbnailNameList'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      freeGeneration: json['freeGeneration'] as bool,
      imageWidth: json['imageWidth'] as int,
      imageHeight: json['imageHeight'] as int,
    );

Map<String, dynamic> _$EditorMultipleImageRequestDtoToJson(
        EditorMultipleImageRequestDto instance) =>
    <String, dynamic>{
      'imgName': instance.imgName,
      'userName': instance.userName,
      'token': instance.token,
      'thumbnailNameList': instance.thumbnailNameList,
      'freeGeneration': instance.freeGeneration,
      'imageWidth': instance.imageWidth,
      'imageHeight': instance.imageHeight,
    };
