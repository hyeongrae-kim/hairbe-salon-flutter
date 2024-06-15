import 'package:hbsalon/data/dto/salon/salon_info_dto.dart';

abstract interface class SalonRepository {
  Future<List<SalonInfoDto>> getActiveSalonList();
}