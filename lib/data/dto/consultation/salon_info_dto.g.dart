// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salon_info_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SalonInfoDtoImpl _$$SalonInfoDtoImplFromJson(Map<String, dynamic> json) =>
    _$SalonInfoDtoImpl(
      description: json['description'] as String,
      salonName: json['salonName'] as String,
      designerName: json['designerName'] as String,
      backgroundImageUrl: json['backgroundImageUrl'] as String,
    );

Map<String, dynamic> _$$SalonInfoDtoImplToJson(_$SalonInfoDtoImpl instance) =>
    <String, dynamic>{
      'description': instance.description,
      'salonName': instance.salonName,
      'designerName': instance.designerName,
      'backgroundImageUrl': instance.backgroundImageUrl,
    };
