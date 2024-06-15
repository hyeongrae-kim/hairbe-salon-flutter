import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/datasource/salon/salon_remote_datasource.dart';
import 'package:hbsalon/data/dto/salon/salon_info_dto.dart';
import 'package:hbsalon/domain/repository/salon_repository.dart';

final salonRepositoryProvider = Provider<SalonRepository>((ref) {
  SalonRemoteDatasource salonRemoteDatasource = ref.watch(salonRemoteDatasourceProvider);

  return SalonRepositoryImpl._(salonRemoteDatasource);
});

class SalonRepositoryImpl implements SalonRepository {
  final SalonRemoteDatasource salonRemoteDatasource;

  SalonRepositoryImpl._(this.salonRemoteDatasource);

  @override
  Future<List<SalonInfoDto>> getActiveSalonList() async {
    return await salonRemoteDatasource.getActiveSalonList();
  }

}