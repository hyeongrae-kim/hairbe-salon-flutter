import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_customer_response.g.dart';
part 'register_customer_response.freezed.dart';

@freezed
class RegisterCustomerResponse with _$RegisterCustomerResponse {
  factory RegisterCustomerResponse({
    required int customerId,
    required String message,
    required int eta,
  }) = _RegisterCustomerResponse;

  factory RegisterCustomerResponse.fromJson(Map<String, dynamic> json) => _$RegisterCustomerResponseFromJson(json);
}