import 'package:json_annotation/json_annotation.dart';

part 'fcm_update_request.g.dart';

@JsonSerializable()
class FcmUpdateRequest {
  final int deviceId;
  final String fcmToken;

  FcmUpdateRequest({
    required this.deviceId,
    required this.fcmToken,
  });

  factory FcmUpdateRequest.fromJson(Map<String, dynamic> json)
  => _$FcmUpdateRequestFromJson(json);

  Map<String, dynamic> toJson() => _$FcmUpdateRequestToJson(this);
}
