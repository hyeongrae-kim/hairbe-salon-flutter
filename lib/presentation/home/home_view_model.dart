import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/dto/salon/salon_home_info_response_dto.dart';
import 'package:hbsalon/data/repository/salon_repository_impl.dart';
import 'package:hbsalon/domain/repository/salon_repository.dart';
import 'package:hbsalon/presentation/home/gender.dart';
import 'package:hbsalon/presentation/home/home_state.dart';

final genderStateProvider = StateProvider<Gender>((ref) => Gender.woman);

final homeStateProvider = AsyncNotifierProvider<HomeStateNotifier, HomeState>(HomeStateNotifier.new);

class HomeStateNotifier extends AsyncNotifier<HomeState> {
  @override
  FutureOr<HomeState> build() async {
    final SalonRepository salonRepository = ref.read(salonRepositoryProvider);
    SalonHomeInfoResponseDto salonHomeInfoResponseDto = await salonRepository.getSalonHomeInfo(1);

    return HomeState(
      backgroundImageUrl: salonHomeInfoResponseDto.backgroudImageUrl,
      designerButtonImageUrl: salonHomeInfoResponseDto.designerPageThumbnailUrl,
      koTitle: salonHomeInfoResponseDto.koreanName,
      enTitle: 'Proof\nHairRoom',
      // enTitle: 'MUI',
      subTitle: salonHomeInfoResponseDto.description,
    );
  }

  Future<void> fetchData() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final SalonRepository salonRepository = ref.read(salonRepositoryProvider);
      SalonHomeInfoResponseDto salonHomeInfoResponseDto = await salonRepository.getSalonHomeInfo(1);

      return HomeState(
        backgroundImageUrl: salonHomeInfoResponseDto.backgroudImageUrl,
        designerButtonImageUrl: salonHomeInfoResponseDto.designerPageThumbnailUrl,
        koTitle: salonHomeInfoResponseDto.koreanName,
        enTitle: 'Proof\nHairRoom',
        subTitle: salonHomeInfoResponseDto.description,
      );
    });
  }
}
