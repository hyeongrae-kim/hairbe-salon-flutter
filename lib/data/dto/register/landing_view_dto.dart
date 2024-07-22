import 'package:freezed_annotation/freezed_annotation.dart';

part 'landing_view_dto.g.dart';
part 'landing_view_dto.freezed.dart';

@freezed
class LandingViewDto with _$LandingViewDto {
  factory LandingViewDto({
    required String backgroundImageUrl,
    required String salonLogoImageUrl,
    required String description,
    required String salonName,
  }) = _LandingViewDto;

  factory LandingViewDto.fromJson(Map<String, dynamic> json) => _$LandingViewDtoFromJson(json);
}
