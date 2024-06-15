// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'style_image_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StyleImageListDtoImpl _$$StyleImageListDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$StyleImageListDtoImpl(
      styleImageLists: (json['styleImageLists'] as List<dynamic>)
          .map((e) => StyleImageDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$StyleImageListDtoImplToJson(
        _$StyleImageListDtoImpl instance) =>
    <String, dynamic>{
      'styleImageLists': instance.styleImageLists,
    };
