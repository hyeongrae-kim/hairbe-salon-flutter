import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState with _$HomeState {
  factory HomeState({
    required String backgroundImageUrl,
    required String designerButtonImageUrl,
    required String koTitle,
    required String enTitle,
    required String subTitle,
  }) = _HomeState;
}
