import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/buildconfig/build_config.dart';
import 'package:hbsalon/core/dio/dio.dart';
import 'package:hbsalon/data/dto/designer/designer_info_dto.dart';
import 'package:hbsalon/data/dto/designer/designer_info_list_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'designer_remote_datasource.g.dart';

final designerRemoteDataSourceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return DesignerRemoteDataSource(dio, baseUrl: '${BuildConfig.apiUrl}/api/designers');
});

@RestApi()
abstract class DesignerRemoteDataSource {
  factory DesignerRemoteDataSource(Dio dio, {String baseUrl}) = _DesignerRemoteDataSource;

  @GET('/list-active')
  Future<DesignerInfoListDto> getDesignerList();
}