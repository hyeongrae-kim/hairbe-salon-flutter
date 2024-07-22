import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/designer/designer_info_dto.dart';

part 'designer_info_list_dto.g.dart';
part 'designer_info_list_dto.freezed.dart';

@freezed
class DesignerInfoListDto with _$DesignerInfoListDto {
  factory DesignerInfoListDto({
    required List<DesignerInfoDto> designerInfos,
}) = _DesignerInfoListDto;

  factory DesignerInfoListDto.fromJson(Map<String, dynamic> json) => _$DesignerInfoListDtoFromJson(json);
}