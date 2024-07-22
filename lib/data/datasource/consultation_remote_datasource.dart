import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/buildconfig/build_config.dart';
import 'package:hbsalon/core/dio/dio.dart';
import 'package:hbsalon/data/dto/consultation/home_view_response_dto.dart';
import 'package:hbsalon/data/dto/consultation/request_style_image_request.dart';
import 'package:hbsalon/data/dto/consultation/style_view_response_dto.dart';
import 'package:hbsalon/data/dto/consultation/recommendation_data_list_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'consultation_remote_datasource.g.dart';

final consultationRemoteDataSourceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return ConsultationRemoteDataSource(dio, baseUrl: '${BuildConfig.apiUrl}/api/consultation');
});

@RestApi()
abstract class ConsultationRemoteDataSource {
  factory ConsultationRemoteDataSource(Dio dio, {String baseUrl}) = _ConsultationRemoteDataSource;

  @GET('/ai-recommendation/{customerId}')
  Future<RecommendationDataListDto> getAiRecommendationData(
    @Path() int customerId,
  );

  @GET('/home/{customerId}')
  Future<HomeViewResponseDto> getHomeViewData(
    @Path() int customerId,
  );

  @GET('/style/page')
  Future<StyleViewResponseDto> getStyleViewData(
    @Query('customerId') int customerId,
    @Query('hairStyleId') int hairStyleId,
  );

  @POST('/style/inference')
  Future<void> requestAdditionalImages({
    @Body() required RequestStyleImageRequest requestStyleImageRequest,
  });
}
