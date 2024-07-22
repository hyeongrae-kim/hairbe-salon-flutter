// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recommendation_data_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecommendationDataDtoImpl _$$RecommendationDataDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$RecommendationDataDtoImpl(
      hairStyleId: json['hairStyleId'] as int,
      styleName: json['styleName'] as String,
      category: json['category'] as String,
      imageDataList: (json['imageDataList'] as List<dynamic>)
          .map((e) => AiImageUrlDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RecommendationDataDtoImplToJson(
        _$RecommendationDataDtoImpl instance) =>
    <String, dynamic>{
      'hairStyleId': instance.hairStyleId,
      'styleName': instance.styleName,
      'category': instance.category,
      'imageDataList': instance.imageDataList,
    };
