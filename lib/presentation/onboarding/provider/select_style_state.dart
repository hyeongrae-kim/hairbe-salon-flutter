import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/domain/entity/hair_style_category.dart';

part 'select_style_state.freezed.dart';

@freezed
class SelectStyleState with _$SelectStyleState {
  factory SelectStyleState({
    required List<String> categories,
    required List<HairStyleCategory> styles,
  }) = _SelectStyleState;
}