import 'package:hbsalon/domain/entity/hair_style.dart';

class HairStyleCategory {
  final String category;
  final List<HairStyle> styleList;

  HairStyleCategory({
    required this.category,
    required this.styleList,
  });
}
