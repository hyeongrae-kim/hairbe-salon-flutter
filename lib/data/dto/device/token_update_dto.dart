import 'package:json_annotation/json_annotation.dart';

part 'token_update_dto.g.dart';

@JsonSerializable()
class TokenUpdateDto {
  final int deviceId;
  final String fcmToken;

  TokenUpdateDto({
    required this.deviceId,
    required this.fcmToken,
  });

  factory TokenUpdateDto.fromJson(Map<String, dynamic> json)
  => _$TokenUpdateDtoFromJson(json);

  Map<String, dynamic> toJson() => _$TokenUpdateDtoToJson(this);
}
