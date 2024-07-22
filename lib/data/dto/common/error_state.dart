import 'package:json_annotation/json_annotation.dart';

part 'error_state.g.dart';

@JsonSerializable()
class ErrorState {
  String? code;
  String? message;

  ErrorState({
    this.code,
    this.message,
  });

  factory ErrorState.fromJson(Map<String, dynamic> json) => _$ErrorStateFromJson(json);
}