// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_style_image_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestStyleImageRequest _$RequestStyleImageRequestFromJson(
        Map<String, dynamic> json) =>
    RequestStyleImageRequest(
      customerId: json['customerId'] as int,
      hairStyleId: json['hairStyleId'] as int,
    );

Map<String, dynamic> _$RequestStyleImageRequestToJson(
        RequestStyleImageRequest instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'hairStyleId': instance.hairStyleId,
    };
