abstract interface class DeviceInfoRepository {
  int? getDeviceId();
  Future<int> registerDevice();
  Future<void> updateFcmToken();
}