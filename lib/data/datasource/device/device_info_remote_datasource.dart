import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/buildconfig/build_config.dart';
import 'package:hbsalon/core/dio/dio.dart';
import 'package:hbsalon/data/dto/device/device_id_dto.dart';
import 'package:hbsalon/data/dto/device/fcm_update_request.dart';
import 'package:hbsalon/data/dto/device/token_update_response.dart';
import 'package:retrofit/retrofit.dart';

part 'device_info_remote_datasource.g.dart';

final deviceInfoRemoteDataSourceProvider = Provider((ref) {
  final dio = ref.watch(dioProvider);
  return DeviceInfoRemoteDataSource(dio, baseUrl: '${BuildConfig.apiUrl}/api/device');
});

@RestApi()
abstract class DeviceInfoRemoteDataSource {
  factory DeviceInfoRemoteDataSource(Dio dio, {String baseUrl}) = _DeviceInfoRemoteDataSource;

  @POST('/issue-id')
  Future<DeviceIdDto> issueDeviceId({
    @Query('designerId') required int designerId,
  });

  @PUT('/fcm-update')
  Future<TokenUpdateResponse> updateToken({
    @Body() required FcmUpdateRequest request,
  });

  @POST('/change-designer')
  Future<void> changeDesigner({
    @Query('deviceId') required int deviceId,
    @Query('designerId') required int designerId,
  });
}
