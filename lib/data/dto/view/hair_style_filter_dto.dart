import 'package:freezed_annotation/freezed_annotation.dart';

part 'hair_style_filter_dto.g.dart';
part 'hair_style_filter_dto.freezed.dart';

@freezed
class HairStyleFilterDto with _$HairStyleFilterDto {
  factory HairStyleFilterDto({
    required String? cut,
    required String? perm,
    required String? styling,
    required String? length,
    required String? bangs,
    required String? color,
  }) = _HairStyleFilterDto;

  factory HairStyleFilterDto.fromJson(Map<String, dynamic> json) => _$HairStyleFilterDtoFromJson(json);
}
