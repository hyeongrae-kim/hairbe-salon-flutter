
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/salon/view_remote_datasource.dart';
import 'package:hbsalon/data/dto/view/hair_style_filter_dto.dart';
import 'package:hbsalon/data/dto/view/salon_home_info_response_dto.dart';
import 'package:hbsalon/data/dto/view/style_image_list_dto.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';

final viewRepositoryProvider = Provider<ViewRepository>((ref) {
  ViewRemoteDatasource viewRemoteDatasource = ref.watch(viewRemoteDatasourceProvider);
  return ViewRepositoryImpl._(viewRemoteDatasource);
});

class ViewRepositoryImpl implements ViewRepository {
  final ViewRemoteDatasource viewRemoteDatasource;

  ViewRepositoryImpl._(this.viewRemoteDatasource);

  @override
  Future<StyleImageListDto> getMagazineCategoryView(int salonId, String gender, String categoryName) async {
    return await viewRemoteDatasource.getMagazineCategoryView(salonId, gender, categoryName);
  }

  @override
  Future<StyleImageListDto> getMagazineHotView(int salonId, String gender) async  {
    return await viewRemoteDatasource.getMagazineHotView(salonId, gender);
  }

  @override
  Future<HairStyleFilterDto> getMagazineStyleView(int salonId, String gender) async {
    return await viewRemoteDatasource.getMagazineStyleView(salonId, gender);
  }

  @override
  Future<SalonHomeInfoResponseDto> getSalonHomeInfo(int salonId, String gender) async {
    return await viewRemoteDatasource.getSalonHomeInfo(salonId, gender);
  }
}