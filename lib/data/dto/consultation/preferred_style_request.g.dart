// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preferred_style_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PreferredStyleRequest _$PreferredStyleRequestFromJson(
        Map<String, dynamic> json) =>
    PreferredStyleRequest(
      customerId: json['customerId'] as int,
      preferredHairStyleIdList:
          (json['preferredHairStyleIdList'] as List<dynamic>)
              .map((e) => e as int)
              .toList(),
    );

Map<String, dynamic> _$PreferredStyleRequestToJson(
        PreferredStyleRequest instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'preferredHairStyleIdList': instance.preferredHairStyleIdList,
    };
