
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/designer/designer_remote_datasource.dart';
import 'package:hbsalon/data/dto/designer/designer_info_dto.dart';
import 'package:hbsalon/data/repository/device_info_repository_impl.dart';

final masterProvider = AsyncNotifierProvider<MasterStateNotifier, List<DesignerInfoDto>>(MasterStateNotifier.new);

class MasterStateNotifier extends AsyncNotifier<List<DesignerInfoDto>> {
  @override
  FutureOr<List<DesignerInfoDto>> build() async {
    return await fetchData();
  }

  Future<List<DesignerInfoDto>> fetchData() async {
    final designerDataSource = ref.read(designerRemoteDataSourceProvider);
    final result = await designerDataSource.getDesignerList();
    return result.designerInfos;
  }

  Future<void> changeDesigner(int designerId) async {
    final deviceRepository = ref.read(deviceInfoRepositoryProvider);
    await deviceRepository.changeDesigner(designerId);
  }
}