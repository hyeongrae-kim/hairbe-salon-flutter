// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hair_style_pick_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HairStylePickResponseDtoImpl _$$HairStylePickResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$HairStylePickResponseDtoImpl(
      styleList: (json['styleList'] as List<dynamic>)
          .map((e) => HairStylePickDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$HairStylePickResponseDtoImplToJson(
        _$HairStylePickResponseDtoImpl instance) =>
    <String, dynamic>{
      'styleList': instance.styleList,
    };
