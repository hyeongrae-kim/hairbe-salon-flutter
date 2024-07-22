// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'landing_view_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LandingViewDtoImpl _$$LandingViewDtoImplFromJson(Map<String, dynamic> json) =>
    _$LandingViewDtoImpl(
      backgroundImageUrl: json['backgroundImageUrl'] as String,
      salonLogoImageUrl: json['salonLogoImageUrl'] as String,
      description: json['description'] as String,
      salonName: json['salonName'] as String,
    );

Map<String, dynamic> _$$LandingViewDtoImplToJson(
        _$LandingViewDtoImpl instance) =>
    <String, dynamic>{
      'backgroundImageUrl': instance.backgroundImageUrl,
      'salonLogoImageUrl': instance.salonLogoImageUrl,
      'description': instance.description,
      'salonName': instance.salonName,
    };
