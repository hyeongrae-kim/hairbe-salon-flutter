// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hair_style_pick_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HairStylePickDtoImpl _$$HairStylePickDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$HairStylePickDtoImpl(
      hairStyleId: json['hairStyleId'] as int,
      category: json['category'] as String,
      styleName: json['styleName'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
    );

Map<String, dynamic> _$$HairStylePickDtoImplToJson(
        _$HairStylePickDtoImpl instance) =>
    <String, dynamic>{
      'hairStyleId': instance.hairStyleId,
      'category': instance.category,
      'styleName': instance.styleName,
      'thumbnailUrl': instance.thumbnailUrl,
    };
