import 'package:hbsalon/data/dto/salon/magazine_home_response_dto.dart';
import 'package:hbsalon/data/dto/salon/salon_home_info_response_dto.dart';

abstract interface class SalonRepository {
  Future<SalonHomeInfoResponseDto> getSalonHomeInfo(int salonId);
  Future<MagazineHomeResponseDto> getMagazineHomeInfo(int salonId);
}