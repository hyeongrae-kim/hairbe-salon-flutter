import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/buildconfig/build_config.dart';
import 'package:hbsalon/core/dio/dio.dart';
import 'package:hbsalon/data/dto/consultation/preferred_style_request.dart';
import 'package:hbsalon/data/dto/consultation/preferred_style_response.dart';
import 'package:hbsalon/data/dto/register/hair_style_pick_response_dto.dart';
import 'package:hbsalon/data/dto/register/landing_view_dto.dart';
import 'package:hbsalon/data/dto/register/photo_upload_url_dto.dart';
import 'package:hbsalon/data/dto/register/register_customer_request.dart';
import 'package:hbsalon/data/dto/register/register_customer_response.dart';
import 'package:retrofit/retrofit.dart';

part 'register_remote_datasource.g.dart';

final registerRemoteDataSourceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return RegisterRemoteDataSource(dio, baseUrl: '${BuildConfig.apiUrl}/api/register');
});

@RestApi()
abstract class RegisterRemoteDataSource {
  factory RegisterRemoteDataSource(Dio dio, {String baseUrl}) = _RegisterRemoteDataSource;

  @GET('/landing/{deviceId}')
  Future<LandingViewDto> getLandingViewData(
    @Path() int deviceId,
  );

  @GET('/style-pick')
  Future<HairStylePickResponseDto> getStylePickViewDto(
    @Query('deviceId') int deviceId,
    @Query('gender') String gender,
  );

  @GET('/face-upload-url/{deviceId}')
  Future<PhotoUploadUrlDto> getPhotoUploadUrl(
    @Path() int deviceId,
  );

  @POST('/customer')
  Future<RegisterCustomerResponse> registerCustomer({
    @Body() required RegisterCustomerRequest registerCustomerRequest,
  });

  @POST('/preferred-style')
  Future<PreferredStyleResponse> registerPreferredStyle({
    @Body() required PreferredStyleRequest preferredStyleRequest,
  });
}
