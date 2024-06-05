// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'editor_single_image_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EditorSingleImageRequestDtoImpl _$$EditorSingleImageRequestDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$EditorSingleImageRequestDtoImpl(
      imgName: json['imgName'] as String,
      userName: json['userName'] as String,
      token: json['token'] as String,
      thumbnailName: json['thumbnailName'] as String,
    );

Map<String, dynamic> _$$EditorSingleImageRequestDtoImplToJson(
        _$EditorSingleImageRequestDtoImpl instance) =>
    <String, dynamic>{
      'imgName': instance.imgName,
      'userName': instance.userName,
      'token': instance.token,
      'thumbnailName': instance.thumbnailName,
    };
