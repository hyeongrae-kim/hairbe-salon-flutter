import 'package:freezed_annotation/freezed_annotation.dart';

part 'salon_info_dto.g.dart';
part 'salon_info_dto.freezed.dart';

@freezed
class SalonInfoDto with _$SalonInfoDto {
  factory SalonInfoDto({
    required int id,
    required String name,
}) = _SalonInfoDto;

  factory SalonInfoDto.fromJson(Map<String, dynamic> json) => _$SalonInfoDtoFromJson(json);
}