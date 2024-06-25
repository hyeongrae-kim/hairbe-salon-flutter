import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/dto/view/salon_home_info_response_dto.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/presentation/home/gender.dart';
import 'package:hbsalon/presentation/home/home_state.dart';

final genderStateProvider = StateProvider<Gender>((ref) => Gender.woman);

final homeStateProvider = AsyncNotifierProvider<HomeStateNotifier, HomeState>(HomeStateNotifier.new);

class HomeStateNotifier extends AsyncNotifier<HomeState> {
  @override
  FutureOr<HomeState> build() async {
    return await fetchData();
  }

  Future<HomeState> fetchData() async {
    return HomeState(
      backgroundImageUrl: 'https://search.pstatic.net/common/?src=http%3A%2F%2Fblogfiles.naver.net%2FMjAyNDAzMTBfOTkg%2FMDAxNzEwMDU1MjIwNDAx.A65rkbqaYZWrskKXIJ6C4k4l3hsSkVKc2J91b1cH5hIg.7X1ww9_O1zhUAVjagUFqOGdupPjRDBrX6S0N6R8t8dcg.JPEG%2F%25B9%25AB%25C0%25CC_%25282%2529.jpg',
      designerButtonImageUrl: '' ,
      koTitle: '무이',
      enTitle: 'MUI',
      subTitle: '세상에 단 하나밖에 없는\n유일 "무이"한 프리미엄 헤어살롱',
    );
    final ViewRepository viewRepository = ref.read(viewRepositoryProvider);
    final Gender gender = ref.read(genderStateProvider);
    SalonHomeInfoResponseDto salonHomeInfoResponseDto = await viewRepository.getSalonHomeInfo(1, gender.en);

    return HomeState(
      backgroundImageUrl: salonHomeInfoResponseDto.backgroudImageUrl,
      designerButtonImageUrl: salonHomeInfoResponseDto.designerPageThumbnailUrl,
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
