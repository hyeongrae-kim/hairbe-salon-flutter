import 'package:freezed_annotation/freezed_annotation.dart';

part 'designer_info_dto.g.dart';
part 'designer_info_dto.freezed.dart';

@freezed
class DesignerInfoDto with _$DesignerInfoDto {
  factory DesignerInfoDto({
    required int id,
    required String name,
}) = _DesignerInfoDto;

  factory DesignerInfoDto.fromJson(Map<String, dynamic> json) => _$DesignerInfoDtoFromJson(json);
}