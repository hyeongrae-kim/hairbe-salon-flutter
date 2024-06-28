import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/domain/model/select_style_image.dart';

part 'select_style_state.freezed.dart';

@freezed
class SelectStyleState with _$SelectStyleState {
  factory SelectStyleState({
    required List<SelectStyleImage> styleImages,
    required List<SelectStyleImage> selectedStyleImages,
  }) = _SelectStyleState;
}
