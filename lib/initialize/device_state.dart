sealed class DeviceState {
  factory DeviceState.init() = InitDevice;
  factory DeviceState.exist(int deviceId) = ExistDevice;
}

class InitDevice implements DeviceState {
  InitDevice();
}

class ExistDevice implements DeviceState{
  final int deviceId;
  ExistDevice(this.deviceId);
}