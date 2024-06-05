// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'magazine_home_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MagazineHomeResponseDtoImpl _$$MagazineHomeResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$MagazineHomeResponseDtoImpl(
      styleImageRows: (json['styleImageRows'] as List<dynamic>)
          .map((e) => StyleImageRowDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MagazineHomeResponseDtoImplToJson(
        _$MagazineHomeResponseDtoImpl instance) =>
    <String, dynamic>{
      'styleImageRows': instance.styleImageRows,
    };
