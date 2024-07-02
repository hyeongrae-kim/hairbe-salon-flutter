// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_view_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HomeViewResponseDtoImpl _$$HomeViewResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$HomeViewResponseDtoImpl(
      defaultData: HomeDefaultDataDto.fromJson(
          json['defaultData'] as Map<String, dynamic>),
      customerImages: (json['customerImages'] as List<dynamic>)
          .map((e) => ImageUrlDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$HomeViewResponseDtoImplToJson(
        _$HomeViewResponseDtoImpl instance) =>
    <String, dynamic>{
      'defaultData': instance.defaultData,
      'customerImages': instance.customerImages,
    };
