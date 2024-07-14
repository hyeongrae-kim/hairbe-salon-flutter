import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/device_info_repository_impl.dart';
import 'package:hbsalon/domain/repository/device_info_repository.dart';
import 'package:hbsalon/initialize/device_state.dart';

final initializeDeviceProvider = FutureProvider<DeviceState>((ref) async {
  final DeviceInfoRepository deviceInfoRepository = ref.read(deviceInfoRepositoryProvider);

  /// Device id, Fcm Token 확인
  int? id = deviceInfoRepository.getDeviceId();
  if(id!=null){
    await deviceInfoRepository.updateFcmToken();
    return DeviceState.exist(id);
  } else{
    return DeviceState.init();
  }
});