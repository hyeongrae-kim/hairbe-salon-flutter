// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hair_style_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HairStyleDtoImpl _$$HairStyleDtoImplFromJson(Map<String, dynamic> json) =>
    _$HairStyleDtoImpl(
      hairStyleId: json['hairStyleId'] as int,
      category: json['category'] as String,
      categoryOrder: json['categoryOrder'] as int,
      styleName: json['styleName'] as String,
      imageCount: json['imageCount'] as int,
      imageList: (json['imageList'] as List<dynamic>)
          .map((e) => ImageUrlDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$HairStyleDtoImplToJson(_$HairStyleDtoImpl instance) =>
    <String, dynamic>{
      'hairStyleId': instance.hairStyleId,
      'category': instance.category,
      'categoryOrder': instance.categoryOrder,
      'styleName': instance.styleName,
      'imageCount': instance.imageCount,
      'imageList': instance.imageList,
    };
