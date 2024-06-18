import 'dart:math';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/domain/model/style_photo_model.dart';

part 'style_select_state.freezed.dart';

@freezed
class StyleSelectState with _$StyleSelectState {
  factory StyleSelectState({
    required List<List<StylePhotoModel>> photoList,
    required List<Point> selectedList,
  }) = _StyleSelectState;
}
