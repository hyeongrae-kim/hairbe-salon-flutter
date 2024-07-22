// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'designer_info_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DesignerInfoListDtoImpl _$$DesignerInfoListDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$DesignerInfoListDtoImpl(
      designerInfos: (json['designerInfos'] as List<dynamic>)
          .map((e) => DesignerInfoDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DesignerInfoListDtoImplToJson(
        _$DesignerInfoListDtoImpl instance) =>
    <String, dynamic>{
      'designerInfos': instance.designerInfos,
    };
