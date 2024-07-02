import 'package:freezed_annotation/freezed_annotation.dart';

part 'style_detail_state.freezed.dart';

@freezed
class StyleDetailState with _$StyleDetailState {
  factory StyleDetailState({
    required List<String> salonImages,
    required List<String> designerImages,
    required List<String> customerImages,
  }) = _StyleDetailState;
}
