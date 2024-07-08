import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hbsalon/data/dto/consultation/hair_style_dto.dart';

part 'styles_by_category.g.dart';
part 'styles_by_category.freezed.dart';

@freezed
class StylesByCategory with _$StylesByCategory {
  factory StylesByCategory({
    required List<String> categoryList,
    required List<HairStyleDto> styleList,
  }) = _StylesByCategory;

  factory StylesByCategory.fromJson(Map<String, dynamic> json) => _$StylesByCategoryFromJson(json);
}
