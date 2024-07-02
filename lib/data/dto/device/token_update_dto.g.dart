// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_update_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TokenUpdateDto _$TokenUpdateDtoFromJson(Map<String, dynamic> json) =>
    TokenUpdateDto(
      deviceId: json['deviceId'] as int,
      fcmToken: json['fcmToken'] as String,
    );

Map<String, dynamic> _$TokenUpdateDtoToJson(TokenUpdateDto instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'fcmToken': instance.fcmToken,
    };
