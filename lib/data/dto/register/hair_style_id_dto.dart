import 'package:json_annotation/json_annotation.dart';

part 'hair_style_id_dto.g.dart';

@JsonSerializable()
class HairStyleIdDto {
  final int hairStyleId;

  HairStyleIdDto({
    required this.hairStyleId,
  });

  factory HairStyleIdDto.fromJson(Map<String, dynamic> json)
  => _$HairStyleIdDtoFromJson(json);

  Map<String, dynamic> toJson() => _$HairStyleIdDtoToJson(this);
}