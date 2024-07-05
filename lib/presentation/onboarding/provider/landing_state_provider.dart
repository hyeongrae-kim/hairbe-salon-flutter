import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hbsalon/data/repository/view_repository_impl.dart';
import 'package:hbsalon/domain/repository/view_repository.dart';
import 'package:hbsalon/presentation/onboarding/provider/landing_state.dart';

final landingStateProvider = AsyncNotifierProvider<LandingStateNotifier, LandingState>(LandingStateNotifier.new);

class LandingStateNotifier extends AsyncNotifier<LandingState> {
  @override
  FutureOr<LandingState> build() async {
    return await fetchData();
  }

  Future<LandingState> fetchData() async {
    final ViewRepository viewRepository = ref.read(viewRepositoryProvider);
    // LandingState landingState = await viewRepository.getLadingView();

    // return landingState;
    return LandingState(
      backgroundImageUrl: 'https://search.pstatic.net/common/?src=http%3A%2F%2Fblogfiles.naver.net%2FMjAyNDAzMTBfOTkg%2FMDAxNzEwMDU1MjIwNDAx.A65rkbqaYZWrskKXIJ6C4k4l3hsSkVKc2J91b1cH5hIg.7X1ww9_O1zhUAVjagUFqOGdupPjRDBrX6S0N6R8t8dcg.JPEG%2F%25B9%25AB%25C0%25CC_%25282%2529.jpg',
      logoImageUrl: 'MUI',
      description: '세상에 단 하나밖에 없는\n유일 "무이"한 프리미엄 헤어살롱',
    );
  }

  Future<void> reload() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await fetchData();
    });
  }
}
