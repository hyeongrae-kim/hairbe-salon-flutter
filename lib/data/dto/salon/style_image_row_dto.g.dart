// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'style_image_row_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StyleImageRowDtoImpl _$$StyleImageRowDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$StyleImageRowDtoImpl(
      hairStyleCriteria: (json['hairStyleCriteria'] as List<dynamic>)
          .map((e) => HairStyleCriteriaDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      description: json['description'] as String?,
      imageDataList: (json['imageDataList'] as List<dynamic>)
          .map((e) => ImageDataDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$StyleImageRowDtoImplToJson(
        _$StyleImageRowDtoImpl instance) =>
    <String, dynamic>{
      'hairStyleCriteria': instance.hairStyleCriteria,
      'description': instance.description,
      'imageDataList': instance.imageDataList,
    };
