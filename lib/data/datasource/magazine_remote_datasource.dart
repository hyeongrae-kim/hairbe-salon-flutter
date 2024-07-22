import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/buildconfig/build_config.dart';
import 'package:hbsalon/core/dio/dio.dart';
import 'package:hbsalon/data/dto/consultation/home_view_response_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'magazine_remote_datasource.g.dart';

final magazineRemoteDataSourceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return MagazineRemoteDataSource(dio, baseUrl: '${BuildConfig.apiUrl}/api/magazine');
});

@RestApi()
abstract class MagazineRemoteDataSource {
  factory MagazineRemoteDataSource(Dio dio, {String baseUrl}) = _MagazineRemoteDataSource;

  @GET('/')
  Future<HomeViewResponseDto> getMagazineHome(
    @Query('deviceId') int deviceId,
    @Query('gender') String gender,
  );
}
