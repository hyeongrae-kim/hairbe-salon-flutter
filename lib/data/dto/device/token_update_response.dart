import 'package:freezed_annotation/freezed_annotation.dart';

part 'token_update_response.g.dart';
part 'token_update_response.freezed.dart';

@freezed
class TokenUpdateResponse with _$TokenUpdateResponse {
  factory TokenUpdateResponse({
    required int deviceId,
    required String message,
  }) = _TokenUpdateResponse;

  factory TokenUpdateResponse.fromJson(Map<String, dynamic> json) => _$TokenUpdateResponseFromJson(json);
}
