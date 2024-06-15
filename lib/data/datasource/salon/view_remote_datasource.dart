import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/buildconfig/build_config.dart';
import 'package:hbsalon/core/dio/dio.dart';
import 'package:hbsalon/data/dto/view/hair_style_filter_dto.dart';
import 'package:hbsalon/data/dto/view/salon_home_info_response_dto.dart';
import 'package:hbsalon/data/dto/view/style_image_list_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'view_remote_datasource.g.dart';

final viewRemoteDatasourceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return ViewRemoteDatasource(dio, baseUrl: '${BuildConfig.apiUrl}/api/view');
});

@RestApi()
abstract class ViewRemoteDatasource {
  factory ViewRemoteDatasource(Dio dio, {String baseUrl}) = _ViewRemoteDatasource;

  @GET('/{salonId}/{gender}/home')
  Future<SalonHomeInfoResponseDto> getSalonHomeInfo(
    @Path() int salonId,
    @Path() String gender,
  );

  @GET('/{salonId}/{gender}/magazine/category/hot')
  Future<StyleImageListDto> getMagazineHotView(
    @Path() int salonId,
    @Path() String gender,
  );

  @GET('/{salonId}/{gender}/magazine/category/{categoryName}')
  Future<StyleImageListDto> getMagazineCategoryView(
    @Path() int salonId,
    @Path() String gender,
    @Path() String categoryName,
  );

  @POST('/{salonId}/{gender}/magazine/style-page')
  Future<HairStyleFilterDto> getMagazineStyleView(
    @Path() int salonId,
    @Path() String gender,
  );
}
