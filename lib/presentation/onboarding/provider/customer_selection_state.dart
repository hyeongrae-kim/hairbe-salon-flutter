import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';

part 'customer_selection_state.freezed.dart';

@freezed
class CustomerSelectionState with _$CustomerSelectionState {
  factory CustomerSelectionState({
    required List<HairStyle> styleImages,
    required Uint8List? userPhoto,
  }) = _CustomerSelectionState;
}