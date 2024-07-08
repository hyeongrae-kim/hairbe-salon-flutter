// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recommendation_data_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RecommendationDataListDtoImpl _$$RecommendationDataListDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$RecommendationDataListDtoImpl(
      recommendationDataList: (json['recommendationDataList'] as List<dynamic>)
          .map((e) => RecommendationDataDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$RecommendationDataListDtoImplToJson(
        _$RecommendationDataListDtoImpl instance) =>
    <String, dynamic>{
      'recommendationDataList': instance.recommendationDataList,
    };
