// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_default_data_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HomeDefaultDataDtoImpl _$$HomeDefaultDataDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$HomeDefaultDataDtoImpl(
      salonInfo:
          SalonInfoDto.fromJson(json['salonInfo'] as Map<String, dynamic>),
      stylesByCategory: StylesByCategory.fromJson(
          json['stylesByCategory'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$HomeDefaultDataDtoImplToJson(
        _$HomeDefaultDataDtoImpl instance) =>
    <String, dynamic>{
      'salonInfo': instance.salonInfo,
      'stylesByCategory': instance.stylesByCategory,
    };
