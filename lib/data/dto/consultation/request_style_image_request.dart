import 'package:json_annotation/json_annotation.dart';

part 'request_style_image_request.g.dart';

@JsonSerializable()
class RequestStyleImageRequest {
  final int customerId;
  final int hairStyleId;

  RequestStyleImageRequest({
    required this.customerId,
    required this.hairStyleId,
  });

  factory RequestStyleImageRequest.fromJson(Map<String, dynamic> json)
  => _$RequestStyleImageRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RequestStyleImageRequestToJson(this);
}
