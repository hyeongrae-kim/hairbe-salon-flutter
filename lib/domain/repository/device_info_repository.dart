abstract interface class DeviceInfoRepository {
  int? getDeviceId();
  Future<int> registerDevice(int designerId);
  Future<void> updateFcmToken();
  Future<void> changeDesigner(int designerId);
}