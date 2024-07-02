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
      styles: (json['styles'] as List<dynamic>)
          .map((e) => HairStylesDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$HomeDefaultDataDtoImplToJson(
        _$HomeDefaultDataDtoImpl instance) =>
    <String, dynamic>{
      'salonInfo': instance.salonInfo,
      'styles': instance.styles,
    };
