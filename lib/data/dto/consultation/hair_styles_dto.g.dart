// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hair_styles_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$HairStylesDtoImpl _$$HairStylesDtoImplFromJson(Map<String, dynamic> json) =>
    _$HairStylesDtoImpl(
      category: json['category'] as String,
      styleList: (json['styleList'] as List<dynamic>)
          .map((e) => HairStyleDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$HairStylesDtoImplToJson(_$HairStylesDtoImpl instance) =>
    <String, dynamic>{
      'category': instance.category,
      'styleList': instance.styleList,
    };
