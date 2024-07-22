import 'package:freezed_annotation/freezed_annotation.dart';

part 'landing_state.freezed.dart';

@freezed
class LandingState with _$LandingState {
  factory LandingState({
    required String backgroundImageUrl,
    required String logoImageUrl,
    required String description,
    required String name,
  }) = _LandingState;
}
