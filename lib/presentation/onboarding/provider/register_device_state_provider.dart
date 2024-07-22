
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/designer/designer_remote_datasource.dart';
import 'package:hbsalon/data/dto/designer/designer_info_dto.dart';
import 'package:hbsalon/data/repository/device_info_repository_impl.dart';

final registerDeviceStateProvider = AsyncNotifierProvider<RegisterDeviceStateNotifier, List<DesignerInfoDto>>(RegisterDeviceStateNotifier.new);

class RegisterDeviceStateNotifier extends AsyncNotifier<List<DesignerInfoDto>> {
  @override
  FutureOr<List<DesignerInfoDto>> build() async {
    return await fetchData();
  }

  Future<List<DesignerInfoDto>> fetchData() async {
    final designerDataSource = ref.read(designerRemoteDataSourceProvider);
    final result = await designerDataSource.getDesignerList();
    return result.designerInfos;
  }

  Future<void> register(int designerId) async {
    final deviceInfoRepository = ref.read(deviceInfoRepositoryProvider);
    await deviceInfoRepository.registerDevice(designerId);
  }

}