// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'style_image_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StyleImageDtoImpl _$$StyleImageDtoImplFromJson(Map<String, dynamic> json) =>
    _$StyleImageDtoImpl(
      hairStyleFilterDto: HairStyleFilterDto.fromJson(
          json['hairStyleFilterDto'] as Map<String, dynamic>),
      description: json['description'] as String?,
      hairStyleImageDtoList: (json['hairStyleImageDtoList'] as List<dynamic>)
          .map((e) => HairStyleImageDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$StyleImageDtoImplToJson(_$StyleImageDtoImpl instance) =>
    <String, dynamic>{
      'hairStyleFilterDto': instance.hairStyleFilterDto,
      'description': instance.description,
      'hairStyleImageDtoList': instance.hairStyleImageDtoList,
    };
