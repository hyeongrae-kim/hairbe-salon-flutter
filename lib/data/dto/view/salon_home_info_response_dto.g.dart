// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salon_home_info_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SalonHomeInfoResponseDtoImpl _$$SalonHomeInfoResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$SalonHomeInfoResponseDtoImpl(
      backgroudImageUrl: json['backgroudImageUrl'] as String,
      designerPageThumbnailUrl: json['designerPageThumbnailUrl'] as String,
      englishName: json['englishName'] as String?,
      koreanName: json['koreanName'] as String,
      description: json['description'] as String,
      designerDescription: json['designerDescription'] as String,
    );

Map<String, dynamic> _$$SalonHomeInfoResponseDtoImplToJson(
        _$SalonHomeInfoResponseDtoImpl instance) =>
    <String, dynamic>{
      'backgroudImageUrl': instance.backgroudImageUrl,
      'designerPageThumbnailUrl': instance.designerPageThumbnailUrl,
      'englishName': instance.englishName,
      'koreanName': instance.koreanName,
      'description': instance.description,
      'designerDescription': instance.designerDescription,
    };
