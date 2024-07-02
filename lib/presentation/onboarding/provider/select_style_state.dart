import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';

part 'select_style_state.freezed.dart';

@freezed
class SelectStyleState with _$SelectStyleState {
  factory SelectStyleState({
    required List<HairStyle> styleImages,
    required List<int> selectedStyleImages,
  }) = _SelectStyleState;
}
