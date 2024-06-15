import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/buildconfig/build_config.dart';
import 'package:hbsalon/core/dio/dio.dart';
import 'package:hbsalon/data/dto/salon/salon_info_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'salon_remote_datasource.g.dart';

final salonRemoteDatasourceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return SalonRemoteDatasource(dio, baseUrl: '${BuildConfig.apiUrl}/api/salons');
});

@RestApi()
abstract class SalonRemoteDatasource {
  factory SalonRemoteDatasource(Dio dio, {String baseUrl}) = _SalonRemoteDatasource;

  @GET('/list-active')
  Future<List<SalonInfoDto>> getActiveSalonList();
}
