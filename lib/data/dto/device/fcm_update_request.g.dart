// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fcm_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FcmUpdateRequest _$FcmUpdateRequestFromJson(Map<String, dynamic> json) =>
    FcmUpdateRequest(
      deviceId: json['deviceId'] as int,
      fcmToken: json['fcmToken'] as String,
    );

Map<String, dynamic> _$FcmUpdateRequestToJson(FcmUpdateRequest instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'fcmToken': instance.fcmToken,
    };
