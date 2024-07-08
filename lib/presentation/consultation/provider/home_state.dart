import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/domain/entity/hair_style_category.dart';
import 'package:hbsalon/domain/entity/salon.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState with _$HomeState {
  factory HomeState({
    required Salon salon,
    required List<String> categories,
    required List<HairStyleCategory> styles,
    required List<String> customerImages,
  }) = _HomeState;
}
