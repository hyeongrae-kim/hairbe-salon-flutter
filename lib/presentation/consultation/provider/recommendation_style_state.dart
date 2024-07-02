import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/domain/entity/hair_style.dart';

part 'recommendation_style_state.freezed.dart';

@freezed
class RecommendationStyleState with _$RecommendationStyleState {
  factory RecommendationStyleState({
    required List<HairStyle> recommendationStyles,
  }) = _RecommendationStyleState;
}
