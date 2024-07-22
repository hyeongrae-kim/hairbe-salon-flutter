import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_id_dto.g.dart';
part 'device_id_dto.freezed.dart';

@freezed
class DeviceIdDto with _$DeviceIdDto{
  factory DeviceIdDto({
    required int deviceId,
}) = _DeviceIdDto;

  factory DeviceIdDto.fromJson(Map<String, dynamic> json) => _$DeviceIdDtoFromJson(json);
}