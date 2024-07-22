// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'style_view_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StyleViewResponseDtoImpl _$$StyleViewResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$StyleViewResponseDtoImpl(
      defaultImages: StyleDefaultImagesDto.fromJson(
          json['defaultImages'] as Map<String, dynamic>),
      customerImages: (json['customerImages'] as List<dynamic>)
          .map((e) => ImageUrlDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$StyleViewResponseDtoImplToJson(
        _$StyleViewResponseDtoImpl instance) =>
    <String, dynamic>{
      'defaultImages': instance.defaultImages,
      'customerImages': instance.customerImages,
    };
