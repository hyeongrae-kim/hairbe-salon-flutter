import 'package:hbsalon/data/dto/view/hair_style_filter_dto.dart';
import 'package:hbsalon/data/dto/view/salon_home_info_response_dto.dart';
import 'package:hbsalon/data/dto/view/style_image_list_dto.dart';

abstract interface class ViewRepository {
  Future<StyleImageListDto> getMagazineCategoryView(int salonId, String gender, String categoryName);
  Future<StyleImageListDto> getMagazineHotView(int salonId, String gender);
  Future<HairStyleFilterDto> getMagazineStyleView(int salonId, String gender);
  Future<SalonHomeInfoResponseDto> getSalonHomeInfo(int salonId, String gender);
}