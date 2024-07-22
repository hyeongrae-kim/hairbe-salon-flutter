// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'style_default_images_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StyleDefaultImagesDtoImpl _$$StyleDefaultImagesDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$StyleDefaultImagesDtoImpl(
      designerImages: (json['designerImages'] as List<dynamic>)
          .map((e) => DesignerImageDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$StyleDefaultImagesDtoImplToJson(
        _$StyleDefaultImagesDtoImpl instance) =>
    <String, dynamic>{
      'designerImages': instance.designerImages,
    };
