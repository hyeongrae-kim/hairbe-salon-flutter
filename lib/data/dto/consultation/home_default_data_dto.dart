import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/consultation/hair_styles_dto.dart';
import 'package:hbsalon/data/dto/consultation/salon_info_dto.dart';

part 'home_default_data_dto.g.dart';
part 'home_default_data_dto.freezed.dart';

@freezed
class HomeDefaultDataDto with _$HomeDefaultDataDto {
  factory HomeDefaultDataDto({
    required SalonInfoDto salonInfo,
    required List<HairStylesDto> styles,
  }) = _HomeDefaultDataDto;

  factory HomeDefaultDataDto.fromJson(Map<String, dynamic> json) => _$HomeDefaultDataDtoFromJson(json);
}
