// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hair_editor_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HairEditorRequestModelImpl _$$HairEditorRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$HairEditorRequestModelImpl(
      imgName: json['imgName'] as String,
      userName: json['userName'] as String,
      token: json['token'] as String,
      gender: json['gender'] as String,
    );

Map<String, dynamic> _$$HairEditorRequestModelImplToJson(
        _$HairEditorRequestModelImpl instance) =>
    <String, dynamic>{
      'imgName': instance.imgName,
      'userName': instance.userName,
      'token': instance.token,
      'gender': instance.gender,
    };
