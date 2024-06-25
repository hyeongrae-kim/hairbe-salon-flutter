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

List<String> tmpDesignerImageUrl = [
  'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20231212_234%2F1702366435220CQfSW_JPEG%2F1%25BC%25F6%25C1%25A4111.jpg',
  'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20230418_85%2F16817994269367f5BR_JPEG%2Fimage.jpg',
  'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20240407_208%2F17124673923495WvCD_JPEG%2F%25B4%25D9%25B9%25CC%25C7%25C1%25B7%25CE%25C7%25CA1.jpg',
  'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20230211_222%2F16760783653591nux7_JPEG%2FKakaoTalk_20230209_115421526.jpg',
  'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20221102_242%2F1667364668020NPoGm_JPEG%2Fimage.jpg',
  'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20231010_181%2F1696944584361h8RK5_JPEG%2Fimage.jpg',
  'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20220802_288%2F1659402674940Ngnq7_JPEG%2F220620G1_3304-1.jpg',
  'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20221108_145%2F1667875397656UGoKM_JPEG%2FKakaoTalk_20221106_112946501.jpg',
];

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
      // designerButtonImageUrl: salonHomeInfoResponseDto.designerPageThumbnailUrl,
      designerButtonImageUrl: tmpDesignerImageUrl[index],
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
