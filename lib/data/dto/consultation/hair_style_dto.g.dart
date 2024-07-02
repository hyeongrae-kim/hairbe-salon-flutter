// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hair_style_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HairStyleDtoImpl _$$HairStyleDtoImplFromJson(Map<String, dynamic> json) =>
    _$HairStyleDtoImpl(
      hairStyleId: json['hairStyleId'] as int,
      styleName: json['styleName'] as String,
      imageCount: json['imageCount'] as int,
      thumbnailUrl: json['thumbnailUrl'] as String,
    );

Map<String, dynamic> _$$HairStyleDtoImplToJson(_$HairStyleDtoImpl instance) =>
    <String, dynamic>{
      'hairStyleId': instance.hairStyleId,
      'styleName': instance.styleName,
      'imageCount': instance.imageCount,
      'thumbnailUrl': instance.thumbnailUrl,
    };
