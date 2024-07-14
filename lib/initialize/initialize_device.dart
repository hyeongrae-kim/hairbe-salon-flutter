import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/device_info_repository_impl.dart';
import 'package:hbsalon/domain/repository/device_info_repository.dart';

final initializeDeviceProvider = FutureProvider<void>((ref) async {
  final DeviceInfoRepository deviceInfoRepository = ref.read(deviceInfoRepositoryProvider);

  /// Device id, Fcm Token 확인
  int? id = deviceInfoRepository.getDeviceId();
  print(id);
  if(id==null){
    throw(Exception('id null error'));
  } else{
    await deviceInfoRepository.updateFcmToken();
  }
});