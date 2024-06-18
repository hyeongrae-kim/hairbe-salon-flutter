import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/dto/view/salon_home_info_response_dto.dart';
import 'package:hbsalon/data/repository/salon_repository_impl.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/repository/salon_repository.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/initialize/salon_record_provider.dart';
import 'package:hbsalon/presentation/home/gender.dart';
import 'package:hbsalon/presentation/home/home_state.dart';

final genderStateProvider = StateProvider<Gender>((ref) => Gender.woman);

final salonIdIndexStateProvider = StateProvider<int>((ref) => 0);

final homeStateProvider = AsyncNotifierProvider<HomeStateNotifier, HomeState>(HomeStateNotifier.new);

// List<String> tmpDesignerImageUrl = [
//   'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20210427_82%2F1619510222753rVlMc_JPEG%2F%25B9%25CE%25C1%25F6%25BD%25DC.jpg',
// ];

class HomeStateNotifier extends AsyncNotifier<HomeState> {
  @override
  FutureOr<HomeState> build() async {
    // return HomeState(
    //   backgroundImageUrl: 'https://dev-hairbe-salon.s3.ap-northeast-2.amazonaws.com/TEST/SALON/background.png',
    //   designerButtonImageUrl: 'https://dev-hairbe-salon.s3.ap-northeast-2.amazonaws.com/TEST/SALON/designers.png',
    //   koTitle: '프루프 헤어룸',
    //   enTitle: 'Proof HairRoom',
    //   subTitle: '안녕하세요',
    // );
    return await fetchData();
  }

  Future<HomeState> fetchData() async {
    final ViewRepository viewRepository = ref.read(viewRepositoryProvider);
    final Gender gender = ref.read(genderStateProvider);
    final int index = ref.read(salonIdIndexStateProvider);
    final List<int> salonIdList = ref.read(salonRecordProvider).requireValue;
    SalonHomeInfoResponseDto salonHomeInfoResponseDto = await viewRepository.getSalonHomeInfo(salonIdList[index], gender.en);

    return HomeState(
      backgroundImageUrl: salonHomeInfoResponseDto.backgroudImageUrl,
      designerButtonImageUrl: salonHomeInfoResponseDto.designerPageThumbnailUrl,
      // designerButtonImageUrl: tmpDesignerImageUrl[index],
      koTitle: salonHomeInfoResponseDto.koreanName,
      enTitle: salonHomeInfoResponseDto.koreanName,
      subTitle: '안녕하세요, 편안한 무드 속, 한 끗의 디테일.\n${salonHomeInfoResponseDto.koreanName} 입니다.',
    );
  }

  Future<void> reload() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await fetchData();
    });
  }
}
