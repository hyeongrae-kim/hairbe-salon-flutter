// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_customer_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterCustomerRequest _$RegisterCustomerRequestFromJson(
        Map<String, dynamic> json) =>
    RegisterCustomerRequest(
      deviceId: json['deviceId'] as int,
      customerFaceImageUrl: json['customerFaceImageUrl'] as String,
      gender: json['gender'] as String,
      preferredStyleList: (json['preferredStyleList'] as List<dynamic>)
          .map((e) => HairStyleIdDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RegisterCustomerRequestToJson(
        RegisterCustomerRequest instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'customerFaceImageUrl': instance.customerFaceImageUrl,
      'gender': instance.gender,
      'preferredStyleList': instance.preferredStyleList,
    };
