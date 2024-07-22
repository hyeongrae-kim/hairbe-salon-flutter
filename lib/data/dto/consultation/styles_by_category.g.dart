// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'styles_by_category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StylesByCategoryImpl _$$StylesByCategoryImplFromJson(
        Map<String, dynamic> json) =>
    _$StylesByCategoryImpl(
      categoryList: (json['categoryList'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      styleList: (json['styleList'] as List<dynamic>)
          .map((e) => HairStyleDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$StylesByCategoryImplToJson(
        _$StylesByCategoryImpl instance) =>
    <String, dynamic>{
      'categoryList': instance.categoryList,
      'styleList': instance.styleList,
    };
