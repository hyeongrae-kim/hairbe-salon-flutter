import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/core/storages/local_storages_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

final deviceInfoLocalDataSourceProvider = Provider<DeviceInfoLocalDataSource>((ref) {
  final SharedPreferences sharedPreferences = ref.watch(sharedPreferencesProvider).requireValue;
  return DeviceInfoLocalDataSource(sharedPreferences);
});

class DeviceInfoLocalDataSource {
  final SharedPreferences _sharedPreferences;

  DeviceInfoLocalDataSource(this._sharedPreferences);

  int? getDeviceId(){
    return _sharedPreferences.getInt('device_id');
  }

  String? getFcmToken(){
    return _sharedPreferences.getString('fcm_token');
  }

  Future<void> setDeviceId(int deviceId) async {
    await _sharedPreferences.setInt('device_id', deviceId);
    await _sharedPreferences.reload();
  }

  Future<void> setFcmToken(String fcmToken) async {
    await _sharedPreferences.setString('fcm_token', fcmToken);
    await _sharedPreferences.reload();
  }
}