import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/device_info_repository_impl.dart';
import 'package:hbsalon/domain/repository/device_info_repository.dart';

final initializeDeviceProvider = FutureProvider<void>((ref) async {
  final DeviceInfoRepository deviceInfoRepository = ref.read(deviceInfoRepositoryProvider);

  /// Device id, Fcm Token 확인
  int? id = deviceInfoRepository.getDeviceId();
  if(id==null){
    return;
    await deviceInfoRepository.registerDevice();
  } else {
    await deviceInfoRepository.updateFcmToken();
  }
});