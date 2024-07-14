import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/device/device_info_local_datasource.dart';
import 'package:hbsalon/data/datasource/device/device_info_remote_datasource.dart';
import 'package:hbsalon/data/dto/device/fcm_update_request.dart';
import 'package:hbsalon/domain/repository/device_info_repository.dart';

final deviceInfoRepositoryProvider = Provider((ref) {
  final deviceInfoRemoteDataSource = ref.watch(deviceInfoRemoteDataSourceProvider);
  final deviceInfoLocalDataSource = ref.watch(deviceInfoLocalDataSourceProvider);

  return DeviceInfoRepositoryImpl._(deviceInfoRemoteDataSource, deviceInfoLocalDataSource);
});

class DeviceInfoRepositoryImpl implements DeviceInfoRepository {
  final DeviceInfoRemoteDataSource deviceInfoRemoteDataSource;
  final DeviceInfoLocalDataSource deviceInfoLocalDataSource;

  DeviceInfoRepositoryImpl._(this.deviceInfoRemoteDataSource, this.deviceInfoLocalDataSource);

  @override
  int? getDeviceId() {
    return deviceInfoLocalDataSource.getDeviceId();
  }

  @override
  Future<int> registerDevice(int designerId) async {
    try {
      final resp = await deviceInfoRemoteDataSource.issueDeviceId(designerId: designerId);
      final int deviceId =  resp.deviceId;
      await deviceInfoLocalDataSource.setDeviceId(deviceId);
      await updateFcmToken();

      return deviceId;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> updateFcmToken() async {
    int? id = deviceInfoLocalDataSource.getDeviceId();
    if (id == null) throw Exception('id error');

    String? localToken = deviceInfoLocalDataSource.getFcmToken();
    String? fcmToken = await FirebaseMessaging.instance.getToken();
    if (fcmToken == null) throw Exception('firebase token error');

    await deviceInfoLocalDataSource.setFcmToken(fcmToken);
    final resp = await deviceInfoRemoteDataSource.updateToken(request: FcmUpdateRequest(deviceId: id, fcmToken: fcmToken));
  }

  @override
  Future<void> changeDesigner(int designerId) async {
    int? id = deviceInfoLocalDataSource.getDeviceId();
    if (id == null) throw Exception('id error');

    await deviceInfoRemoteDataSource.changeDesigner(deviceId: id, designerId: designerId);
  }
}
