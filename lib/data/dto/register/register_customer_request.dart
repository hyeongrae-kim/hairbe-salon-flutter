import 'package:hbsalon/data/dto/register/hair_style_id_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'register_customer_request.g.dart';

@JsonSerializable()
class RegisterCustomerRequest {
  final int deviceId;
  final String customerFaceImageUrl;
  final String gender;
  final List<HairStyleIdDto> preferredStyleList;

  RegisterCustomerRequest({
    required this.deviceId,
    required this.customerFaceImageUrl,
    required this.gender,
    required this.preferredStyleList,
  });

  factory RegisterCustomerRequest.fromJson(Map<String, dynamic> json)
  => _$RegisterCustomerRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterCustomerRequestToJson(this);
}
