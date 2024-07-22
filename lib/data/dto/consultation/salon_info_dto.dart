import 'package:freezed_annotation/freezed_annotation.dart';

part 'salon_info_dto.g.dart';
part 'salon_info_dto.freezed.dart';

@freezed
class SalonInfoDto with _$SalonInfoDto {
  factory SalonInfoDto({
    required String description,
    required String salonName,
    required String designerName,
    required String backgroundImageUrl,
  }) = _SalonInfoDto;

  factory SalonInfoDto.fromJson(Map<String, dynamic> json) => _$SalonInfoDtoFromJson(json);
}
