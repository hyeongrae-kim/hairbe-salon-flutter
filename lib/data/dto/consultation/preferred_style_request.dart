import 'package:json_annotation/json_annotation.dart';

part 'preferred_style_request.g.dart';

@JsonSerializable()
class PreferredStyleRequest {
  final int customerId;
  final List<int> preferredHairStyleIdList;

  PreferredStyleRequest({
    required this.customerId,
    required this.preferredHairStyleIdList,
  });

  factory PreferredStyleRequest.fromJson(Map<String, dynamic> json)
  => _$PreferredStyleRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PreferredStyleRequestToJson(this);
}
