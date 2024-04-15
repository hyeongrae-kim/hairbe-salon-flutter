// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hair_editor_style_thumbnail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HairEditorStyleThumbnailModelImpl
    _$$HairEditorStyleThumbnailModelImplFromJson(Map<String, dynamic> json) =>
        _$HairEditorStyleThumbnailModelImpl(
          thumbnailPath: json['thumbnailPath'] as String,
          imgName: json['imgName'] as String,
          type: $enumDecode(_$HairGenerationTypeEnumMap, json['type']),
        );

Map<String, dynamic> _$$HairEditorStyleThumbnailModelImplToJson(
        _$HairEditorStyleThumbnailModelImpl instance) =>
    <String, dynamic>{
      'thumbnailPath': instance.thumbnailPath,
      'imgName': instance.imgName,
      'type': _$HairGenerationTypeEnumMap[instance.type]!,
    };

const _$HairGenerationTypeEnumMap = {
  HairGenerationType.bangs: 'bangs',
  HairGenerationType.perm: 'perm',
  HairGenerationType.dyeing: 'dyeing',
  HairGenerationType.layered: 'layered',
  HairGenerationType.length: 'length',
};
