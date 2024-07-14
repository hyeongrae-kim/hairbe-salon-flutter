import 'package:json_annotation/json_annotation.dart';

part 'preferred_style_response.g.dart';

@JsonSerializable()
class PreferredStyleResponse {
  final String message;

  PreferredStyleResponse({
    required this.message,
  });

  factory PreferredStyleResponse.fromJson(Map<String, dynamic> json) => _$PreferredStyleResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PreferredStyleResponseToJson(this);
}
