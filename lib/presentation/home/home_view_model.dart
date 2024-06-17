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
//   'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20230830_160%2F1693378246525PYG6S_JPEG%2FKakaoTalk_20230830_142520149_15.jpg',
//   'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20240423_162%2F1713843288777bhdNa_JPEG%2FKakaoTalk_20240423_122700029.jpg',
//   'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20240513_163%2F1715565987094rnmI8_JPEG%2F%25B9%25CE%25C1%25F6%25BA%25CE%25BF%25F8%25C0%25E5%25B4%25D4%25C7%25C1%25B7%25CE%25C7%25CA.jpg',
//   'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20231124_112%2F1700806209119KAcTj_JPEG%2Fimage.jpg',
//   'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20230705_37%2F16885283480378kfmn_JPEG%2FKakaoTalk_20230704_220023778.jpg',
//   'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20240207_191%2F17072833064999F670_JPEG%2F%25C7%25D1%25B0%25E1.jpg',
//   'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20220609_70%2F1654758081493BqJu4_JPEG%2F%25BE%25C8%25BC%25D2%25C8%25F1_%25BD%25C7%25C0%25E5.JPG',
//   'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20231230_154%2F1703900485794vPcs5_JPEG%2Fimage.jpg',
//   'https://search.pstatic.net/common/?src=https%3A%2F%2Fnaverbooking-phinf.pstatic.net%2F20230823_35%2F1692752076916GBO4Y_JPEG%2F%25C8%25AB%25C0%25B1%25C1%25F6%25B4%25D4_%25BA%25B8%25C1%25A4%25282%2529.jpg',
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
